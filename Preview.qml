import Quickshell
import Quickshell.Wayland
import QtQuick
import qs.Commons
import qs.Commons as Commons

// Where a dragged window will snap, like Windows' Snap preview: a translucent
// box over the target area. ~/.config/hypr/snap.lua summons it whenever the
// pointer enters a zone, with the box in the monitor's logical pixels:
//   omarchy-shell shell summon cfarfan.snap-preview '{"monitor":"eDP-2","x":10,"y":36,"w":785,"h":954}'
// and hides it when the drag leaves the zones or the window snaps. It never
// takes the keyboard and lets every click through.
Item {
  id: root

  property var shell: null
  property var manifest: null

  property bool opened: false
  property string monitorName: ""
  property real boxX: 0
  property real boxY: 0
  property real boxW: 0
  property real boxH: 0
  // The first box of a drag appears in place; later ones glide between zones.
  property bool placed: false

  readonly property var targetScreen: {
    var screens = Quickshell.screens
    for (var i = 0; i < screens.length; i++) {
      if (screens[i].name === root.monitorName) return screens[i]
    }
    return null
  }

  function number(value, fallback) {
    var n = Number(value)
    return isFinite(n) ? n : fallback
  }

  function open(payloadJson) {
    var payload = ({})
    try { payload = JSON.parse(payloadJson || "{}") || ({}) } catch (e) { return }
    var w = number(payload.w, 0), h = number(payload.h, 0)
    if (w <= 0 || h <= 0) return
    var name = String(payload.monitor || "").slice(0, 64)
    if (name !== root.monitorName) root.placed = false
    root.monitorName = name
    if (!root.opened) root.placed = false
    root.boxX = number(payload.x, 0)
    root.boxY = number(payload.y, 0)
    root.boxW = w
    root.boxH = h
    root.opened = true
    Qt.callLater(function() { root.placed = true })
  }

  function close() {
    root.opened = false
    root.placed = false
  }

  PanelWindow {
    id: surface

    visible: root.opened && root.targetScreen !== null
    screen: root.targetScreen
    anchors { top: true; left: true; bottom: true; right: true }
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.namespace: "omarchy-snap-preview"
    // Nothing here takes input: clicks and the drag go to what is below.
    mask: Region {}

    Rectangle {
      id: box

      x: root.boxX
      y: root.boxY
      width: root.boxW
      height: root.boxH
      radius: Style.cornerRadius
      color: Util.alpha(Commons.Color.accent, 0.18)
      border.width: Math.max(2, Style.space(2))
      border.color: Util.alpha(Commons.Color.accent, 0.75)

      opacity: root.opened ? 1 : 0
      scale: root.opened ? 1 : 0.97

      Behavior on x { enabled: root.placed; NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
      Behavior on y { enabled: root.placed; NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
      Behavior on width { enabled: root.placed; NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
      Behavior on height { enabled: root.placed; NumberAnimation { duration: Style.duration(160); easing.type: Easing.OutCubic } }
      Behavior on opacity { NumberAnimation { duration: Style.duration(140); easing.type: Easing.OutCubic } }
      Behavior on scale {
        NumberAnimation { duration: Style.duration(160); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut }
      }
    }
  }
}
