import QtQuick
import Quickshell
import qs.Ui

// Bar icon that opens the window, or closes it again. It runs the helper, as
// a keybind does, so it also brings the window back after Try binds.
BarWidget {
  id: root
  moduleName: "jeffrey.key-visual"

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string helper: decodeURIComponent(Qt.resolvedUrl("bin/key-visual").toString().replace(/^file:\/\//, ""))

  // The bar calls toggle() to open a widget from the keyboard.
  function toggle() { Quickshell.execDetached([root.helper, "open"]) }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰌌"
    tooltipText: "Key Visual"
    onPressed: function(b) { root.toggle() }
  }
}
