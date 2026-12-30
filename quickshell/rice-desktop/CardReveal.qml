import QtQuick
import QtQuick.Effects
import QtQuick.Shapes

Item {
    id: reveal
    anchors.fill: parent
    default property alias content: viewport.data
    required property Joint glass
    property bool rounding: false

    data: [
        // Mask the foreground with the same outline as the glass during the reveal.
        Shape {
            id: outline
            anchors.fill: parent
            visible: false
            layer.enabled: viewport.layer.enabled
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                fillColor: "white"
                strokeWidth: -1
                PathSvg { path: reveal.glass.cardPath }
            }
        },
        Item {
            id: viewport
            anchors.fill: parent
            clip: true
            layer.enabled: reveal.rounding && reveal.visible && width > 0 && height > 0
                && GraphicsInfo.api !== GraphicsInfo.Software
            layer.effect: MultiEffect {
                autoPaddingEnabled: false
                maskEnabled: true
                maskSource: outline
            }
        }
    ]
}
