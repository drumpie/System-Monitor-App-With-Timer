#ifndef LOGGER_H
#define LOGGER_H

#include <QObject>
#include <QFile>
#include <QTextStream>
#include <QTimer>
#include <QDateTime>

class NetworkMonitor;
class SystemInfo;

class Logger : public QObject
{
    Q_OBJECT
public:
    explicit Logger(NetworkMonitor* netMon, SystemInfo* sysInfo, QObject *parent = nullptr);
    ~Logger();

private slots:
    void writeLogEntry();

private:
    NetworkMonitor* m_netMon;
    SystemInfo*     m_sysInfo;
    QFile           m_file;
    QTextStream     m_out;
    QTimer          m_timer;
};

#endif // LOGGER_H
