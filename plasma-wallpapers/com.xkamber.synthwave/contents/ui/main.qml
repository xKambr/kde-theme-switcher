import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root

    property real t: 0.0

    Timer {
        interval: 33
        running: true
        repeat: true
        onTriggered: {
            root.t += 0.033;
            wpCanvas.requestPaint();
        }
    }

    Canvas {
        id: wpCanvas
        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d");
            var w = width;
            var h = height;
            if (w <= 0 || h <= 0) return;

            var hy = h * 0.57;
            var grad = ctx.createLinearGradient(0, 0, 0, hy);
            grad.addColorStop(0.0, "#070116");
            grad.addColorStop(1.0, "#300c4c");
            ctx.fillStyle = grad;
            ctx.fillRect(0, 0, w, hy);

            ctx.fillStyle = "#100820";
            ctx.fillRect(0, hy, w, h - hy);

            var i;
            // Twinkling stars
            for (i = 0; i < 64; i++) {
                var sx = ((i * 211) % w);
                var sy = ((i * 97) % (hy - 30));
                ctx.globalAlpha = 0.25 + 0.55 * Math.abs(Math.sin(root.t * 1.4 + i));
                ctx.fillStyle = i % 3 === 0 ? "#00f0ff" : (i % 5 === 0 ? "#ff2a85" : "#ffffff");
                ctx.fillRect(sx, sy, 2, 2);
            }

            // Pulsing sun halo
            var sunR = Math.min(w, h) * 0.17;
            var sunY = hy - sunR * 0.65;
            ctx.globalAlpha = 0.18 + 0.05 * Math.sin(root.t * 1.5);
            ctx.fillStyle = "#ff2a85";
            ctx.beginPath();
            ctx.arc(w * 0.5, sunY, sunR * 1.35, 0, Math.PI * 2);
            ctx.fill();

            // Striped Outrun sun
            var sunColors = ["#ffdd00", "#ff8c00", "#ff2a85", "#b967ff"];
            for (i = 0; i < 9; i++) {
                var stripeY = sunY - sunR + i * (sunR * 2 / 9);
                var dy = stripeY - sunY;
                var halfW = Math.sqrt(Math.max(0, sunR * sunR - dy * dy));
                var swOff = Math.sin(root.t * 1.4 + i * 0.6) * 4;
                ctx.globalAlpha = 0.9 - i * 0.04;
                ctx.fillStyle = sunColors[Math.min(3, Math.floor(i / 2))];
                ctx.fillRect(w * 0.5 - halfW + swOff, stripeY, halfW * 2, (sunR * 1.35 / 9));
            }

            // Horizon equalizer bars
            var bars = 40;
            var bw = w / bars;
            for (i = 0; i < bars; i++) {
                var bh = 14 + Math.abs(Math.sin(root.t * 2.8 + i * 0.45)) * 46;
                ctx.globalAlpha = 0.35;
                ctx.fillStyle = i % 2 === 0 ? "#00f0ff" : "#ff2a85";
                ctx.fillRect(i * bw + 2, hy - bh, bw - 4, bh);
            }

            // Neon-rimmed mountains
            ctx.globalAlpha = 0.95;
            ctx.fillStyle = "#0e0522";
            ctx.beginPath();
            ctx.moveTo(0, hy);
            ctx.lineTo(w * 0.14, hy - 85);
            ctx.lineTo(w * 0.28, hy - 22);
            ctx.lineTo(w * 0.42, hy - 100);
            ctx.lineTo(w * 0.56, hy - 30);
            ctx.lineTo(w * 0.72, hy - 92);
            ctx.lineTo(w * 0.86, hy - 32);
            ctx.lineTo(w, hy);
            ctx.closePath();
            ctx.fill();
            ctx.strokeStyle = "#00f0ff";
            ctx.lineWidth = 2;
            ctx.stroke();

            // Fast-scrolling 3D perspective laser grid
            ctx.strokeStyle = "#00f0ff";
            ctx.lineWidth = 1.5;
            ctx.globalAlpha = 0.42;
            for (i = -14; i <= 14; i++) {
                ctx.beginPath();
                ctx.moveTo(w * 0.5 + i * 28, hy);
                ctx.lineTo(w * 0.5 + i * 160, h);
                ctx.stroke();
            }
            ctx.strokeStyle = "#ff2a85";
            for (i = 0; i < 10; i++) {
                var prog = ((root.t * 0.5 + i / 10) % 1.0);
                var gy = hy + prog * prog * (h - hy);
                ctx.globalAlpha = 0.2 + prog * 0.45;
                ctx.beginPath();
                ctx.moveTo(0, gy);
                ctx.lineTo(w, gy);
                ctx.stroke();
            }
            ctx.globalAlpha = 1.0;
        }
    }
}
