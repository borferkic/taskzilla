import QtQuick
import qs.Commons

// How much of something is used, from 0 to 1.
Rectangle {
  id: root
  property real share: 0
  implicitHeight: Style.space(4)
  color: Util.alpha(Color.foreground, 0.15)
  Rectangle {
    width: parent.width * Math.max(0, Math.min(1, root.share))
    height: parent.height
    color: Color.accent
  }
}
