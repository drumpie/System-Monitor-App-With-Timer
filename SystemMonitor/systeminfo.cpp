#include "systeminfo.h"

#include <QProcess>
#include <QRegularExpression>
#include <windows.h>

SystemInfo::SystemInfo(QObject *parent)
    : QObject(parent),
    m_cpuUsage(0), m_minCpuUsage(100), m_maxCpuUsage(0),
    m_ramUsage(0), m_minRamUsage(100), m_maxRamUsage(0),
    m_gpuUsage(0),
    m_timer(this)
{
    connect(&m_timer, &QTimer::timeout, this, &SystemInfo::updateStats);
    m_timer.start(1000);
}

int SystemInfo::cpuUsage()    const { return m_cpuUsage; }
int SystemInfo::minCpuUsage() const { return m_minCpuUsage; }
int SystemInfo::maxCpuUsage() const { return m_maxCpuUsage; }
int SystemInfo::ramUsage()    const { return m_ramUsage; }
int SystemInfo::minRamUsage() const { return m_minRamUsage; }
int SystemInfo::maxRamUsage() const { return m_maxRamUsage; }
int SystemInfo::gpuUsage()    const { return m_gpuUsage; }

void SystemInfo::updateStats()
{
    // CPU
    QProcess pCpu;
    pCpu.start("wmic", {"cpu","get","loadpercentage","/value"});
    pCpu.waitForFinished();
    QString outCpu = QString::fromLocal8Bit(pCpu.readAllStandardOutput());
    QRegularExpression reCpu("LoadPercentage=(\\d+)");
    if (auto m = reCpu.match(outCpu); m.hasMatch()) {
        int u = m.captured(1).toInt();
        m_cpuUsage = u; emit cpuUsageChanged();
        if (u < m_minCpuUsage) { m_minCpuUsage = u; emit minCpuUsageChanged(); }
        if (u > m_maxCpuUsage) { m_maxCpuUsage = u; emit maxCpuUsageChanged(); }
    }

    // RAM
    MEMORYSTATUSEX ms; ms.dwLength = sizeof(ms);
    if (GlobalMemoryStatusEx(&ms)) {
        qint64 total = ms.ullTotalPhys;
        qint64 free  = ms.ullAvailPhys;
        int ur = int(100*(total-free)/total);
        m_ramUsage = ur; emit ramUsageChanged();
        if (ur < m_minRamUsage) { m_minRamUsage = ur; emit minRamUsageChanged(); }
        if (ur > m_maxRamUsage) { m_maxRamUsage = ur; emit maxRamUsageChanged(); }
    }

    // GPU (N/A)
    m_gpuUsage = 0; emit gpuUsageChanged();
}
