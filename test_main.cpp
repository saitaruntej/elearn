#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QDir>
#include <QStandardPaths>
#include <QDebug>

int main(int argc, char *argv[])
{
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);
    QCoreApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
    
    QApplication app(argc, argv);
    
    // Set application properties
    app.setApplicationName("eLearn");
    app.setApplicationVersion("1.0.0");
    app.setOrganizationName("eLearn");
    app.setOrganizationDomain("elearn.ubuntu-touch.org");
    
    // Create QML engine
    QQmlApplicationEngine engine;
    
    // Set up QML context properties
    QQmlContext *context = engine.rootContext();
    
    // Add application data path
    QString dataPath = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir().mkpath(dataPath);
    context->setContextProperty("appDataPath", dataPath);
    
    // Add cache path
    QString cachePath = QStandardPaths::writableLocation(QStandardPaths::CacheLocation);
    QDir().mkpath(cachePath);
    context->setContextProperty("appCachePath", cachePath);
    
    // Load a simple test QML file
    const QUrl url(QStringLiteral("qrc:/test.qml"));
    
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl) {
            qDebug() << "Failed to load QML component from:" << objUrl;
            QCoreApplication::exit(-1);
        } else {
            qDebug() << "Successfully loaded QML component from:" << objUrl;
        }
    }, Qt::QueuedConnection);
    
    engine.load(url);
    
    return app.exec();
}
