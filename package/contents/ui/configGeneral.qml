import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.iconthemes as KIconThemes

KCM.SimpleKCM {
    id: root

    property string cfg_activeIcon
    property string cfg_mutedIcon
    property string cfg_activeIconDefault
    property string cfg_mutedIconDefault
    property alias cfg_hideWhenUnused: hideWhenUnusedCheckbox.checked

    KIconThemes.IconDialog {
        id: activeIconDialog
        onIconNameChanged: (iconName) => {
            if (iconName) {
                root.cfg_activeIcon = iconName
            }
        }
    }

    KIconThemes.IconDialog {
        id: mutedIconDialog
        onIconNameChanged: (iconName) => {
            if (iconName) {
                root.cfg_mutedIcon = iconName
            }
        }
    }

    Kirigami.FormLayout {
        RowLayout {
            Kirigami.FormData.label: i18n("Active icon:")

            QQC2.Button {
                icon.name: root.cfg_activeIcon || "audio-input-microphone"
                text: root.cfg_activeIcon || "audio-input-microphone"
                onClicked: activeIconDialog.open()
            }

            QQC2.Button {
                icon.name: "edit-undo"
                display: QQC2.AbstractButton.IconOnly
                QQC2.ToolTip.visible: hovered
                QQC2.ToolTip.text: i18n("Reset to default")
                enabled: root.cfg_activeIcon !== root.cfg_activeIconDefault
                onClicked: root.cfg_activeIcon = root.cfg_activeIconDefault
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Muted icon:")

            QQC2.Button {
                icon.name: root.cfg_mutedIcon || "microphone-sensitivity-muted"
                text: root.cfg_mutedIcon || "microphone-sensitivity-muted"
                onClicked: mutedIconDialog.open()
            }

            QQC2.Button {
                icon.name: "edit-undo"
                display: QQC2.AbstractButton.IconOnly
                QQC2.ToolTip.visible: hovered
                QQC2.ToolTip.text: i18n("Reset to default")
                enabled: root.cfg_mutedIcon !== root.cfg_mutedIconDefault
                onClicked: root.cfg_mutedIcon = root.cfg_mutedIconDefault
            }
        }

        QQC2.CheckBox {
            id: hideWhenUnusedCheckbox
            Kirigami.FormData.label: i18n("Visibility:")
            text: i18n("Hide icon when microphone is not in use")
        }
    }
}
