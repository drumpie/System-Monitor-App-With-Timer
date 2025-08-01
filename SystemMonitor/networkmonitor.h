#ifndef NETWORKMONITOR_H
#define NETWORKMONITOR_H

#include <QObject>
#include <QProcess>
#include <QTimer>
#include <QThread>

class NetworkMonitor : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString targetIP READ targetIP WRITE setTargetIP NOTIFY targetIPChanged)
    Q_PROPERTY(bool    isPinging READ isPinging NOTIFY isPingingChanged)
    Q_PROPERTY(int     latency   READ latency   NOTIFY latencyChanged)
    Q_PROPERTY(int     packetLoss READ packetLoss NOTIFY packetLossChanged)

public:
    explicit NetworkMonitor(QObject *parent = nullptr);

    QString targetIP() const;
    void    setTargetIP(const QString &ip);

    Q_INVOKABLE void startPing();

    bool isPinging() const;
    int  latency()   const;
    int  packetLoss() const;

signals:
    void targetIPChanged();
    void isPingingChanged();
    void latencyChanged();
    void packetLossChanged();

private slots:
    void performPing();
    void handlePingFinished(int exitCode, QProcess::ExitStatus status);

private:
    QString m_targetIP;
    bool    m_isPinging;
    int     m_latency;
    int     m_packetLoss;
    int     m_sentCount;
    int     m_receivedCount;
    QProcess *m_pingProcess;
    QTimer   *m_pingTimer;
};

#endif // NETWORKMONITOR_H
