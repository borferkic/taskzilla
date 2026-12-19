import QtQuick
import qs.Commons
import qs.Ui
import "../Model.js" as Model

// "Sistema", with what its services add up to: opens and closes the session-services section.
CursorSurface {
  id: row

  required property var entry
  required property QtObject bar
  required property var l10n
  property bool selected: false
  property string status: ""

  signal activated()
  signal terminateRequested()
  signal pointed()

  hasCursor: selected
  foreground: bar.foreground
  implicitHeight: label.implicitHeight + Style.spacing.rowPaddingX

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onContainsMouseChanged: if (containsMouse) row.pointed()
    onClicked: row.activated()
  }

  Text {
    id: label
    anchors { left: parent.left; leftMargin: Style.space(10); verticalCenter: parent.verticalCenter }
    textFormat: Text.PlainText
    text: (row.entry.open ? "󰅀  " : "󰅂  ") + row.l10n.t("section.system")
    color: row.bar.foreground
    font.family: row.bar.fontFamily
    font.pixelSize: Style.font.body
    font.bold: true
  }
  Text {
    anchors { right: parent.right; rightMargin: Style.space(10); verticalCenter: parent.verticalCenter }
    textFormat: Text.PlainText
    text: Model.systemCaption(row.entry, row.l10n)
    color: Qt.darker(row.bar.foreground, 1.4)
    font.family: row.bar.fontFamily
    font.pixelSize: Style.font.bodySmall
  }
}
