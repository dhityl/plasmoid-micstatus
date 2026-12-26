import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.private.volume

PlasmoidItem {
    id: root

    readonly property var source: PreferredDevice.source
    readonly property bool hasMic: source !== null && source !== undefined
    readonly property bool isMuted: hasMic && source.muted

    // Hide the widget completely from the panel if no microphone is connected
    Plasmoid.status: hasMic ? PlasmaCore.Types.ActiveStatus : PlasmaCore.Types.HiddenStatus

    // Use the same icon view for both panel (compact) and plasmawindowed (full)
    preferredRepresentation: compactRepresentation
    fullRepresentation: compactRepresentation

    toolTipMainText: {
        if (!hasMic) return "No Microphone"
        return isMuted ? "Microphone Muted" : "Microphone Active"
    }
    toolTipSubText: hasMic ? (source.description || "Default Input Device") : ""

    onSourceChanged: console.warn("MicStatus | source:", source ? source.description : "none")
    onIsMutedChanged: console.warn("MicStatus | muted:", isMuted)

    compactRepresentation: MouseArea {
        id: compactRoot

        visible: root.hasMic
        acceptedButtons: Qt.LeftButton
        hoverEnabled: true

        implicitWidth: root.hasMic ? Kirigami.Units.iconSizes.medium : 0
        implicitHeight: root.hasMic ? Kirigami.Units.iconSizes.medium : 0
        Layout.minimumWidth: root.hasMic ? Kirigami.Units.iconSizes.small : 0
        Layout.minimumHeight: root.hasMic ? Kirigami.Units.iconSizes.small : 0
        Layout.preferredWidth: root.hasMic ? Kirigami.Units.iconSizes.medium : 0
        Layout.preferredHeight: root.hasMic ? Kirigami.Units.iconSizes.medium : 0

        onClicked: {
            if (root.hasMic) {
                root.source.muted = !root.source.muted
            }
        }

        Kirigami.Icon {
            anchors.fill: parent
            source: root.isMuted
                ? (Plasmoid.configuration.mutedIcon || "microphone-sensitivity-muted")
                : (Plasmoid.configuration.activeIcon || "audio-input-microphone")
            color: root.isMuted ? Kirigami.Theme.negativeTextColor : Kirigami.Theme.textColor
            active: compactRoot.containsMouse
        }
    }
}
