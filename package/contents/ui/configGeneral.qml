import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_activeIcon: activeIconField.text
    property alias cfg_mutedIcon: mutedIconField.text

    Kirigami.FormLayout {
        QQC2.TextField {
            id: activeIconField
            Kirigami.FormData.label: i18n("Active icon name:")
        }
        QQC2.TextField {
            id: mutedIconField
            Kirigami.FormData.label: i18n("Muted icon name:")
        }
    }
}
