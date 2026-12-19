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
    property string activeUser: (ThemeData.currentUser || "user")
    property var activePalette: ThemeData.activePalette
    property bool canDismiss: false
    property real lastMouseX: -1
    property real lastMouseY: -1
    property real t: 0.0
    property var particles: []
    property var streams: []

    function renderAscii(str) {
        var glyphs = {
            "A": [" ▄▄▄ ", "█   █", "█████", "█   █", "█   █"],
            "B": ["████ ", "█   █", "████ ", "█   █", "████ "],
            "C": [" ████", "█    ", "█    ", "█    ", " ████"],
            "D": ["████ ", "█   █", "█   █", "█   █", "████ "],
            "E": ["█████", "█    ", "████ ", "█    ", "█████"],
            "F": ["█████", "█    ", "████ ", "█    ", "█    "],
            "G": [" ████", "█    ", "█  ██", "█   █", " ████"],
            "H": ["█   █", "█   █", "█████", "█   █", "█   █"],
            "I": ["█████", "  █  ", "  █  ", "  █  ", "█████"],
            "J": ["█████", "   █ ", "   █ ", "█  █ ", " ██  "],
            "K": ["█   █", "█  █ ", "███  ", "█  █ ", "█   █"],
            "L": ["█    ", "█    ", "█    ", "█    ", "█████"],
            "M": ["█   █", "██ ██", "█ █ █", "█   █", "█   █"],
            "N": ["█   █", "██  █", "█ █ █", "█  ██", "█   █"],
            "O": [" ███ ", "█   █", "█   █", "█   █", " ███ "],
            "P": ["████ ", "█   █", "████ ", "█    ", "█    "],
            "Q": [" ███ ", "█   █", "█   █", "█  ██", " ████"],
            "R": ["████ ", "█   █", "████ ", "█  █ ", "█   █"],
            "S": [" ████", "█    ", " ███ ", "    █", "████ "],
            "T": ["█████", "  █  ", "  █  ", "  █  ", "  █  "],
            "U": ["█   █", "█   █", "█   █", "█   █", " ███ "],
            "V": ["█   █", "█   █", "█   █", " █ █ ", "  █  "],
            "W": ["█   █", "█   █", "█ █ █", "██ ██", "█   █"],
            "X": ["█   █", " █ █ ", "  █  ", " █ █ ", "█   █"],
            "Y": ["█   █", " █ █ ", "  █  ", "  █  ", "  █  "],
            "Z": ["█████", "   █ ", "  █  ", " █   ", "█████"],
            "0": [" ███ ", "█  ██", "█ █ █", "██  █", " ███ "],
            "1": ["  █  ", " ██  ", "  █  ", "  █  ", "█████"],
            "2": ["████ ", "    █", " ███ ", "█    ", "█████"],
            "3": ["████ ", "    █", " ███ ", "    █", "████ "],
            "4": ["█   █", "█   █", "█████", "    █", "    █"],
            "5": ["█████", "█    ", "████ ", "    █", "████ "],
            "6": [" ███ ", "█    ", "████ ", "█   █", " ███ "],
            "7": ["█████", "    █", "   █ ", "  █  ", "  █  "],
            "8": [" ███ ", "█   █", " ███ ", "█   █", " ███ "],
            "9": [" ███ ", "█   █", " ████", "    █", " ███ "],
            "-": ["     ", "     ", "█████", "     ", "     "],
            "_": ["     ", "     ", "     ", "     ", "█████"],
            ".": ["     ", "     ", "     ", "     ", "  █  "],
            " ": ["   ", "   ", "   ", "   ", "   "]
        };
        var s = (str || "USER").toUpperCase();
        var rows = [[], [], [], [], []];
        for (var i = 0; i < s.length; i++) {
            var ch = s.charAt(i);
            var g = glyphs[ch] || ["     ", "     ", "  " + ch + "  ", "     ", "     "];
            for (var r = 0; r < 5; r++) {
                rows[r].push(g[r]);
            }
        }
        return rows.map(function(row) { return row.join("  "); }).join("\n");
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
        } else if (activeId === "everforest") {
            var ecolors = [activePalette.accent, activePalette.green, activePalette.cyan, activePalette.yellow];
            for (i = 0; i < 42; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vx: (Math.random() - 0.5) * 0.4,
                    vy: -0.25 - Math.random() * 0.4,
                    r: 2.5 + Math.random() * 4.5,
                    phase: Math.random() * Math.PI * 2,
                    c: ecolors[i % ecolors.length]
                });
            }
            particles = p;
        } else if (activeId === "catppuccin-latte") {
            var lcolors = [activePalette.accent, activePalette.blue, activePalette.purple, activePalette.cyan];
            for (i = 0; i < 16; i++) {
                p.push({
                    x: Math.random() * w,
                    y: (i / 16) * h,
                    vx: 0.35 + Math.random() * 0.5,
                    rw: 140 + Math.random() * 180,
                    rh: 36 + Math.random() * 28,
                    c: lcolors[i % lcolors.length]
                });
            }
            particles = p;
        } else if (activeId === "monokai-pro") {
            var mcolors = [activePalette.red, activePalette.green, activePalette.yellow, activePalette.cyan, activePalette.purple];
            for (i = 0; i < 45; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vy: 0.8 + Math.random() * 1.6,
                    sz: 8 + Math.random() * 14,
                    c: mcolors[i % mcolors.length]
                });
            }
            particles = p;
        } else if (activeId === "cyberpunk") {
            var ccolors = [activePalette.red, activePalette.cyan, activePalette.yellow, activePalette.purple];
            for (i = 0; i < 28; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    bw: 60 + Math.random() * 220,
                    bh: 3 + Math.random() * 7,
                    vx: (Math.random() > 0.5 ? 1 : -1) * (2.5 + Math.random() * 5),
                    c: ccolors[i % ccolors.length]
                });
            }
            particles = p;
        } else if (activeId === "moonfly") {
            for (i = 0; i < 95; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    r: 1 + Math.random() * 2.2,
                    phase: Math.random() * Math.PI * 2
                });
            }
            particles = p;
        } else if (activeId === "material-ocean") {
            var ocolors = [activePalette.cyan, activePalette.blue, activePalette.purple, activePalette.green];
            for (i = 0; i < 50; i++) {
                p.push({
                    x: Math.random() * w,
                    y: Math.random() * h,
                    vy: 0.5 + Math.random() * 1.1,
                    r: 3 + Math.random() * 8,
                    phase: Math.random() * Math.PI * 2,
                    c: ocolors[i % ocolors.length]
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
        interval: 16
        running: true
        repeat: true
        onTriggered: {
            root.t += 0.016;
            bgCanvas.requestPaint();
        }
    }

    Canvas {
        id: bgCanvas
        anchors.fill: parent
        Component.onCompleted: root.initScene(width, height)
        onWidthChanged: root.initScene(width, height)
        onHeightChanged: root.initScene(width, height)

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;
            if (w <= 0 || h <= 0) return;
            if (root.particles.length === 0 && root.streams.length === 0) {
                root.initScene(w, h);
            }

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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "everforest") {
                for (i = 0; i < 3; i++) {
                    ctx.beginPath();
                    ctx.moveTo(0, h);
                    for (var ex = 0; ex <= w; ex += 24) {
                        var ey = h * (0.66 + i * 0.1) + Math.sin(ex * 0.008 + root.t * 0.4 + i) * 22;
                        ctx.lineTo(ex, ey);
                    }
                    ctx.lineTo(w, h);
                    ctx.closePath();
                    ctx.globalAlpha = 0.25;
                    ctx.fillStyle = i % 2 === 0 ? root.activePalette.surface : root.activePalette.bg_dark;
                    ctx.fill();
                }
                for (i = 0; i < root.particles.length; i++) {
                    var ep = root.particles[i];
                    ep.x += ep.vx + Math.sin(root.t * 1.2 + ep.phase) * 0.35;
                    ep.y += ep.vy;
                    if (ep.y < -20) {
                        ep.y = h + 20;
                        ep.x = Math.random() * w;
                    }
                    ctx.globalAlpha = 0.25 + 0.25 * Math.sin(root.t * 1.8 + ep.phase);
                    ctx.fillStyle = ep.c;
                    ctx.beginPath();
                    ctx.arc(ep.x, ep.y, ep.r, 0, Math.PI * 2);
                    ctx.fill();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "catppuccin-latte") {
                for (i = 0; i < root.particles.length; i++) {
                    var lc = root.particles[i];
                    lc.x += lc.vx;
                    if (lc.x - lc.rw > w) lc.x = -lc.rw;
                    ctx.globalAlpha = 0.12;
                    ctx.fillStyle = lc.c;
                    ctx.beginPath();
                    ctx.roundedRect(lc.x, lc.y, lc.rw, lc.rh, lc.rh / 2, lc.rh / 2);
                    ctx.fill();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "dracula") {
                var dhy = h * 0.56;
                ctx.globalAlpha = 0.16;
                ctx.fillStyle = root.activePalette.purple;
                ctx.beginPath();
                ctx.arc(w * 0.5, dhy - 70, 90, 0, Math.PI * 2);
                ctx.fill();
                ctx.strokeStyle = root.activePalette.accent;
                ctx.lineWidth = 1.5;
                ctx.globalAlpha = 0.22;
                for (i = -10; i <= 10; i++) {
                    ctx.beginPath();
                    ctx.moveTo(w * 0.5 + i * 24, dhy);
                    ctx.lineTo(w * 0.5 + i * 110, h);
                    ctx.stroke();
                }
                for (i = 0; i < 8; i++) {
                    var dprog = ((root.t * 0.35 + i / 8) % 1.0);
                    var dgy = dhy + dprog * dprog * (h - dhy);
                    ctx.beginPath();
                    ctx.moveTo(0, dgy);
                    ctx.lineTo(w, dgy);
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "solarized-dark") {
                var scx = w * 0.5;
                var scy = h * 0.5;
                var scolors = [root.activePalette.yellow, root.activePalette.cyan, root.activePalette.blue, root.activePalette.green];
                for (i = 0; i < 4; i++) {
                    var srx = 140 + i * 75;
                    var sry = 55 + i * 30;
                    ctx.globalAlpha = 0.24;
                    ctx.strokeStyle = scolors[i];
                    ctx.lineWidth = 1.5;
                    ctx.beginPath();
                    ctx.ellipse(scx - srx, scy - sry, srx * 2, sry * 2);
                    ctx.stroke();
                    var ang = root.t * (0.7 - i * 0.12) + i * 1.5;
                    var px = scx + Math.cos(ang) * srx;
                    var py = scy + Math.sin(ang) * sry;
                    ctx.globalAlpha = 0.75;
                    ctx.fillStyle = scolors[i];
                    ctx.beginPath();
                    ctx.arc(px, py, 5, 0, Math.PI * 2);
                    ctx.fill();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "ayu-mirage") {
                var acolors = [root.activePalette.yellow, root.activePalette.blue, root.activePalette.cyan, root.activePalette.red];
                for (i = 0; i < 10; i++) {
                    ctx.beginPath();
                    var ay0 = h * (0.12 + i * 0.085);
                    for (var ax = 0; ax <= w; ax += 20) {
                        var ay = ay0 + Math.sin(ax * 0.01 + root.t * 1.6 + i * 0.7) * 14;
                        if (ax === 0) ctx.moveTo(ax, ay);
                        else ctx.lineTo(ax, ay);
                    }
                    ctx.globalAlpha = 0.22;
                    ctx.strokeStyle = acolors[i % acolors.length];
                    ctx.lineWidth = 2.5;
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "monokai-pro") {
                for (i = 0; i < root.particles.length; i++) {
                    var mp = root.particles[i];
                    mp.y += mp.vy;
                    if (mp.y > h + 20) {
                        mp.y = -20;
                        mp.x = Math.random() * w;
                    }
                    ctx.globalAlpha = 0.28;
                    ctx.fillStyle = mp.c;
                    ctx.fillRect(mp.x, mp.y, mp.sz, mp.sz);
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "oxocarbon") {
                var oxcolors = [root.activePalette.blue, root.activePalette.red, root.activePalette.cyan];
                for (i = 0; i < 3; i++) {
                    ctx.beginPath();
                    for (var ox = 0; ox <= w; ox += 12) {
                        var oy = h * 0.5 + Math.sin(ox * 0.012 + root.t * (2.0 + i * 0.6) + i) * (40 + i * 25)
                               + Math.cos(ox * 0.025 - root.t * 1.5) * 18;
                        if (ox === 0) ctx.moveTo(ox, oy);
                        else ctx.lineTo(ox, oy);
                    }
                    ctx.globalAlpha = 0.35;
                    ctx.strokeStyle = oxcolors[i];
                    ctx.lineWidth = 2;
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "cyberpunk") {
                for (i = 0; i < root.particles.length; i++) {
                    var cp = root.particles[i];
                    cp.x += cp.vx;
                    if (cp.x > w + 50) cp.x = -cp.bw;
                    if (cp.x + cp.bw < -50) cp.x = w + 20;
                    ctx.globalAlpha = 0.32;
                    ctx.fillStyle = cp.c;
                    ctx.fillRect(cp.x, cp.y, cp.bw, cp.bh);
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "moonfly") {
                var mrad = 58 + Math.sin(root.t * 1.4) * 5;
                ctx.globalAlpha = 0.14 + 0.05 * Math.sin(root.t * 1.4);
                ctx.fillStyle = root.activePalette.blue;
                ctx.beginPath();
                ctx.arc(w * 0.82, h * 0.22, mrad, 0, Math.PI * 2);
                ctx.fill();
                for (i = 0; i < root.particles.length; i++) {
                    var mf = root.particles[i];
                    ctx.globalAlpha = 0.25 + 0.55 * Math.abs(Math.sin(root.t * 1.4 + mf.phase));
                    ctx.fillStyle = i % 4 === 0 ? root.activePalette.cyan : root.activePalette.fg;
                    ctx.beginPath();
                    ctx.arc(mf.x, mf.y, mf.r, 0, Math.PI * 2);
                    ctx.fill();
                }
                var stProg = (root.t * 0.45) % 1.0;
                if (stProg < 0.35) {
                    var sp = stProg / 0.35;
                    var sx0 = w * (0.15 + sp * 0.55);
                    var sy0 = h * (0.08 + sp * 0.28);
                    ctx.globalAlpha = (1.0 - sp) * 0.75;
                    ctx.strokeStyle = root.activePalette.cyan;
                    ctx.lineWidth = 2;
                    ctx.beginPath();
                    ctx.moveTo(sx0, sy0);
                    ctx.lineTo(sx0 - 70, sy0 - 35);
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "synthwave-84") {
                var swy = h * 0.56;
                // Twinkling stars in upper sky
                for (i = 0; i < 48; i++) {
                    var sx = ((i * 197) % w);
                    var sy = ((i * 89) % (swy - 40));
                    ctx.globalAlpha = 0.25 + 0.55 * Math.abs(Math.sin(root.t * 1.8 + i));
                    ctx.fillStyle = i % 3 === 0 ? root.activePalette.cyan : root.activePalette.fg;
                    ctx.fillRect(sx, sy, 2, 2);
                }
                // Pulsing sun halo
                var srad = 128 + Math.sin(root.t * 1.5) * 6;
                ctx.globalAlpha = 0.16;
                ctx.fillStyle = root.activePalette.accent;
                ctx.beginPath();
                ctx.arc(w * 0.5, swy - 95, srad, 0, Math.PI * 2);
                ctx.fill();
                // Striped gradient synthwave sun
                var sunColors = [root.activePalette.yellow, "#ff8c00", root.activePalette.accent, root.activePalette.purple];
                for (i = 0; i < 8; i++) {
                    var stripeY = swy - 185 + i * 21;
                    var dy = (stripeY - (swy - 95));
                    var halfW = Math.sqrt(Math.max(0, 105 * 105 - dy * dy));
                    var swOff = Math.sin(root.t * 1.6 + i * 0.6) * 4;
                    ctx.globalAlpha = 0.85 - i * 0.05;
                    ctx.fillStyle = sunColors[Math.min(sunColors.length - 1, Math.floor(i / 2))];
                    ctx.fillRect(w * 0.5 - halfW + swOff, stripeY, halfW * 2, 15 - i * 0.8);
                }
                // Horizon equalizer bars
                var eqBars = 36;
                var eqW = w / eqBars;
                for (i = 0; i < eqBars; i++) {
                    var eqH = 12 + Math.abs(Math.sin(root.t * 3.2 + i * 0.5)) * 44;
                    ctx.globalAlpha = 0.38;
                    ctx.fillStyle = i % 2 === 0 ? root.activePalette.cyan : root.activePalette.accent;
                    ctx.fillRect(i * eqW + 3, swy - eqH, eqW - 6, eqH);
                }
                // Neon-rimmed mountain horizon
                ctx.globalAlpha = 0.9;
                ctx.fillStyle = root.activePalette.bg_dark;
                ctx.beginPath();
                ctx.moveTo(0, swy);
                ctx.lineTo(w * 0.14, swy - 68);
                ctx.lineTo(w * 0.28, swy - 18);
                ctx.lineTo(w * 0.42, swy - 82);
                ctx.lineTo(w * 0.56, swy - 24);
                ctx.lineTo(w * 0.72, swy - 74);
                ctx.lineTo(w * 0.86, swy - 28);
                ctx.lineTo(w, swy);
                ctx.closePath();
                ctx.fill();
                ctx.strokeStyle = root.activePalette.cyan;
                ctx.lineWidth = 2;
                ctx.stroke();
                // Fast-scrolling 3D perspective laser grid
                ctx.strokeStyle = root.activePalette.cyan;
                ctx.lineWidth = 1.5;
                ctx.globalAlpha = 0.35;
                for (i = -12; i <= 12; i++) {
                    ctx.beginPath();
                    ctx.moveTo(w * 0.5 + i * 28, swy);
                    ctx.lineTo(w * 0.5 + i * 140, h);
                    ctx.stroke();
                }
                ctx.strokeStyle = root.activePalette.accent;
                for (i = 0; i < 10; i++) {
                    var sprog = ((root.t * 0.6 + i / 10) % 1.0);
                    var sgy = swy + sprog * sprog * (h - swy);
                    ctx.globalAlpha = 0.18 + sprog * 0.32;
                    ctx.beginPath();
                    ctx.moveTo(0, sgy);
                    ctx.lineTo(w, sgy);
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "material-ocean") {
                for (i = 0; i < root.particles.length; i++) {
                    var mo = root.particles[i];
                    mo.y -= mo.vy;
                    mo.x += Math.sin(root.t * 1.5 + mo.phase) * 0.3;
                    if (mo.y < -20) {
                        mo.y = h + 20;
                        mo.x = Math.random() * w;
                    }
                    ctx.globalAlpha = 0.22;
                    ctx.strokeStyle = mo.c;
                    ctx.lineWidth = 1.5;
                    ctx.beginPath();
                    ctx.arc(mo.x, mo.y, mo.r, 0, Math.PI * 2);
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.activeId === "gruvbox-light") {
                var gcx = w * 0.5;
                var gcy = h * 0.5;
                var gcolors = [root.activePalette.yellow, root.activePalette.red, root.activePalette.green, root.activePalette.blue];
                for (i = 0; i < 8; i++) {
                    var ga = root.t * (i % 2 === 0 ? 0.3 : -0.25) + i * 0.6;
                    ctx.globalAlpha = 0.22;
                    ctx.strokeStyle = gcolors[i % gcolors.length];
                    ctx.lineWidth = 3;
                    ctx.beginPath();
                    ctx.arc(gcx, gcy, 90 + i * 38, ga, ga + Math.PI * 1.1);
                    ctx.stroke();
                }
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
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
                // Highway center laser rails
                ctx.globalAlpha = 0.65;
                ctx.strokeStyle = root.activePalette.yellow;
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 18, swy);
                ctx.lineTo(w * 0.5 - 180, h);
                ctx.moveTo(w * 0.5 + 18, swy);
                ctx.lineTo(w * 0.5 + 180, h);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            }
        }
    }

    Text {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.topMargin: 36
        anchors.leftMargin: 42
        width: parent.width - 84
        wrapMode: Text.NoWrap
        text: root.renderAscii(root.activeUser)
        color: root.activePalette.accent
        font.family: "monospace"
        font.pixelSize: 12
        font.letterSpacing: 3.0
        lineHeight: 0.92
        font.bold: true
        transform: Scale { xScale: 1.2; yScale: 1.0 }
        horizontalAlignment: Text.AlignLeft

        SequentialAnimation on opacity {
            loops: Animation.Infinite
            NumberAnimation { from: 0.72; to: 1.0; duration: 2400; easing.type: Easing.InOutSine }
            NumberAnimation { from: 1.0; to: 0.72; duration: 2400; easing.type: Easing.InOutSine }
        }

        SequentialAnimation on anchors.topMargin {
            loops: Animation.Infinite
            NumberAnimation { from: 34; to: 40; duration: 3000; easing.type: Easing.InOutSine }
            NumberAnimation { from: 40; to: 34; duration: 3000; easing.type: Easing.InOutSine }
        }
    }

    Column {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 42
        anchors.bottomMargin: 36
        spacing: 8

        Text {
            id: clockText
            anchors.right: parent.right
            text: Qt.formatTime(new Date(), "HH:mm:ss")
            color: root.activePalette.fg
            font.family: "monospace"
            font.pixelSize: 48
            font.bold: true
        }

        Text {
            id: dateText
            anchors.right: parent.right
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
