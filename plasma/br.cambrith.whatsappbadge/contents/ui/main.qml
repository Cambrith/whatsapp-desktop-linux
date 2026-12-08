import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasma5support as P5Support
import org.kde.plasma.workspace.dbus as DBus

// Lançador do WhatsApp para o painel, com balão vermelho de não lidas.
// O contador vem do wrapper ~/.local/bin/whatsapp (serviço D-Bus br.cambrith.WhatsAppBadge).
PlasmoidItem {
    id: root

    property int count: 0
    readonly property string service: "br.cambrith.WhatsAppBadge"

    preferredRepresentation: fullRepresentation
    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    toolTipMainText: "WhatsApp"
    toolTipSubText: count === 1 ? "1 mensagem não lida"
                  : count > 1 ? count + " mensagens não lidas"
                  : "Troque mensagens, chamadas e vídeos"

    function poll() {
        if (!watcher.registered) {
            root.count = 0;
            return;
        }
        DBus.SessionBus.asyncCall({
            service: root.service,
            path: "/Badge",
            iface: "br.cambrith.WhatsAppBadge",
            member: "Count",
            arguments: [],
            signature: ""
        }, reply => {
            // Resposta vem como {value: {value: N}} (int32 empacotado)
            let v = reply && reply.value;
            if (v !== null && typeof v === "object" && "value" in v)
                v = v.value;
            root.count = Math.max(0, Number(v) || 0);
        }, error => { root.count = 0; });
    }

    DBus.DBusServiceWatcher {
        id: watcher
        busType: DBus.BusType.Session
        watchedService: root.service
        onRegisteredChanged: root.poll()
    }

    Timer {
        interval: 1000
        repeat: true
        running: watcher.registered
        triggeredOnStart: true
        onTriggered: root.poll()
    }

    P5Support.DataSource {
        id: launcher
        engine: "executable"
        connectedSources: []
        onNewData: source => disconnectSource(source)
    }

    fullRepresentation: MouseArea {
        id: area

        readonly property bool horizontal: Plasmoid.formFactor !== PlasmaCore.Types.Vertical
        Layout.minimumWidth: horizontal ? height : Kirigami.Units.iconSizes.small
        Layout.minimumHeight: horizontal ? Kirigami.Units.iconSizes.small : width
        Layout.maximumWidth: horizontal ? height : -1
        Layout.maximumHeight: horizontal ? -1 : width

        hoverEnabled: true
        acceptedButtons: Qt.LeftButton
        onClicked: launcher.connectSource("kstart --application whatsapp")

        Kirigami.Icon {
            id: icon
            anchors.fill: parent
            source: "whatsapp"
            active: area.containsMouse
        }

        // Balão compacto, contido no quadrante superior direito do glifo.
        // Leitura a distância: tamanho em pixels inteiros, dígitos Inter Bold
        // com hinting nativo (bordas nítidas) e branco sobre vermelho; sem anel.
        Rectangle {
            id: badge
            visible: root.count > 0
            readonly property string label: root.count > 99 ? "99+" : String(root.count)
            // Círculo de ~11 px no ícone de 20 px do painel; o número ocupa ~70%
            // da altura e fica centralizado, com respiro até a borda vermelha
            readonly property int d: Math.max(11, Math.round(icon.paintedHeight * 0.55))
            readonly property int fontPx: Math.max(7, Math.round(d * 0.7))

            height: d
            width: label.length === 1 ? d
                 : label.length === 2 ? d + Math.round(d * 0.5)
                 : d + Math.round(d * 1.0)
            radius: d / 2
            color: "#E5212E"
            antialiasing: true

            // Borda direita e topo alinhados ao canto do glifo, em pixel inteiro
            x: Math.round((area.width + icon.paintedWidth) / 2 - width)
            y: Math.round((area.height - icon.paintedHeight) / 2)

            Text {
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: badge.label
                color: "#FFFFFF"
                font.family: "Inter"
                font.weight: Font.Bold
                font.features: { "tnum": 1 }
                font.pixelSize: badge.label.length === 1 ? badge.fontPx : badge.fontPx - 1
                renderType: Text.NativeRendering
            }
        }
    }
}
