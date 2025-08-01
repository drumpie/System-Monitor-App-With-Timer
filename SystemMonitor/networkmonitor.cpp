#include "networkmonitor.h"

#include <QRegularExpression>
#include <QDebug>
#include <QThread>

NetworkMonitor::NetworkMonitor(QObject *parent)
    : QObject(parent),
    m_isPinging(false),
    m_latency(0),
    m_packetLoss(0),
    m_sentCount(0),
    m_receivedCount(0),
    m_pingProcess(new QProcess(this)),
    m_pingTimer(new QTimer(this))
{
    connect(m_pingTimer, &QTimer::timeout, this, &NetworkMonitor::performPing);
    connect(m_pingProcess,
            QOverload<int, QProcess::ExitStatus>::of(&QProcess::finished),
            this, &NetworkMonitor::handlePingFinished);
}

QString NetworkMonitor::targetIP() const { return m_targetIP; }
void NetworkMonitor::setTargetIP(const QString &ip) {
    if (m_targetIP != ip) {
        m_targetIP = ip;
        emit targetIPChanged();
    }
}

void NetworkMonitor::startPing() {
    if (m_targetIP.isEmpty() || m_isPinging) return;
    qDebug() << "[NetworkMonitor] startPing() to" << m_targetIP;

    m_sentCount = m_receivedCount = 0;
    m_latency = m_packetLoss = 0;
    m_isPinging = true;
    emit isPingingChanged();
    emit latencyChanged();
    emit packetLossChanged();
    m_pingTimer->start(1000);
}

bool NetworkMonitor::isPinging() const { return m_isPinging; }
int  NetworkMonitor::latency()   const { return m_latency; }
int  NetworkMonitor::packetLoss() const { return m_packetLoss; }

void NetworkMonitor::performPing() {
    if (m_pingProcess->state() == QProcess::Running) return;
    qDebug() << "[NetworkMonitor] performPing(): sentCount =" << m_sentCount
             << "receivedCount=" << m_receivedCount;

    m_pingProcess->start("ping", {"-n","1","-w","1000", m_targetIP});
}

void NetworkMonitor::handlePingFinished(int, QProcess::ExitStatus) {
    m_sentCount++;
    QByteArray out = m_pingProcess->readAllStandardOutput();
    QString text   = QString::fromLocal8Bit(out);
    qDebug() << "[NetworkMonitor] raw ping output:\n" << text;

    QRegularExpression re("time[=<](\\d+)ms");
    auto match = re.match(text);
    if (match.hasMatch()) {
        m_latency = match.captured(1).toInt();
        qDebug() << "[NetworkMonitor] parsed latency =" << m_latency << "ms";
        m_receivedCount++;
    } else {
        m_latency = -1;
        qDebug() << "[NetworkMonitor] no match, setting latency =" << m_latency;
    }

    m_packetLoss = qRound((1.0 - double(m_receivedCount)/m_sentCount)*100);
     qDebug() << "[NetworkMonitor] calculated packetLoss =" << m_packetLoss << "%"
        << "(sent =" << m_sentCount << ", received =" << m_receivedCount << ")";

     m_pingTimer->stop();
     m_isPinging=false;
     emit isPingingChanged();
     qDebug() << "[NetworkMonitor] ping finished – timer stopped, isPinging reset to" << m_isPinging;

    emit latencyChanged();
    emit packetLossChanged();
}
