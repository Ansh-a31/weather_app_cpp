#include "backendhelper.h"
#include <QUrl>
BackendHelper::BackendHelper(QObject *parent): QObject(parent)
{
    QObject::connect(&m_networkManager, &QNetworkAccessManager::finished,this, &BackendHelper::handleRequestFinished);
}


void BackendHelper::makeApiRequest(const QString &location)
{
    QUrl apiUrl(QString("https://wttr.in/%1?format=j1").arg(location));
    if(apiUrl.isValid()){
        QNetworkRequest networkRequest(apiUrl);
        m_networkManager.get(networkRequest);
    }
    else{
        qDebug() << "Invalid URL";
    }
}



void BackendHelper::handleRequestFinished(QNetworkReply *reply)
{
    if (reply-> error() == QNetworkReply::NoError){
        QByteArray replyBytes = reply->readAll();
        qDebug().noquote() << replyBytes;

        QJsonParseError parseError;
        QJsonDocument doc = QJsonDocument::fromJson(replyBytes,&parseError);

        if (parseError.error == QJsonParseError::NoError){
            QJsonObject entireJson = doc.object();
            // QJsonObject locationData= entireJson.value("location").toObject();

            // QString name = locationData.value("name").toString();
            QJsonObject area_data = entireJson.value("nearest_area").toArray().at(0).toObject();
            QString name = area_data.value("region").toArray().at(0)
                               .toObject().value("value").toString();
            // QString country = locationData.value("country").toString();
            QString country = area_data.value("country").toArray().at(0)
                                                 .toObject().value("value").toString();

            // QJsonObject currentData= entireJson.value("current").toObject();
            QJsonObject currentData = entireJson.value("current_condition").toArray().at(0).toObject();
            QString tempC = currentData.value("temp_C").toString();
            // QString tempC = locationData.value("tempC").toString();

            QVariantMap response;
            response["name"] = name;
            response["country"] = country;
            response["temp"] = tempC;

            emit locationDataReceived(response);
        }
        else{
            qDebug() <<"Something went wrong" << parseError.errorString();
        }
    }
    else{
        qDebug() <<"Something went wrong";
    }

    reply->deleteLater();
}

