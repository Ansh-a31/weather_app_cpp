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
        spacing:20
        ColumnLayout {
            anchors.centerIn: parent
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
                    if (locationTextInput.text === "") {
                        return;
                    }
                    BackendHelper.makeApiRequest(locationTextInput.text);
                }
            }
        }

        ColumnLayout{
            spacing:20
            Label{
                id:locationName
            }
            Label{
                id:locationCountry
            }
            Label{
                id:locationTemp
            }

            Connections{
                target: BackendHelper

                function onLocationDataReceived(locationData){
                    locationName.text= locationData.name
                    locationCountry.text = locationData.country
                    locationTemp.text = locationData.temp
                }
            }
        }
    }
}
