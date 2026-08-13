#ifndef BACKENDHELPER_H
#define BACKENDHELPER_H
#include <QNetworkAccessManager>
#include <QObject>
#include <QQmlEngine>
#include <QNetworkRequest>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonParseError>
#include <QJsonObject>
#include <QJsonArray>
class BackendHelper: public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit BackendHelper(QObject *parent= nullptr);
    Q_INVOKABLE void makeApiRequest(const QString& location);

signals:
    void locationDataReceived(QVariantMap locationdata);

private slots:
    void handleRequestFinished(QNetworkReply * reply);

private:
    QNetworkAccessManager m_networkManager;

};

#endif // BACKENDHELPER_H
