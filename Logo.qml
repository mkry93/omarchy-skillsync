import QtQuick
import QtQuick.Effects

Item {
  id: root

  property color color: "#ffffff"

  // Natural size, so a host that only reads implicit sizes still gets a box.
  implicitWidth: 32
  implicitHeight: 32

  Image {
    id: icon
    anchors.fill: parent
    source: Qt.resolvedUrl("assets/skillsync.svg")
    fillMode: Image.PreserveAspectFit
    sourceSize.width: Math.max(64, Math.round(root.width * 3))
    sourceSize.height: Math.max(64, Math.round(root.height * 3))
    smooth: true
    asynchronous: false
    // Hidden texture source; the masked rectangle below paints the color.
    visible: false
    layer.enabled: true
  }

  Rectangle {
    anchors.fill: parent
    color: root.color
    layer.enabled: true
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: icon
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }
  }
}
