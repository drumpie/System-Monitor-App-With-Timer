#include "networkmonitor.h"
#include "systeminfo.h"
#include "logger.h"

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    NetworkMonitor networkMonitor;
    SystemInfo     systemInfo;
    Logger logger(&networkMonitor, &systemInfo);

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("networkMonitor", &networkMonitor);
    engine.rootContext()->setContextProperty("systemInfo", &systemInfo);
    engine.load(QUrl(QStringLiteral("qrc:/Main.qml")));

    return app.exec();
}
