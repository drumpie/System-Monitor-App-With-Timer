#ifndef SYSTEMINFO_H
#define SYSTEMINFO_H

#include <QObject>
#include <QTimer>
#include <QThread>

class SystemInfo : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int cpuUsage     READ cpuUsage     NOTIFY cpuUsageChanged)
    Q_PROPERTY(int minCpuUsage  READ minCpuUsage  NOTIFY minCpuUsageChanged)
    Q_PROPERTY(int maxCpuUsage  READ maxCpuUsage  NOTIFY maxCpuUsageChanged)
    Q_PROPERTY(int ramUsage     READ ramUsage     NOTIFY ramUsageChanged)
    Q_PROPERTY(int minRamUsage  READ minRamUsage  NOTIFY minRamUsageChanged)
    Q_PROPERTY(int maxRamUsage  READ maxRamUsage  NOTIFY maxRamUsageChanged)
    Q_PROPERTY(int gpuUsage     READ gpuUsage     NOTIFY gpuUsageChanged)

public:
    explicit SystemInfo(QObject *parent = nullptr);

    int cpuUsage()    const;
    int minCpuUsage() const;
    int maxCpuUsage() const;
    int ramUsage()    const;
    int minRamUsage() const;
    int maxRamUsage() const;
    int gpuUsage()    const;

signals:
    void cpuUsageChanged();
    void minCpuUsageChanged();
    void maxCpuUsageChanged();
    void ramUsageChanged();
    void minRamUsageChanged();
    void maxRamUsageChanged();
    void gpuUsageChanged();

private slots:
    void updateStats();

private:
    int m_cpuUsage, m_minCpuUsage, m_maxCpuUsage;
    int m_ramUsage, m_minRamUsage, m_maxRamUsage;
    int m_gpuUsage;
    QTimer m_timer;
    QThread m_thread;
};

#endif // SYSTEMINFO_H
