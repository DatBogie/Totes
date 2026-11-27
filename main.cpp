#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "backend.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    QCoreApplication::setOrganizationName("Dat Bogie");
    QCoreApplication::setOrganizationDomain("datbogie.org");
    QCoreApplication::setApplicationName("Totes");
    QCoreApplication::setApplicationVersion("v0.0");

    Backend backend;

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Totes", "Main");

    engine.rootContext()->setContextProperty("backend", &backend);

    return QGuiApplication::exec();
}
