import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.private.volume

PlasmoidItem {
    id: root

    // Tracks active recording streams (applications currently using a mic)
    SourceOutputModel {
        id: sourceOutputModel
    }

    readonly property var source: PreferredDevice.source
    readonly property bool hasMic: source !== null && source !== undefined
    readonly property bool isMuted: hasMic && source.muted
    readonly property bool isMicInUse: sourceOutputModel.count > 0
    readonly property bool shouldShow: hasMic && (!Plasmoid.configuration.hideWhenUnused || isMicInUse)

    // Hide the widget completely from the panel when no mic is connected or when unused (if enabled)
    Plasmoid.status: shouldShow ? PlasmaCore.Types.ActiveStatus : PlasmaCore.Types.HiddenStatus

    // Use the same icon view for both panel (compact) and plasmawindowed (full)
    preferredRepresentation: compactRepresentation
    fullRepresentation: compactRepresentation

    toolTipMainText: {
        if (!hasMic) return "No Microphone"
        return isMuted ? "Microphone Muted" : "Microphone Active"
    }
    toolTipSubText: {
        if (!hasMic) return ""
        const deviceName = source.description || "Default Input Device"
        return isMicInUse ? deviceName + " (In Use)" : deviceName
    }

    compactRepresentation: MouseArea {
        id: compactRoot

        visible: root.shouldShow
        acceptedButtons: Qt.LeftButton
        hoverEnabled: true

        implicitWidth: root.shouldShow ? Kirigami.Units.iconSizes.medium : 0
        implicitHeight: root.shouldShow ? Kirigami.Units.iconSizes.medium : 0
        Layout.minimumWidth: root.shouldShow ? Kirigami.Units.iconSizes.small : 0
        Layout.minimumHeight: root.shouldShow ? Kirigami.Units.iconSizes.small : 0
        Layout.preferredWidth: root.shouldShow ? Kirigami.Units.iconSizes.medium : 0
        Layout.preferredHeight: root.shouldShow ? Kirigami.Units.iconSizes.medium : 0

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
