import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root

    property string themeId: wallpaper.configuration.ThemeId || "tokyo-night"
    property string wallpaperPath: wallpaper.configuration.WallpaperPath || ""
    property string accentColor: wallpaper.configuration.AccentColor || "#7aa2f7"
    property string bgColor: wallpaper.configuration.BgColor || "#1a1b26"
    property string cyanColor: wallpaper.configuration.CyanColor || "#7dcfff"
    property string purpleColor: wallpaper.configuration.PurpleColor || "#bb9af7"
    property string yellowColor: wallpaper.configuration.YellowColor || "#e0af68"

    property real t: 0.0
    property var particles: []

    function hasImageFile(wp) {
        if (!wp) return false;
        var lower = wp.toLowerCase();
        return lower.endsWith(".png") || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".webp");
    }

    function initParticles(w, h) {
        if (w <= 0 || h <= 0) return;
        var p = [];
        var i;
        if (themeId === "tokyo-night" || themeId === "cyberpunk") {
            for (i = 0; i < 65; i++) {
                p.push({ x: Math.random() * w, y: Math.random() * h, len: 18 + Math.random() * 36, spd: 5 + Math.random() * 7 });
            }
        } else if (themeId === "material-ocean") {
            for (i = 0; i < 40; i++) {
                p.push({ x: Math.random() * w, y: Math.random() * h, r: 2 + Math.random() * 6, spd: 0.5 + Math.random() * 1.1, ph: Math.random() * 6.28 });
            }
        } else {
            for (i = 0; i < 36; i++) {
                p.push({ x: Math.random() * w, y: Math.random() * h, r: 1.5 + Math.random() * 3.5, vx: (Math.random() - 0.5) * 0.35, vy: -0.15 - Math.random() * 0.35, ph: Math.random() * 6.28 });
            }
        }
        particles = p;
    }

    Timer {
        interval: 33
        running: true
        repeat: true
        onTriggered: {
            root.t += 0.033;
            wpCanvas.requestPaint();
        }
    }

    Rectangle {
        anchors.fill: parent
        color: root.bgColor
    }

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: root.themeId !== "synthwave-84" && root.hasImageFile(root.wallpaperPath)
        source: (root.themeId !== "synthwave-84" && root.hasImageFile(root.wallpaperPath))
            ? ("file://" + root.wallpaperPath)
            : ""
    }

    Canvas {
        id: wpCanvas
        anchors.fill: parent
        Component.onCompleted: root.initParticles(width, height)
        onWidthChanged: root.initParticles(width, height)
        onHeightChanged: root.initParticles(width, height)

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;
            if (w <= 0 || h <= 0) return;

            ctx.clearRect(0, 0, w, h);
            if (root.particles.length === 0) root.initParticles(w, h);

            var i, j;
            if (root.themeId === "synthwave-84") {
                var hy = h * 0.57;
                var grad = ctx.createLinearGradient(0, 0, 0, hy);
                grad.addColorStop(0.0, "#070116");
                grad.addColorStop(1.0, "#300c4c");
                ctx.fillStyle = grad;
                ctx.fillRect(0, 0, w, hy);
                ctx.fillStyle = "#100820";
                ctx.fillRect(0, hy, w, h - hy);
                for (i = 0; i < 64; i++) {
                    var sx = ((i * 211) % w), sy = ((i * 97) % (hy - 30));
                    ctx.globalAlpha = 0.25 + 0.55 * Math.abs(Math.sin(root.t * 1.4 + i));
                    ctx.fillStyle = i % 3 === 0 ? "#00f0ff" : (i % 5 === 0 ? "#ff2a85" : "#ffffff");
                    ctx.fillRect(sx, sy, 2, 2);
                }
                var sunR = Math.min(w, h) * 0.17, sunY = hy - sunR * 0.65;
                ctx.globalAlpha = 0.18 + 0.05 * Math.sin(root.t * 1.5);
                ctx.fillStyle = "#ff2a85";
                ctx.beginPath();
                ctx.arc(w * 0.5, sunY, sunR * 1.35, 0, Math.PI * 2);
                ctx.fill();
                var sunColors = ["#ffdd00", "#ff8c00", "#ff2a85", "#b967ff"];
                for (i = 0; i < 9; i++) {
                    var stripeY = sunY - sunR + i * (sunR * 2 / 9);
                    var halfW = Math.sqrt(Math.max(0, sunR * sunR - (stripeY - sunY) * (stripeY - sunY)));
                    ctx.globalAlpha = 0.9 - i * 0.04;
                    ctx.fillStyle = sunColors[Math.min(3, Math.floor(i / 2))];
                    ctx.fillRect(w * 0.5 - halfW + Math.sin(root.t * 1.4 + i * 0.6) * 4, stripeY, halfW * 2, sunR * 1.35 / 9);
                }
                var bars = 40, bw = w / bars;
                for (i = 0; i < bars; i++) {
                    var bh = 14 + Math.abs(Math.sin(root.t * 2.8 + i * 0.45)) * 46;
                    ctx.globalAlpha = 0.35;
                    ctx.fillStyle = i % 2 === 0 ? "#00f0ff" : "#ff2a85";
                    ctx.fillRect(i * bw + 2, hy - bh, bw - 4, bh);
                }
                // Cyberpunk 198X megacity skyline
                for (i = 0; i < 28; i++) {
                    var bx = i * (w / 28);
                    var bw = (w / 28) - 3;
                    var bh = (35 + ((i * 97) % 110)) * (i >= 11 && i <= 16 ? 0.5 : 1.0);
                    ctx.globalAlpha = 0.95;
                    ctx.fillStyle = "#0b041c";
                    ctx.fillRect(bx, hy - bh, bw, bh);
                    ctx.strokeStyle = i % 2 === 0 ? "#00f0ff" : "#ff2a85";
                    ctx.lineWidth = 1.5;
                    ctx.strokeRect(bx, hy - bh, bw, 1);
                }
                // Perspective grid + Turbo Chase 4-lane highway
                ctx.strokeStyle = "#00f0ff"; ctx.lineWidth = 1; ctx.globalAlpha = 0.25;
                for (i = -14; i <= 14; i++) {
                    ctx.beginPath(); ctx.moveTo(w * 0.5 + i * 28, hy); ctx.lineTo(w * 0.5 + i * 165, h); ctx.stroke();
                }
                ctx.strokeStyle = "#ff2a85";
                for (i = 0; i < 8; i++) {
                    var prog = ((root.t * 0.65 + i / 8) % 1.0);
                    var gy = hy + prog * prog * (h - hy);
                    ctx.globalAlpha = 0.15 + prog * 0.35;
                    ctx.beginPath(); ctx.moveTo(0, gy); ctx.lineTo(w, gy); ctx.stroke();
                }
                // Highway asphalt + glowing cyan guardrails + rushing gold dashed center line
                ctx.globalAlpha = 0.92;
                ctx.fillStyle = "#100822";
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 32, hy); ctx.lineTo(w * 0.5 + 32, hy);
                ctx.lineTo(w * 0.5 + w * 0.28, h); ctx.lineTo(w * 0.5 - w * 0.28, h);
                ctx.closePath(); ctx.fill();
                ctx.globalAlpha = 0.85; ctx.strokeStyle = "#00f0ff"; ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.moveTo(w * 0.5 - 32, hy); ctx.lineTo(w * 0.5 - w * 0.28, h);
                ctx.moveTo(w * 0.5 + 32, hy); ctx.lineTo(w * 0.5 + w * 0.28, h);
                ctx.stroke();
                ctx.strokeStyle = "#ffdd00"; ctx.lineWidth = 3;
                for (i = 0; i < 7; i++) {
                    var dp0 = ((root.t * 0.85 + i / 7) % 1.0);
                    var dp1 = Math.min(1.0, dp0 + 0.06);
                    ctx.globalAlpha = 0.3 + dp0 * 0.6;
                    ctx.beginPath();
                    ctx.moveTo(w * 0.5, hy + dp0 * dp0 * (h - hy));
                    ctx.lineTo(w * 0.5, hy + dp1 * dp1 * (h - hy));
                    ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "synthwave-ocean") {
                // Twinkling stars in upper sky
                for (i = 0; i < 42; i++) {
                    var sx = ((i * 211) % w), sy = ((i * 83) % (h * 0.48));
                    ctx.globalAlpha = 0.2 + 0.5 * Math.abs(Math.sin(root.t * 1.4 + i));
                    ctx.fillStyle = i % 3 === 0 ? "#00f0ff" : "#ffffff";
                    ctx.fillRect(sx, sy, 2, 2);
                }
                // Softly pulsing sunset sun halo
                var srad = 150 + Math.sin(root.t * 1.2) * 10;
                ctx.globalAlpha = 0.14 + 0.04 * Math.sin(root.t * 1.2);
                ctx.fillStyle = "#ff5e7e";
                ctx.beginPath(); ctx.arc(w * 0.5, h * 0.42, srad, 0, Math.PI * 2); ctx.fill();
                // Shimmering sunset reflections rippling across calm ocean
                for (i = 0; i < 24; i++) {
                    var oy = h * 0.55 + i * 19;
                    var ow = Math.max(24, 240 - i * 8 + Math.sin(root.t * 2.0 + i * 0.8) * 32);
                    var ox = Math.sin(root.t * 1.3 + i * 0.6) * 10;
                    ctx.globalAlpha = Math.max(0.06, 0.28 - i * 0.008);
                    ctx.strokeStyle = i % 3 === 0 ? "#ffdd00" : (i % 2 === 0 ? "#ff5e7e" : "#00f0ff");
                    ctx.lineWidth = 2.5;
                    ctx.beginPath(); ctx.moveTo(w * 0.5 - ow + ox, oy); ctx.lineTo(w * 0.5 + ow + ox, oy); ctx.stroke();
                }
                // Expanding elliptical water ripples
                for (i = 0; i < 5; i++) {
                    var rp = ((root.t * 0.22 + i / 5) % 1.0);
                    var rrx = 40 + rp * 320;
                    var rry = 8 + rp * 54;
                    var rcx = w * 0.5 + Math.sin(i * 2.1) * 160;
                    var rcy = h * 0.66 + (i % 3) * 65;
                    ctx.globalAlpha = (1.0 - rp) * 0.22;
                    ctx.strokeStyle = i % 2 === 0 ? "#00f0ff" : "#ff5e7e";
                    ctx.lineWidth = 1.8;
                    ctx.beginPath();
                    ctx.ellipse(rcx - rrx, rcy - rry, rrx * 2, rry * 2);
                    ctx.stroke();
                }
                // Gentle horizontal sine wave crests
                for (i = 0; i < 4; i++) {
                    ctx.beginPath();
                    var wy0 = h * (0.60 + i * 0.09);
                    for (var wx = 0; wx <= w; wx += 28) {
                        var wy = wy0 + Math.sin(wx * 0.012 + root.t * (1.2 + i * 0.25) + i) * 5;
                        if (wx === 0) ctx.moveTo(wx, wy); else ctx.lineTo(wx, wy);
                    }
                    ctx.globalAlpha = 0.14;
                    ctx.strokeStyle = i % 2 === 0 ? "#ff5e7e" : "#00f0ff";
                    ctx.lineWidth = 1.5;
                    ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "tokyo-night" || root.themeId === "cyberpunk") {
                ctx.lineWidth = 1.5;
                for (i = 0; i < root.particles.length; i++) {
                    var rn = root.particles[i];
                    rn.y += rn.spd;
                    if (rn.y - rn.len > h) { rn.y = -10; rn.x = Math.random() * w; }
                    ctx.globalAlpha = 0.22;
                    ctx.strokeStyle = i % 2 === 0 ? root.cyanColor : root.accentColor;
                    ctx.beginPath(); ctx.moveTo(rn.x, rn.y); ctx.lineTo(rn.x, rn.y - rn.len); ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "nord" || root.themeId === "cachyos") {
                var acols = [root.accentColor, root.cyanColor, root.purpleColor];
                for (i = 0; i < 3; i++) {
                    ctx.beginPath(); ctx.moveTo(0, h * 0.35);
                    for (var ax = 0; ax <= w; ax += 32) {
                        ctx.lineTo(ax, h * (0.22 + i * 0.08) + Math.sin(ax * 0.004 + root.t * (0.4 + i * 0.1) + i) * 40);
                    }
                    ctx.lineTo(w, 0); ctx.lineTo(0, 0); ctx.closePath();
                    ctx.globalAlpha = 0.08; ctx.fillStyle = acols[i]; ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "solarized-dark") {
                var er = 135 + Math.sin(root.t * 1.2) * 12;
                ctx.globalAlpha = 0.14; ctx.strokeStyle = root.yellowColor; ctx.lineWidth = 4;
                ctx.beginPath(); ctx.arc(w * 0.5, h * 0.42, er, 0, Math.PI * 2); ctx.stroke();
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "material-ocean") {
                for (i = 0; i < root.particles.length; i++) {
                    var ob = root.particles[i];
                    ob.y -= ob.spd;
                    if (ob.y < -15) { ob.y = h + 15; ob.x = Math.random() * w; }
                    ctx.globalAlpha = 0.22; ctx.strokeStyle = root.cyanColor; ctx.lineWidth = 1.5;
                    ctx.beginPath(); ctx.arc(ob.x + Math.sin(root.t + ob.ph) * 4, ob.y, ob.r, 0, Math.PI * 2); ctx.stroke();
                }
                ctx.globalAlpha = 1.0;
            } else if (root.themeId === "monokai-pro" || root.themeId === "one-dark" || root.themeId === "oxocarbon") {
                for (i = 0; i < root.particles.length; i++) {
                    var gm = root.particles[i];
                    gm.x += gm.vx; gm.y += gm.vy;
                    if (gm.y < -10) gm.y = h + 10;
                    if (gm.x < -10) gm.x = w + 10;
                    if (gm.x > w + 10) gm.x = -10;
                    ctx.globalAlpha = 0.16 + 0.1 * Math.sin(root.t * 1.5 + gm.ph);
                    ctx.fillStyle = i % 2 === 0 ? root.accentColor : root.cyanColor;
                    ctx.beginPath(); ctx.arc(gm.x, gm.y, gm.r, 0, Math.PI * 2); ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            } else {
                // Scenery themes: soft feathered radial-gradient mist/clouds + subtle fireflies/motes
                for (i = 0; i < 5; i++) {
                    var cx = ((root.t * (6 + i * 1.5) + i * 380) % (w + 520)) - 260;
                    var cy = h * (0.15 + (i % 3) * 0.08);
                    var cr = 130 + (i % 2) * 50;
                    var cg = ctx.createRadialGradient(cx, cy, 8, cx, cy, cr);
                    cg.addColorStop(0.0, "rgba(255, 255, 255, 0.055)");
                    cg.addColorStop(0.5, "rgba(255, 255, 255, 0.022)");
                    cg.addColorStop(1.0, "rgba(255, 255, 255, 0.0)");
                    ctx.fillStyle = cg;
                    ctx.beginPath();
                    ctx.arc(cx, cy, cr, 0, Math.PI * 2);
                    ctx.fill();
                }
                for (i = 0; i < root.particles.length; i++) {
                    var ff = root.particles[i];
                    ff.x += ff.vx + Math.sin(root.t + ff.ph) * 0.2;
                    ff.y += ff.vy;
                    if (ff.y < -10) { ff.y = h + 10; ff.x = Math.random() * w; }
                    ctx.globalAlpha = 0.14 + 0.14 * Math.sin(root.t * 1.6 + ff.ph);
                    ctx.fillStyle = i % 2 === 0 ? root.accentColor : root.yellowColor;
                    ctx.beginPath(); ctx.arc(ff.x, ff.y, ff.r, 0, Math.PI * 2); ctx.fill();
                }
                ctx.globalAlpha = 1.0;
            }
        }
    }
}
