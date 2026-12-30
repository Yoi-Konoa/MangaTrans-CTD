import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
Rectangle {
 id: root
 color: bridge.colors[0]
 property color panel: bridge.colors[1]
 property color fg: bridge.colors[2]
 property color muted: bridge.colors[3]
 property color edge: bridge.colors[4]
 property color accent: bridge.colors[5]
 property string lang: bridge.uiLang
 property string uiFont: bridge.uiFont
 property int mode: 0
 property bool wide: width >= 950
 property var codes: ['original','text','quick','full']
 property var names: [
  root.t('mode.original.name'),
  root.t('mode.text.name'),
  root.t('mode.quick.name'),
  root.t('mode.full.name')
 ]
 property var descriptions: [
  root.t('mode.original.desc'),
  root.t('mode.text.desc'),
  root.t('mode.quick.desc'),
  root.t('mode.full.desc')
 ]
 function t(key) {
  return bridge.trKey(root.lang, key)
 }
 component Caption: Label {
  color: root.muted
  wrapMode: Text.WordWrap
  font.pixelSize: 13
  font.family: root.uiFont
 }
 component Action: Button {
  id: action
  property bool primary: false
  property string tip: ''
  font.pixelSize: 14
  font.family: root.uiFont
  padding: 12
  implicitHeight: Math.max(44, contentItem.implicitHeight + padding * 2)
  ToolTip.visible: hovered && tip.length > 0
  ToolTip.delay: 400
  ToolTip.text: tip
  contentItem: Text {
   text: action.text
   color: action.primary ? root.color : root.fg
   horizontalAlignment: Text.AlignHCenter
   verticalAlignment: Text.AlignVCenter
   wrapMode: Text.WordWrap
   font: action.font
  }
  background: Rectangle {
   radius: 10
   color: action.primary ? root.accent : root.panel
   border.color: action.hovered ? root.accent : root.edge
   opacity: action.enabled ? 1 : 0.45
  }
 }
 ScrollView {
  anchors.fill: parent
  clip: true
  contentWidth: availableWidth
  GridLayout {
   width: parent.width
   columns: root.wide ? 2 : 1
   columnSpacing: 20
   rowSpacing: 16
   ColumnLayout {
    Layout.fillWidth: true
    Layout.preferredWidth: 540
    spacing: 14
    Rectangle {
     Layout.fillWidth: true
     implicitHeight: Math.max(100, headerLayout.implicitHeight + 36)
     radius: 16
     color: root.panel
     RowLayout {
      id: headerLayout
      anchors.fill: parent
      anchors.margins: 18
      spacing: 12
      ColumnLayout {
       Layout.fillWidth: true
       spacing: 6
       Label {
        text: root.t('ws.title')
        color: root.fg
        font.pixelSize: 24
        font.bold: true
        font.family: root.uiFont
        wrapMode: Text.WordWrap
        Layout.fillWidth: true
       }
       Caption {
        text: root.t('ws.subtitle')
        Layout.fillWidth: true
       }
      }
      ColumnLayout {
       Layout.alignment: Qt.AlignTop | Qt.AlignRight
       spacing: 4
       Caption {
        text: root.t('ui_lang.label')
        Layout.alignment: Qt.AlignRight
       }
       ComboBox {
        id: uiLangCombo
        implicitWidth: 140
        font.family: root.uiFont
        font.pixelSize: 13
        model: bridge.uiLanguages
        currentIndex: bridge.uiLangIndex
        onActivated: bridge.setUiLang(currentIndex)
        ToolTip.visible: hovered
        ToolTip.delay: 400
        ToolTip.text: root.t('ui_lang.tooltip')
       }
      }
     }
    }
    GridLayout {
     columns: root.width < 520 ? 1 : 2
     Layout.fillWidth: true
     ColumnLayout {
      Layout.fillWidth: true
      Caption { text: root.t('ws.source_lang'); Layout.fillWidth: true }
      ComboBox {
       Layout.fillWidth: true
       font.family: root.uiFont
       model: [root.t('ws.auto_detect')].concat(bridge.languages)
       currentIndex: bridge.source
       onActivated: bridge.setSource(currentIndex)
      }
     }
     ColumnLayout {
      Layout.fillWidth: true
      Caption { text: root.t('ws.target_lang'); Layout.fillWidth: true }
      ComboBox {
       Layout.fillWidth: true
       font.family: root.uiFont
       model: bridge.languages
       currentIndex: bridge.target
       onActivated: bridge.setTarget(currentIndex)
      }
     }
    }
    Label {
     text: root.t('ws.modes_title')
     color: root.fg
     font.pixelSize: 18
     font.bold: true
     font.family: root.uiFont
     wrapMode: Text.WordWrap
     Layout.fillWidth: true
    }
    GridLayout {
     Layout.fillWidth: true
     columns: root.width < 520 ? 1 : 2
     columnSpacing: 10
     rowSpacing: 10
     Repeater {
      model: 4
      delegate: Rectangle {
       required property int index
       Layout.fillWidth: true
       Layout.preferredWidth: 210
       implicitHeight: Math.max(106, cardCol.implicitHeight + 24)
       radius: 12
       color: root.panel
       border.color: root.mode === index ? root.accent : root.edge
       border.width: root.mode === index ? 2 : 1
       ColumnLayout {
        id: cardCol
        anchors.fill: parent
        anchors.margins: 12
        spacing: 4
        Label {
         text: ['▤','▧','ϟ','▣'][index] + '   ' + (root.mode === index ? '✓' : '')
         color: root.accent
         font.pixelSize: 19
         font.family: root.uiFont
        }
        Label {
         text: root.names[index]
         color: root.fg
         font.bold: true
         font.family: root.uiFont
         wrapMode: Text.WordWrap
         Layout.fillWidth: true
        }
        Caption {
         text: root.descriptions[index]
         Layout.fillWidth: true
        }
       }
       MouseArea { anchors.fill: parent; onClicked: root.mode = index }
      }
     }
    }
    ColumnLayout {
     visible: root.mode === 1
     Layout.fillWidth: true
     Caption { text: bridge.packStatus; Layout.fillWidth: true }
     Action { text: root.t('ocr.btn_download_source'); enabled: bridge.canDownload; Layout.fillWidth: true; onClicked: bridge.download(false) }
     Action { text: root.t('ocr.btn_download_bundle'); Layout.fillWidth: true; onClicked: bridge.download(true) }
     Action { text: root.t('ocr.btn_install_engine'); Layout.fillWidth: true; onClicked: bridge.installEngine() }
    }
    Action {
     primary: true
     text: root.t('ws.btn_start').replace('{mode}', root.names[root.mode])
     tip: root.t('tip.select')
     Layout.fillWidth: true
     onClicked: bridge.start(root.codes[root.mode])
    }
    GridLayout {
     visible: root.mode === 0
     columns: 2
     Layout.fillWidth: true
     Action { text: root.t('ws.btn_translate'); tip: root.t('tip.translate'); Layout.fillWidth: true; onClicked: bridge.action('translate') }
     Action { text: root.t('ws.btn_pause'); tip: root.t('tip.pause'); Layout.fillWidth: true; onClicked: bridge.action('pause') }
     Action { text: root.t('ws.btn_overlay'); tip: root.t('tip.overlay'); Layout.fillWidth: true; onClicked: bridge.action('overlay') }
     Action { text: root.t('ws.btn_settings'); Layout.fillWidth: true; onClicked: bridge.page(2) }
    }
    ColumnLayout {
     visible: root.mode === 0
     Layout.fillWidth: true
     spacing: 4
     Action {
      text: bridge.middleClick ? root.t('ws.mid_on') : root.t('ws.mid_off')
      tip: root.t('tip.mid_click')
      Layout.fillWidth: true
      onClicked: bridge.toggleMiddleClick()
     }
     Caption {
      text: bridge.middleClick ? root.t('ws.mid_on_hint') : root.t('ws.mid_off_hint')
      Layout.fillWidth: true
     }
    }
    Caption { text: bridge.usage; Layout.fillWidth: true }
   }
   Rectangle {
    Layout.fillWidth: true
    Layout.preferredWidth: 440
    Layout.alignment: Qt.AlignTop
    implicitHeight: root.wide ? Math.max(520, root.height - 25) : 260
    radius: 16
    color: root.panel
    ColumnLayout {
     anchors.fill: parent
     anchors.margins: 18
     Label {
      text: root.t('ws.recent_title')
      color: root.fg
      font.pixelSize: 20
      font.bold: true
      font.family: root.uiFont
      wrapMode: Text.WordWrap
      Layout.fillWidth: true
     }
     ScrollView {
      Layout.fillWidth: true
      Layout.fillHeight: true
      clip: true
      TextArea {
       text: bridge.result || root.t('ws.recent_empty')
       color: root.fg
       font.family: root.uiFont
       readOnly: true
       wrapMode: TextEdit.Wrap
       background: Rectangle { color: root.color; radius: 8 }
      }
     }
     Action { text: root.t('ws.btn_open_editor'); Layout.fillWidth: true; onClicked: bridge.page(1) }
    }
   }
  }
 }
}
