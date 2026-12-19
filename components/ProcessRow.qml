import QtQuick
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../Model.js" as Model

// One process inside an expanded program, indented under it.
CursorSurface {
  id: row

  required property var entry
  required property QtObject bar
  required property var l10n
  property string sort: "memory"
  property bool selected: false
  property string status: ""

  signal activated()
  signal terminateRequested()
  signal pointed()

  hasCursor: selected
  foreground: bar.foreground
  implicitHeight: content.implicitHeight + Style.spacing.rowPaddingX

  MouseArea {
    anchors.fill: parent
    hoverEnabled: true
    onContainsMouseChanged: if (containsMouse) row.pointed()
  }

  Item {
    id: content
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.verticalCenter: parent.verticalCenter
    anchors.leftMargin: Style.space(48)
    anchors.rightMargin: Style.space(10)
    implicitHeight: Math.max(labels.implicitHeight, end.implicitHeight)

    Column {
      id: labels
      anchors.left: parent.left
      anchors.right: end.left
      anchors.rightMargin: Style.space(8)
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(1)

      Text {
        width: parent.width
        textFormat: Text.PlainText
        text: row.entry.proc.comm
        color: row.bar.foreground
        font.family: row.bar.fontFamily
        font.pixelSize: Style.font.bodySmall
        elide: Text.ElideRight
      }

      Text {
        width: parent.width
        textFormat: Text.PlainText
        text: row.status === "terminating" ? row.l10n.t("status.terminating")
            : row.status === "stuck" ? row.l10n.t("status.stuck")
            : Model.processCaption(row.entry.proc)
        color: row.status === "stuck" ? Commons.Color.urgent : Qt.darker(row.bar.foreground, 1.4)
        font.family: row.bar.fontFamily
        font.pixelSize: Style.font.caption
        elide: Text.ElideRight
      }
    }

    RowEnd {
      id: end
      anchors { right: parent.right; verticalCenter: parent.verticalCenter }
      bar: row.bar
      closable: row.selected && Model.canTerminate(row.entry)
      closeText: row.l10n.t(row.status === "stuck" ? "action.kill" : "action.terminate")
      value: Model.mainValue(row.entry.proc, row.sort, row.l10n)
      onCloseRequested: row.terminateRequested()
    }
  }
}
