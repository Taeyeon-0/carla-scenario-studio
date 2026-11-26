import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    width: 800
    height: 500
    visible: true
    title: "CARLA Scenario Studio (Qt 6 QML + C++20)"

    property int clickCount: 0

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 16

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: "Hello World! Qt 6 QML Ready."
            font.pixelSize: 22
            font.bold: true
        }

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: root.clickCount === 0
                  ? "CARLA Scenario Studio minimal QML skeleton."
                  : "Button clicked " + root.clickCount + " time(s)."
        }

        Button {
            Layout.alignment: Qt.AlignHCenter
            text: "Test QML Interaction"
            onClicked: root.clickCount += 1
        }
    }
}
