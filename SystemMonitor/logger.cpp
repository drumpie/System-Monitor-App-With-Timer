#include "Logger.h"
#include "networkmonitor.h"
#include "systeminfo.h"

#include <QDebug>
#include <QDir>
#include <QIODevice>
#include <QDateTime>

Logger::Logger(NetworkMonitor* netMon, SystemInfo* sysInfo, QObject *parent)
    : QObject(parent),
    m_netMon(netMon),
    m_sysInfo(sysInfo),
    m_file("systemmonitor_log.csv"),
    m_out(&m_file)
{
    qDebug() << "[Logger] opening log file at working dir:"
             << QDir::currentPath()
             << ", file name:" << m_file.fileName();

    if (m_file.open(QIODevice::WriteOnly | QIODevice::Text | QIODevice::Append)) {
        qDebug() << "[Logger] log file opened successfully for APPEND.";

        if (m_file.size() == 0) {
            m_out << "Timestamp,TargetIP,Latency_ms,PacketLoss_pct,"
                  << "CPU_pct,MinCPU_pct,MaxCPU_pct,"
                  << "RAM_pct,MinRAM_pct,MaxRAM_pct,"
                  << "GPU_pct\n";
            m_out.flush();
        }
    } else {
        qDebug() << "[Logger] FAILED to open log file!";
    }
    connect(&m_timer, &QTimer::timeout, this, &Logger::writeLogEntry);
    m_timer.start(1000);
}

Logger::~Logger()
{
    m_timer.stop();
    if (m_file.isOpen())
        m_file.close();
}

void Logger::writeLogEntry()
{
    QString ts = QDateTime::currentDateTime().toString(Qt::ISODate);
    // Ping Datas
    QString ip   = m_netMon->targetIP();
    int     lat  = m_netMon->latency();
    int     loss = m_netMon->packetLoss();
    // System Datas
    int cpu    = m_sysInfo->cpuUsage();
    int minCpu = m_sysInfo->minCpuUsage();
    int maxCpu = m_sysInfo->maxCpuUsage();
    int ram    = m_sysInfo->ramUsage();
    int minRam = m_sysInfo->minRamUsage();
    int maxRam = m_sysInfo->maxRamUsage();
    int gpu    = m_sysInfo->gpuUsage();

    m_out << ts    << ','
          << ip    << ','
          << lat   << ','
          << loss  << ','
          << cpu   << ','
          << minCpu<< ','
          << maxCpu<< ','
          << ram   << ','
          << minRam<< ','
          << maxRam<< ','
          << gpu   << '\n';
    m_out.flush();

    qDebug() << "[Logger] wrote log entry:" << ts
             << ip << lat << loss
             << cpu << minCpu << maxCpu
             << ram << minRam << maxRam
             << gpu;
}
