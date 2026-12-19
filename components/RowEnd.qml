import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// The right end of a row: its second value, or the close button while it is selected.
// Always as wide as the button, so nothing moves when the cursor passes.
Item {
  id: root
  required property QtObject bar
  property bool closable: false
  property string closeText: ""
  property string value: ""
  signal closeRequested()

  implicitWidth: Math.max(button.implicitWidth, Style.space(62))
  implicitHeight: button.implicitHeight

  Text {
    anchors { right: parent.right; verticalCenter: parent.verticalCenter }
    visible: !root.closable
    textFormat: Text.PlainText
    text: root.value
    color: Qt.darker(root.bar.foreground, 1.4)
    font.family: root.bar.fontFamily
    font.pixelSize: Style.font.bodySmall
    font.features: { "tnum": 1 }
  }
  Button {
    id: button
    anchors { right: parent.right; verticalCenter: parent.verticalCenter }
    visible: root.closable
    text: root.closeText
    bordered: true
    foreground: Commons.Color.urgent
    fontFamily: root.bar.fontFamily
    fontSize: Style.font.bodySmall
    horizontalPadding: Style.space(8)
    verticalPadding: Style.space(4)
    onClicked: root.closeRequested()
  }
}
