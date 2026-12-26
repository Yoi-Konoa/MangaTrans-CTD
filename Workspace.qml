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
 property int mode: 0
 property bool wide: width >= 950
 property var codes: ['original','text','quick','full']
 property var names: ['Đọc truyện thông minh','Quét chữ','Quét nhanh','Quét toàn màn hình']
 property var descriptions: ['Cân bằng tốt nhất, đề nghị.','OCR Local · Không tốn quota','Dịch vùng được chọn','Sử dụng nhiều quota API hơn.']
 component Caption: Label { color: root.muted; wrapMode: Text.WordWrap; font.pixelSize: 13 }
 component Action: Button {
  id: action
  property bool primary: false
  font.pixelSize: 14
  padding: 12
  contentItem: Text { text: action.text; color: action.primary ? root.color : root.fg; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter; wrapMode: Text.WordWrap; font: action.font }
  background: Rectangle { radius: 10; color: action.primary ? root.accent : root.panel; border.color: action.hovered ? root.accent : root.edge; opacity: action.enabled ? 1 : 0.45 }
 }
 ScrollView {
  anchors.fill: parent; clip: true; contentWidth: availableWidth
  GridLayout {
   width: parent.width; columns: root.wide ? 2 : 1; columnSpacing: 20; rowSpacing: 16
   ColumnLayout {
    Layout.fillWidth: true; Layout.preferredWidth: 540; spacing: 14
    Rectangle {
     Layout.fillWidth: true; implicitHeight: 100; radius: 16; color: root.panel
     Column { anchors.fill: parent; anchors.margins: 18; spacing: 6
      Label { text: 'Không gian dịch thuật'; color: root.fg; font.pixelSize: 24; font.bold: true }
      Caption { text: 'Mọi câu chuyện, mọi ngôn ngữ.' }
     }
    }
    GridLayout {
     columns: root.width < 520 ? 1 : 2; Layout.fillWidth: true
     ColumnLayout { Layout.fillWidth: true
      Caption { text: 'Ngôn ngữ nguồn' }
      ComboBox { Layout.fillWidth: true; model: ['Tự nhận diện'].concat(bridge.languages); currentIndex: bridge.source; onActivated: bridge.setSource(currentIndex) }
     }
     ColumnLayout { Layout.fillWidth: true
      Caption { text: 'Dịch sang' }
      ComboBox { Layout.fillWidth: true; model: bridge.languages; currentIndex: bridge.target; onActivated: bridge.setTarget(currentIndex) }
     }
    }
    Label { text: 'Chế độ hoạt động'; color: root.fg; font.pixelSize: 18; font.bold: true }
    GridLayout {
     Layout.fillWidth: true; columns: root.width < 520 ? 1 : 2; columnSpacing: 10; rowSpacing: 10
     Repeater {
      model: 4
      delegate: Rectangle {
       required property int index
       Layout.fillWidth: true; Layout.preferredWidth: 210; implicitHeight: 106; radius: 12; color: root.panel; border.color: root.mode === index ? root.accent : root.edge; border.width: root.mode === index ? 2 : 1
       ColumnLayout { anchors.fill: parent; anchors.margins: 12; spacing: 4
        Label { text: ['▤','▧','ϟ','▣'][index] + '   ' + (root.mode === index ? '✓' : ''); color: root.accent; font.pixelSize: 19 }
        Label { text: root.names[index]; color: root.fg; font.bold: true; wrapMode: Text.WordWrap; Layout.fillWidth: true }
        Caption { text: root.descriptions[index]; Layout.fillWidth: true }
       }
       MouseArea { anchors.fill: parent; onClicked: root.mode = index }
      }
     }
    }
    ColumnLayout {
     visible: root.mode === 1; Layout.fillWidth: true
     Caption { text: bridge.packStatus; Layout.fillWidth: true }
     Action { text: 'Tải gói OCR ngôn ngữ nguồn'; enabled: bridge.canDownload; Layout.fillWidth: true; onClicked: bridge.download(false) }
     Action { text: 'Tải bộ Nhật · Việt · Anh'; Layout.fillWidth: true; onClicked: bridge.download(true) }
     Action { text: 'Cài Tesseract OCR'; Layout.fillWidth: true; onClicked: bridge.installEngine() }
    }
    Action { primary: true; text: 'Bắt đầu · ' + root.names[root.mode]; Layout.fillWidth: true; onClicked: bridge.start(root.codes[root.mode]) }
    GridLayout {
     visible: root.mode === 0; columns: 2; Layout.fillWidth: true
     Action { text: 'Dịch ngay · Alt+W'; Layout.fillWidth: true; onClicked: bridge.action('translate') }
     Action { text: 'Tạm dừng · Alt+S'; Layout.fillWidth: true; onClicked: bridge.action('pause') }
     Action { text: 'Ẩn/hiện chữ · Alt+H'; Layout.fillWidth: true; onClicked: bridge.action('overlay') }
     Action { text: 'Thiết lập'; Layout.fillWidth: true; onClicked: bridge.page(2) }
    }
    ColumnLayout {
     visible: root.mode === 0; Layout.fillWidth: true; spacing: 4
     Action {
      text: bridge.middleClick ? 'Chuột giữa để dịch (1 tay): ĐANG BẬT ✓' : 'Chuột giữa để dịch (1 tay): ĐANG TẮT'
      Layout.fillWidth: true
      onClicked: bridge.toggleMiddleClick()
     }
     Caption {
      text: bridge.middleClick ? 'Đang tạm thay thế chuột giữa trong cửa sổ truyện (chừa thanh tab trên cùng). Bấm để tắt.' : 'Đã tắt — nút chuột giữa hoạt động mặc định.'
      Layout.fillWidth: true
     }
    }
    Caption { text: bridge.usage; Layout.fillWidth: true }
   }
   Rectangle {
    Layout.fillWidth: true; Layout.preferredWidth: 440; Layout.alignment: Qt.AlignTop; implicitHeight: root.wide ? Math.max(520,root.height-25) : 240; radius: 16; color: root.panel
    ColumnLayout { anchors.fill: parent; anchors.margins: 18
     Label { text: 'Kết quả gần đây'; color: root.fg; font.pixelSize: 20; font.bold: true }
     ScrollView { Layout.fillWidth: true; Layout.fillHeight: true; clip: true
      TextArea { text: bridge.result || 'Bản dịch hoặc văn bản đã quét sẽ xuất hiện tại đây.'; color: root.fg; readOnly: true; wrapMode: TextEdit.Wrap; background: Rectangle { color: root.color; radius: 8 } }
     }
     Action { text: 'Mở trình chỉnh sửa'; Layout.fillWidth: true; onClicked: bridge.page(1) }
    }
   }
  }
 }
}
