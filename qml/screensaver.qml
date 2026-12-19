import QtQuick
import QtQuick.Window
import "themes_data.js" as ThemeData

Window {
    id: root
    visibility: Window.FullScreen
    visible: true
    color: activePalette.bg
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint

    property string activeId: ThemeData.currentId
    property var activePalette: ThemeData.activePalette
    property bool canDismiss: false
    property real lastMouseX: -1
    property real lastMouseY: -1
    property real t: 0.0
    property var particles: []
    property var streams: []

    function themeLogo(id) {
        switch (id) {
        case "tokyo-night":
            return "▀█▀ █▀█ █▄▀ █▄█ █▀█   █▄ █ █ █▀▀ █ █ ▀█▀\n █  █▄█ █ █  █  █▄█   █ ▀█ █ █▄█ █▀█  █ ";
        case "catppuccin-mocha":
            return "█▀▀ █▀█ ▀█▀ █▀█ █▀█ █ █ █▀▀ █▀▀ █ █▄ █\n█▄▄ █▀█  █  █▀▀ █▀▀ █▄█ █▄▄ █▄▄ █ █ ▀█";
        case "nord":
            return "█▄ █ █▀█ █▀█ █▀▄\n█ ▀█ █▄█ █▀▄ █▄▀";
        case "gruvbox-dark":
            return "█▀▀ █▀█ █ █ █ █ █▄▄ █▀█ ▀▄▀\n█▄█ █▀▄ █▄█ ▀▄▀ █▄█ █▄█ █ █";
        case "rose-pine":
            return "█▀█ █▀█ █▀▀ █▀▀   █▀█ █ █▄ █ █▀▀\n█▀▄ █▄█ ▄▄█ ██▄   █▀▀ █ █ ▀█ ██▄";
        case "kanagawa":
            return "█▄▀ █▀█ █▄ █ █▀█ █▀▀ █▀█ █ █ █ █▀█\n█ █ █▀█ █ ▀█ █▀█ █▄█ █▀█ ▀▄▀▄▀ █▀█";
        case "cachyos":
            return "█▀▀ █▀█ █▀▀ █ █ █▄█ █▀█ █▀▀\n█▄▄ █▀█ █▄▄ █▀█  █  █▄█ ▄▄█";
        case "everforest":
            return "█▀▀ █ █ █▀▀ █▀█ █▀▀ █▀█ █▀█ █▀▀ █▀▀ ▀█▀\n██▄ ▀▄▀ ██▄ █▀▄ █▀  █▄█ █▀▄ ██▄ ▄▄█  █ ";
        case "dracula":
            return "█▀▄ █▀█ █▀█ █▀▀ █ █ █   █▀█\n█▄▀ █▀▄ █▀█ █▄▄ █▄█ █▄▄ █▀█";
        case "one-dark":
            return "█▀█ █▄ █ █▀▀   █▀▄ █▀█ █▀█ █▄▀\n█▄█ █ ▀█ ██▄   █▄▀ █▀█ █▀▄ █ █";
        case "solarized-dark":
            return "█▀▀ █▀█ █   █▀█ █▀█ █ ▀█ █▀▀ █▀▄\n▄▄█ █▄█ █▄▄ █▀█ █▀▄ █ █▄ ██▄ █▄▀";
        case "catppuccin-latte":
            return "█▀▀ █▀█ ▀█▀ █▀█ █▀█ █ █   █   █▀█ ▀█▀ ▀█▀ █▀▀\n█▄▄ █▀█  █  █▀▀ █▀▀ █▄█   █▄▄ █▀█  █   █  ██▄";
        default:
            return activePalette.name.toUpperCase();
        }
    }

    function initScene(w, h) {
        if (w <= 0 || h <= 0) return;
        var p = [];
        var i;
        if (activeId === "tokyo-night") {
            var cols = Math.max(20, Math.floor(w / 24));
            var st = [];
            for (i = 0; i < cols; i++) {
                st.push({
                    x: i * 24 + 8,
                    y: Math.random() * h,
                    speed: 2.5 + Math.random() * 4.5,
                    len: 8 + Math.floor(Math.random() * 14)
                });
            }
            streams = st;
        } else if (activeId === "catppuccin-mocha") {
            var colors = [activePalette.accent, activePalette.red, activePalette.blue, activePalette.cyan, activePalette.yellow];
            for (i = 0; i < 42; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vx: (Math.random() - 0.5) * 0.6,
                    vy: (Math.random() - 0.5) * 0.6,
                    r: 4 + Math.random() * 18,
                    c: colors[i % colors.length],
                    a: 0.12 + Math.random() * 0.25
                });
            }
            particles = p;
        } else if (activeId === "rose-pine") {
            var rcolors = [activePalette.accent, activePalette.red, activePalette.purple, activePalette.cyan];
            for (i = 0; i < 55; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vx: -0.3 + Math.random() * 0.6,
                    vy: 0.35 + Math.random() * 0.7,
                    r: 2.5 + Math.random() * 4.5,
                    phase: Math.random() * Math.PI * 2,
                    c: rcolors[i % rcolors.length]
                });
            }
            particles = p;
        } else if (activeId === "cachyos") {
            for (i = 0; i < 110; i++) {
                p.push({
                    x: (Math.random() - 0.5) * w,
                    y: (Math.random() - 0.5) * h,
                    z: Math.random() * w
                });
            }
            particles = p;
        } else if (activeId === "everforest" || activeId === "catppuccin-latte") {
            var ecolors = [activePalette.accent, activePalette.green, activePalette.cyan, activePalette.yellow];
            for (i = 0; i < 48; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vx: (Math.random() - 0.5) * 0.45,
                    vy: -0.25 - Math.random() * 0.45,
                    r: 3 + Math.random() * 10,
                    phase: Math.random() * Math.PI * 2,
                    c: ecolors[i % ecolors.length]
                });
            }
            particles = p;
        } else if (activeId === "one-dark") {
            for (i = 0; i < 36; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vx: (Math.random() - 0.5) * 0.7,
                    vy: (Math.random() - 0.5) * 0.7
                });
            }
            particles = p;
        }
    }

    Timer {
        interval: 600
        running: true
        repeat: false
        onTriggered: root.canDismiss = true
    }

    Timer {
        interval: 33
        running: true
        repeat: true
        onTriggered: {
            root.t += 0.033;
            bgCanvas.requestPaint();
        }
    }

    Canvas {
        id: bgCanvas
        anchors.fill: parent
        onWidthChanged: root.initScene(width, height)
        onHeightChanged: root.initScene(width, height)

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;
            if (w <= 0 || h <= 0) return;

            ctx.fillStyle = root.activePalette.bg;
            ctx.fillRect(0, 0, w, h);

            var i, j;
            if (root.activeId === "tokyo-night") {
                ctx.font = "14px monospace";
                var chars = "01アイウエオカキクケコサシスセソ";
                for (i = 0; i < root.streams.length; i++) {
                    var s = root.streams[i];
                    s.y += s.speed;
                    if (s.y - s.len * 16 > h) s.y = -20;
                    for (j = 0; j < s.len; j++) {
                        var cy = s.y - j * 16;
                        if (cy < 0 || cy > h) continue;
                        ctx.globalAlpha = Math.max(0.05, 1.0 - j / s.len) * 0.55;
                        ctx.fillStyle = j === 0 ? root.activePalette.cyan : root.activePalette.accent;
                        var ch = chars.charAt(Math.floor((i * 7 + j * 13 + root.t * 8) % chars.length));
                        ctx.fillText(ch, s.x, cy);
                    }
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "catppuccin-mocha") {
                for (i = 0; i < root.particles.length; i++) {
                    var b = root.particles[i];
                    b.x += b.vx;
                    b.y += b.vy;
                    if (b.x < -30) b.x = w + 30;
                    if (b.x > w + 30) b.x = -30;
                    if (b.y < -30) b.y = h + 30;
                    if (b.y > h + 30) b.y = -30;
                    ctx.globalAlpha = b.a;
                    ctx.fillStyle = b.c;
                    ctx.beginPath();
                    ctx.arc(b.x, b.y, b.r, 0, Math.PI * 2);
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "nord") {
                var bands = [root.activePalette.accent, root.activePalette.green, root.activePalette.blue, root.activePalette.purple];
                for (i = 0; i < bands.length; i++) {
                    ctx.beginPath();
                    ctx.moveTo(0, h * 0.5);
                    for (var x = 0; x <= w; x += 24) {
                        var y = h * (0.28 + i * 0.1) + Math.sin(x * 0.004 + root.t * (0.7 + i * 0.15) + i) * 55
                              + Math.cos(x * 0.009 - root.t * 0.5) * 25;
                        ctx.lineTo(x, y);
                    }
                    ctx.lineTo(w, h);
                    ctx.lineTo(0, h);
                    ctx.closePath();
                    ctx.globalAlpha = 0.10;
                    ctx.fillStyle = bands[i];
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "gruvbox-dark") {
                ctx.strokeStyle = root.activePalette.surface;
                ctx.lineWidth = 1;
                ctx.globalAlpha = 0.45;
                for (var gy = 0; gy < h; gy += 6) {
                    ctx.beginPath();
                    ctx.moveTo(0, gy);
                    ctx.lineTo(w, gy);
                    ctx.stroke();
                }
                var pulse = 0.14 + 0.08 * Math.sin(root.t * 1.8);
                ctx.globalAlpha = pulse;
                ctx.strokeStyle = root.activePalette.accent;
                ctx.lineWidth = 2;
                var step = 64;
                var offset = (root.t * 18) % step;
                for (var gx = -step; gx < w + step; gx += step) {
                    ctx.beginPath();
                    ctx.moveTo(gx + offset, 0);
                    ctx.lineTo(gx + offset, h);
                    ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "rose-pine") {
                for (i = 0; i < root.particles.length; i++) {
                    var rp = root.particles[i];
                    rp.x += rp.vx + Math.sin(root.t * 1.5 + rp.phase) * 0.4;
                    rp.y += rp.vy;
                    if (rp.y > h + 10) {
                        rp.y = -10;
                        rp.x = Math.random() * w;
                    }
                    ctx.globalAlpha = 0.25 + 0.25 * Math.sin(root.t * 2.2 + rp.phase);
                    ctx.fillStyle = rp.c;
                    ctx.beginPath();
                    ctx.arc(rp.x, rp.y, rp.r, 0, Math.PI * 2);
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "kanagawa") {
                var wcolors = [root.activePalette.surface, root.activePalette.selection, root.activePalette.blue, root.activePalette.cyan];
                for (i = 0; i < wcolors.length; i++) {
                    ctx.beginPath();
                    ctx.moveTo(0, h);
                    for (var wx = 0; wx <= w; wx += 20) {
                        var wy = h * (0.52 + i * 0.1) + Math.sin(wx * 0.006 + root.t * (0.8 + i * 0.2) + i * 1.3) * 28;
                        ctx.lineTo(wx, wy);
                    }
                    ctx.lineTo(w, h);
                    ctx.closePath();
                    ctx.globalAlpha = 0.24;
                    ctx.fillStyle = wcolors[i];
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "cachyos") {
                var cx = w * 0.5;
                var cy2 = h * 0.5;
                for (i = 0; i < root.particles.length; i++) {
                    var st2 = root.particles[i];
                    st2.z -= 8;
                    if (st2.z <= 1) {
                        st2.x = (Math.random() - 0.5) * w;
                        st2.y = (Math.random() - 0.5) * h;
                        st2.z = w;
                    }
                    var sx = cx + (st2.x / st2.z) * (w * 0.4);
                    var sy = cy2 + (st2.y / st2.z) * (w * 0.4);
                    var sz = Math.max(1.2, (1 - st2.z / w) * 4.5);
                    ctx.globalAlpha = Math.max(0.15, 1 - st2.z / w);
                    ctx.fillStyle = i % 3 === 0 ? root.activePalette.accent : root.activePalette.cyan;
                    ctx.beginPath();
                    ctx.arc(sx, sy, sz, 0, Math.PI * 2);
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "everforest" || root.activeId === "catppuccin-latte") {
                for (i = 0; i < root.particles.length; i++) {
                    var ep = root.particles[i];
                    ep.x += ep.vx + Math.sin(root.t * 1.2 + ep.phase) * 0.35;
                    ep.y += ep.vy;
                    if (ep.y < -20) {
                        ep.y = h + 20;
                        ep.x = Math.random() * w;
                    }
                    ctx.globalAlpha = 0.18 + 0.18 * Math.sin(root.t * 1.8 + ep.phase);
                    ctx.fillStyle = ep.c;
                    ctx.beginPath();
                    ctx.arc(ep.x, ep.y, ep.r, 0, Math.PI * 2);
                    ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "dracula" || root.activeId === "solarized-dark") {
                var rcx = w * 0.5;
                var rcy = h * 0.5;
                var rcolors = [root.activePalette.accent, root.activePalette.purple, root.activePalette.cyan, root.activePalette.yellow];
                for (i = 0; i < 6; i++) {
                    var rad = ((root.t * 45 + i * 90) % 540) + 40;
                    ctx.globalAlpha = Math.max(0.03, 0.25 * (1.0 - rad / 580));
                    ctx.strokeStyle = rcolors[i % rcolors.length];
                    ctx.lineWidth = 2;
                    ctx.beginPath();
                    ctx.arc(rcx, rcy, rad, 0, Math.PI * 2);
                    ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "one-dark") {
                ctx.strokeStyle = root.activePalette.accent;
                ctx.fillStyle = root.activePalette.cyan;
                for (i = 0; i < root.particles.length; i++) {
                    var n1 = root.particles[i];
                    n1.x += n1.vx;
                    n1.y += n1.vy;
                    if (n1.x < 0 || n1.x > w) n1.vx *= -1;
                    if (n1.y < 0 || n1.y > h) n1.vy *= -1;
                    ctx.globalAlpha = 0.45;
                    ctx.beginPath();
                    ctx.arc(n1.x, n1.y, 2.5, 0, Math.PI * 2);
                    ctx.fill();
                    for (j = i + 1; j < root.particles.length; j++) {
                        var n2 = root.particles[j];
                        var dx = n1.x - n2.x;
                        var dy = n1.y - n2.y;
                        var dist = Math.sqrt(dx * dx + dy * dy);
                        if (dist < 150) {
                            ctx.globalAlpha = (1.0 - dist / 150) * 0.22;
                            ctx.beginPath();
                            ctx.moveTo(n1.x, n1.y);
                            ctx.lineTo(n2.x, n2.y);
                            ctx.stroke();
                        }
                    }
                }
                ctx.globalAlpha = 1.0;
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 18

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.themeLogo(root.activeId)
            color: root.activePalette.accent
            font.family: "monospace"
            font.pixelSize: 18
            font.bold: true
            horizontalAlignment: Text.AlignHCenter

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                NumberAnimation { from: 0.72; to: 1.0; duration: 2400; easing.type: Easing.InOutSine }
                NumberAnimation { from: 1.0; to: 0.72; duration: 2400; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: clockText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(new Date(), "HH:mm:ss")
            color: root.activePalette.fg
            font.family: "monospace"
            font.pixelSize: 48
            font.bold: true
        }

        Text {
            id: dateText
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatDate(new Date(), "dddd, MMMM d") + "  ·  " + root.activePalette.name
            color: root.activePalette.fg_dim
            font.family: "monospace"
            font.pixelSize: 14
        }

        Timer {
            interval: 1000
            running: true
            repeat: true
            onTriggered: {
                var now = new Date();
                clockText.text = Qt.formatTime(now, "HH:mm:ss");
                dateText.text = Qt.formatDate(now, "dddd, MMMM d") + "  ·  " + root.activePalette.name;
            }
        }
    }

    Item {
        anchors.fill: parent
        focus: true
        Keys.onPressed: function(event) {
            event.accepted = true;
            Qt.quit();
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.BlankCursor
        onClicked: Qt.quit()
        onPositionChanged: function(mouse) {
            if (!root.canDismiss) {
                root.lastMouseX = mouse.x;
                root.lastMouseY = mouse.y;
                return;
            }
            if (root.lastMouseX < 0) {
                root.lastMouseX = mouse.x;
                root.lastMouseY = mouse.y;
                return;
            }
            var dx = mouse.x - root.lastMouseX;
            var dy = mouse.y - root.lastMouseY;
            if (dx * dx + dy * dy > 144) {
                Qt.quit();
            }
        }
    }
}
