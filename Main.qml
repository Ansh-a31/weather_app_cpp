import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ApplicationWindow {
    id: mainWindow
    width: 720
    height: 520
    visible: true
    title: "Weather"
    color: "#00000000"

    // --- app state ---
    property string city: ""
    property string country: ""
    property string temp: "--"
    property string condition: "Search a place to begin"
    property string skyMode: "idle" // idle | clear | cloudy | rain | night

    function applySkyFromWeather(desc, code) {
        var d = (desc || "").toLowerCase()
        var c = parseInt(code || "0")

        // rough buckets from wttr.in weatherCode / description
        if (d.indexOf("rain") >= 0 || d.indexOf("drizzle") >= 0
                || d.indexOf("thunder") >= 0 || (c >= 176 && c <= 399)) {
            skyMode = "rain"
        } else if (d.indexOf("cloud") >= 0 || d.indexOf("overcast") >= 0
                   || d.indexOf("haze") >= 0 || d.indexOf("mist") >= 0
                   || c === 116 || c === 119 || c === 122 || c === 143 || c === 149) {
            skyMode = "cloudy"
        } else if (d.indexOf("clear") >= 0 && d.indexOf("night") >= 0) {
            skyMode = "night"
        } else if (d.indexOf("sunny") >= 0 || d.indexOf("clear") >= 0 || c === 113) {
            skyMode = "clear"
        } else {
            skyMode = "clear"
        }
    }

    // --- full-bleed sky ---
    Rectangle {
        id: sky
        anchors.fill: parent

        gradient: Gradient {
            GradientStop { id: g0; position: 0.0; color: "#7EB8D8" }
            GradientStop { id: g1; position: 0.55; color: "#B8D9EC" }
            GradientStop { id: g2; position: 1.0; color: "#E8F2F7" }
        }

        Behavior on opacity { NumberAnimation { duration: 450 } }

        states: [
            State {
                name: "idle"; when: mainWindow.skyMode === "idle"
                PropertyChanges { target: g0; color: "#6FA8C9" }
                PropertyChanges { target: g1; color: "#A9D0E6" }
                PropertyChanges { target: g2; color: "#E6F1F7" }
            },
            State {
                name: "clear"; when: mainWindow.skyMode === "clear"
                PropertyChanges { target: g0; color: "#F2C14E" }
                PropertyChanges { target: g1; color: "#7EC8E8" }
                PropertyChanges { target: g2; color: "#D8EEF8" }
            },
            State {
                name: "cloudy"; when: mainWindow.skyMode === "cloudy"
                PropertyChanges { target: g0; color: "#7F90A0" }
                PropertyChanges { target: g1; color: "#A8B6C2" }
                PropertyChanges { target: g2; color: "#D5DEE5" }
            },
            State {
                name: "rain"; when: mainWindow.skyMode === "rain"
                PropertyChanges { target: g0; color: "#3E5163" }
                PropertyChanges { target: g1; color: "#5F7386" }
                PropertyChanges { target: g2; color: "#8FA3B3" }
            },
            State {
                name: "night"; when: mainWindow.skyMode === "night"
                PropertyChanges { target: g0; color: "#0E1A2B" }
                PropertyChanges { target: g1; color: "#1C2F4A" }
                PropertyChanges { target: g2; color: "#2E4666" }
            }
        ]

        transitions: Transition {
            ColorAnimation { targets: [g0, g1, g2]; duration: 700; easing.type: Easing.InOutQuad }
        }

        // soft sun / glow disc (decorative, not a card)
        Rectangle {
            id: sun
            width: 180; height: 180; radius: 90
            anchors.right: parent.right
            anchors.rightMargin: 48
            anchors.top: parent.top
            anchors.topMargin: 56
            color: mainWindow.skyMode === "rain" || mainWindow.skyMode === "night"
                   ? "#33FFFFFF" : "#66FFF3C4"
            opacity: mainWindow.skyMode === "cloudy" ? 0.25 : 0.7
            Behavior on opacity { NumberAnimation { duration: 500 } }
            Behavior on color { ColorAnimation { duration: 500 } }

            // gentle float
            SequentialAnimation on anchors.topMargin {
                loops: Animation.Infinite
                NumberAnimation { to: 68; duration: 3200; easing.type: Easing.InOutSine }
                NumberAnimation { to: 56; duration: 3200; easing.type: Easing.InOutSine }
            }
        }

        // light rain streaks when raining
        Repeater {
            model: mainWindow.skyMode === "rain" ? 18 : 0
            Rectangle {
                required property int index
                width: 1.5
                height: 28 + (index % 5) * 6
                radius: 1
                color: "#55FFFFFF"
                x: 40 + index * 38
                y: -40
                opacity: 0.35

                SequentialAnimation on y {
                    loops: Animation.Infinite
                    running: true
                    NumberAnimation {
                        from: -50 - (index % 7) * 12
                        to: sky.height + 40
                        duration: 900 + (index % 6) * 180
                        easing.type: Easing.Linear
                    }
                }
            }
        }
    }

    // --- content: one composition ---
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 36
        spacing: 0

        // brand
        Text {
            text: "Weather"
            color: textColor()
            font.family: "Georgia"
            font.pixelSize: 28
            font.letterSpacing: 1.2
            opacity: 0.95
        }

        Item { Layout.fillHeight: true; Layout.preferredHeight: 24 }

        // big temperature
        Text {
            id: tempLabel
            text: mainWindow.temp + (mainWindow.temp === "--" ? "" : "°")
            color: textColor()
            font.family: "Georgia"
            font.pixelSize: 112
            font.weight: Font.Light
            Layout.alignment: Qt.AlignLeft

            Behavior on opacity { NumberAnimation { duration: 280 } }
        }

        Text {
            id: placeLabel
            text: mainWindow.city === ""
                  ? "Pick a city"
                  : (mainWindow.city + (mainWindow.country ? ", " + mainWindow.country : ""))
            color: textColor()
            font.family: "Segoe UI"
            font.pixelSize: 22
            opacity: 0.92
        }

        Text {
            text: mainWindow.condition
            color: textColor()
            font.family: "Segoe UI"
            font.pixelSize: 16
            opacity: 0.75
            Layout.topMargin: 6
        }

        Item { Layout.fillHeight: true }

        // CTA group
        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            TextField {
                id: locationTextInput
                Layout.fillWidth: true
                Layout.preferredHeight: 44
                placeholderText: "Enter location"
                font.pixelSize: 15
                color: "#1A1A1A"
                placeholderTextColor: "#88777777"
                background: Rectangle {
                    radius: 8
                    color: "#E6FFFFFF"
                    border.color: "#33FFFFFF"
                }
                Keys.onReturnPressed: fetchWeather()
            }

            Button {
                text: "Get Weather"
                Layout.preferredHeight: 44
                Layout.preferredWidth: 130
                font.pixelSize: 14
                onClicked: fetchWeather()

                background: Rectangle {
                    radius: 8
                    color: parent.down ? "#D9FFFFFF" : "#F2FFFFFF"
                }
                contentItem: Text {
                    text: parent.text
                    color: "#1A1A1A"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font: parent.font
                }
            }
        }
    }

    function textColor() {
        return (skyMode === "rain" || skyMode === "night") ? "#F4F7FA" : "#142033"
    }

    function fetchWeather() {
        if (locationTextInput.text === "")
            return
        tempLabel.opacity = 0.35
        BackendHelper.makeApiRequest(locationTextInput.text)
    }

    Connections {
        target: BackendHelper

        function onLocationDataReceived(locationData) {
            mainWindow.city = locationData.name || ""
            mainWindow.country = locationData.country || ""
            mainWindow.temp = locationData.temp || "--"
            mainWindow.condition = locationData.desc || ""
            mainWindow.applySkyFromWeather(locationData.desc, locationData.code)

            tempLabel.opacity = 0
            tempLabel.opacity = 1
        }
    }
}