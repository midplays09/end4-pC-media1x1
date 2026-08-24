import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import Quickshell.Services.Mpris
import qs
import qs.services
import qs.modules.common
import qs.modules.common.functions
import qs.modules.common.widgets
import qs.modules.ii.background.widgets

AbstractBackgroundWidget {
    id: root
    property MprisPlayer currentPlayer: MprisController.activePlayer
    readonly property string artUrl: MprisController.artUrl
    implicitWidth: 132
    implicitHeight: 120

    StyledRectangularShadow { target: card; z: -2 }
    Rectangle {
        id: card
        anchors.fill: parent
        radius: Appearance.rounding?.verylarge ?? 30
        color: Appearance.colors.colPrimaryContainer
        layer.enabled: true
        layer.effect: OpacityMask {
            maskSource: Rectangle { width: card.width; height: card.height; radius: card.radius; antialiasing: true }
        }
        StyledImage {
            anchors.fill: parent
            source: root.artUrl
            fillMode: Image.PreserveAspectCrop
            cache: false
            antialiasing: true
            visible: root.artUrl !== ""
        }
        MaterialSymbol {
            anchors.centerIn: parent
            text: "music_note"
            iconSize: 40
            fill: 1
            color: Appearance.colors.colOnSecondaryContainer
            visible: root.artUrl === ""
        }
        Rectangle {
            anchors.fill: parent
            gradient: Gradient {
                GradientStop { position: 0; color: "transparent" }
                GradientStop { position: .5; color: ColorUtils.transparentize("#000000", .85) }
                GradientStop { position: 1; color: ColorUtils.transparentize("#000000", .1) }
            }
        }
        RowLayout {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottomMargin: 10
            spacing: 4
            visible: root.currentPlayer !== null
            RippleButton {
                implicitWidth: 26; implicitHeight: 26; buttonRadius: Appearance.rounding?.full ?? 999
                colBackground: "transparent"; colBackgroundHover: ColorUtils.transparentize("#ffffff", .8); colRipple: ColorUtils.transparentize("#ffffff", .7)
                downAction: () => root.currentPlayer?.previous()
                MaterialSymbol { anchors.centerIn: parent; text: "skip_previous"; iconSize: 16; fill: 1; color: Appearance.colors.colPrimary }
            }
            MaterialShapeWrappedMaterialSymbol {
                shape: MaterialShape.Shape.Cookie12Sided; color: Appearance.colors.colPrimary; colSymbol: Appearance.colors.colOnPrimary
                text: root.currentPlayer?.isPlaying ? "pause" : "play_arrow"; iconSize: 18; fill: 1; padding: 6
                MouseArea { anchors.fill: parent; onClicked: root.currentPlayer?.togglePlaying() }
            }
            RippleButton {
                implicitWidth: 26; implicitHeight: 26; buttonRadius: Appearance.rounding?.full ?? 999
                colBackground: "transparent"; colBackgroundHover: ColorUtils.transparentize("#ffffff", .8); colRipple: ColorUtils.transparentize("#ffffff", .7)
                downAction: () => root.currentPlayer?.next()
                MaterialSymbol { anchors.centerIn: parent; text: "skip_next"; iconSize: 16; fill: 1; color: Appearance.colors.colPrimary }
            }
        }
    }
}
