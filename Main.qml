import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: mainWindow
    width: 640
    height: 440
    visible: true
    title: "Qt Weather Application"

    RowLayout {
        anchors.centerIn: parent
        spacing: 40

        ColumnLayout {
            spacing: 20

            TextField {
                id: locationTextInput
                Layout.preferredHeight: 40
                Layout.preferredWidth: 200
                placeholderText: "Enter Location"
            }

            Button {
                Layout.alignment: Qt.AlignHCenter
                text: "Get Weather"
                onClicked: {
                    if (locationTextInput.text === "")
                        return
                    BackendHelper.makeApiRequest(locationTextInput.text)
                }
            }
        }

        ColumnLayout {
            spacing: 20

            Label {
                id: locationName
                text: "Name :"
            }
            Label {
                id: locationCountry
                text: "Country :"
            }
            Label {
                id: locationTemp
                text: "Temperature :"
            }
        }
    }

    Connections {
        target: BackendHelper

        function onLocationDataReceived(locationData) {
            locationName.text = "Name : " + locationData.name
            locationCountry.text = "Country : " + locationData.country
            locationTemp.text = "Temperature : " + locationData.temp + " °C"
        }
    }
}