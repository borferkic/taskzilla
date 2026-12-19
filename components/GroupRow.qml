import QtQuick
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../Model.js" as Model

// One program: icon, name and use over a bar. The selected row offers to close it.
CursorSurface {
  id: row

  required property var entry
  required property QtObject bar
  required property var l10n
  property string sort: "memory"
  property real scaleTop: 1
  property bool selected: false
  property string status: ""      // "", "terminating", "stuck"

  signal activated()
  signal terminateRequested()
  signal pointed()

  readonly property var group: row.entry.group
  readonly property string iconSource: {
    var icon = String(group.icon || "")
    if (icon.charAt(0) === "/") return "file://" + icon
    // Vesktop asks for an icon no theme here has, yet ships one under its own name.
    return (icon !== "" && Quickshell.iconPath(icon, true)) || Quickshell.iconPath(String(group.name).toLowerCase(), true)
  }

  hasCursor: selected
  foreground: bar.foreground
  implicitHeight: content.implicitHeight + Style.spacing.rowPaddingX

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    onContainsMouseChanged: if (containsMouse) row.pointed()
    onClicked: row.activated()
  }

  Item {
    id: content
    anchors { left: parent.left; right: parent.right; verticalCenter: parent.verticalCenter }
    anchors.leftMargin: Style.space(10)
    anchors.rightMargin: Style.space(10)
    implicitHeight: Math.max(icon.height, labels.implicitHeight, end.implicitHeight)

    Image {
      id: icon
      anchors { left: parent.left; verticalCenter: parent.verticalCenter }
      width: Style.space(26)
      height: width
      source: row.iconSource
      fillMode: Image.PreserveAspectFit
      sourceSize.width: width * Screen.devicePixelRatio
      sourceSize.height: height * Screen.devicePixelRatio
    }
    Text {
      anchors.centerIn: icon
      visible: row.iconSource === ""
      textFormat: Text.PlainText
      text: "󰘔"
      color: Qt.darker(row.bar.foreground, 1.4)
      font.family: row.bar.fontFamily
      font.pixelSize: Style.space(22)
    }

    Column {
      id: labels
      anchors { left: icon.right; leftMargin: Style.space(12); right: end.left; rightMargin: Style.space(12); verticalCenter: parent.verticalCenter }
      spacing: Style.space(5)

      Item {
        width: parent.width
        implicitHeight: name.implicitHeight
        Text {
          id: name
          anchors { left: parent.left; right: use.left; rightMargin: Style.space(8) }
          textFormat: Text.PlainText
          text: row.group.name + (row.entry.expanded ? "  󰅀" : row.group.count > 1 ? "  󰅂" : "")
          color: row.bar.foreground
          font.family: row.bar.fontFamily
          font.pixelSize: Style.font.body
          font.bold: true
          elide: Text.ElideRight
        }
        Text {
          id: use
          anchors.right: parent.right
          textFormat: Text.PlainText
          text: row.status === "terminating" ? row.l10n.t("status.terminating")
              : row.status === "stuck" ? row.l10n.t("status.stuck")
              : Model.mainValue(row.group, row.sort, row.l10n)
          color: row.status === "stuck" ? Commons.Color.urgent : row.bar.foreground
          font.family: row.bar.fontFamily
          font.pixelSize: Style.font.body
          font.features: { "tnum": 1 }
        }
      }
      UsageBar { width: parent.width; share: Model.barShare(row.group, row.sort, row.scaleTop) }
    }

    RowEnd {
      id: end
      anchors { right: parent.right; verticalCenter: parent.verticalCenter }
      bar: row.bar
      closable: row.selected && Model.canTerminate(row.entry)
      closeText: row.l10n.t(row.status === "stuck" ? "action.kill" : "action.terminate")
      value: Model.otherValue(row.group, row.sort, row.l10n)
      onCloseRequested: row.terminateRequested()
    }
  }
}
