package com.openiv.gtavloader;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;

/* loaded from: classes2.dex */
final class NSTechGreen {
    private float cur;
    private int gear;
    private boolean mph;
    private Path path;
    private Paint pt;
    private RectF rc;
    private float rpm;
    private int rpmPercent;
    private boolean valid;

    public NSTechGreen() {
        Paint paint = new Paint(3);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTypeface(Typeface.create("sans-serif-condensed", 1));
        this.pt = paint;
        this.rc = new RectF();
        this.path = new Path();
    }

    private void bar(Canvas canvas) {
        int i = this.rpmPercent;
        text(canvas, "RPM", 105.0f, 10.0f, 6.5f, -3407897);
        if (i >= 10) {
            rect(canvas, 96.0f, 53.0f, 114.0f, 56.0f, -12320935);
        } else {
            rect(canvas, 96.0f, 53.0f, 114.0f, 56.0f, -1723838100);
        }
        if (i >= 20) {
            rect(canvas, 96.25f, 49.0f, 114.25f, 52.0f, -12320935);
        } else {
            rect(canvas, 96.25f, 49.0f, 114.25f, 52.0f, -1723838100);
        }
        if (i >= 30) {
            rect(canvas, 96.5f, 45.0f, 114.5f, 48.0f, -12320935);
        } else {
            rect(canvas, 96.5f, 45.0f, 114.5f, 48.0f, -1723838100);
        }
        if (i >= 40) {
            rect(canvas, 96.75f, 41.0f, 114.75f, 44.0f, -12320935);
        } else {
            rect(canvas, 96.75f, 41.0f, 114.75f, 44.0f, -1723838100);
        }
        if (i >= 50) {
            rect(canvas, 97.0f, 37.0f, 115.0f, 40.0f, -12320935);
        } else {
            rect(canvas, 97.0f, 37.0f, 115.0f, 40.0f, -1723838100);
        }
        if (i >= 60) {
            rect(canvas, 97.25f, 33.0f, 115.25f, 36.0f, -12320935);
        } else {
            rect(canvas, 97.25f, 33.0f, 115.25f, 36.0f, -1723838100);
        }
        if (i >= 70) {
            rect(canvas, 97.5f, 29.0f, 115.5f, 32.0f, -12320935);
        } else {
            rect(canvas, 97.5f, 29.0f, 115.5f, 32.0f, -1723838100);
        }
        if (i >= 80) {
            rect(canvas, 97.75f, 25.0f, 115.75f, 28.0f, -14423578);
        } else {
            rect(canvas, 97.75f, 25.0f, 115.75f, 28.0f, -1723838100);
        }
        if (i >= 90) {
            rect(canvas, 98.0f, 21.0f, 116.0f, 24.0f, -14423578);
        } else {
            rect(canvas, 98.0f, 21.0f, 116.0f, 24.0f, -1723838100);
        }
        if (i >= 100) {
            rect(canvas, 98.25f, 17.0f, 116.25f, 20.0f, -14423578);
        } else {
            rect(canvas, 98.25f, 17.0f, 116.25f, 20.0f, -1723838100);
        }
        text(canvas, i >= 0 ? "--" : String.valueOf(i).concat("%"), 106.0f, 61.0f, 7.0f, -3407897);
    }

    private void digits(Canvas canvas) {
        line(canvas, 27.665476f, 59.334522f, 30.493904f, 56.506096f, -12320935);
        line(canvas, 24.302439f, 55.39691f, 25.920473f, 54.221344f, -12320935);
        line(canvas, 21.596785f, 50.981686f, 23.378798f, 50.073704f, -12320935);
        line(canvas, 19.615135f, 46.19756f, 23.419361f, 44.961494f, -12320935);
        line(canvas, 18.406284f, 41.16234f, 20.381662f, 40.84947f, -12320935);
        line(canvas, 18.0f, 36.0f, 20.0f, 36.0f, -12320935);
        line(canvas, 18.406284f, 30.837662f, 22.357038f, 31.4634f, -12320935);
        line(canvas, 19.615135f, 25.802439f, 21.517248f, 26.420473f, -12320935);
        line(canvas, 21.596785f, 21.018314f, 23.378798f, 21.926294f, -12320935);
        line(canvas, 24.302439f, 16.603086f, 27.538507f, 18.954227f, -12320935);
        line(canvas, 27.665476f, 12.665476f, 29.079689f, 14.07969f, -12320935);
        line(canvas, 31.603086f, 9.302439f, 32.778656f, 10.920473f, -12320935);
        line(canvas, 36.018314f, 6.5967846f, 37.834274f, 10.16081f, -12320935);
        line(canvas, 40.80244f, 4.615135f, 41.420475f, 6.517248f, -12320935);
        line(canvas, 45.83766f, 3.4062848f, 46.15053f, 5.3816614f, -12320935);
        line(canvas, 51.0f, 3.0f, 51.0f, 7.0f, -12320935);
        line(canvas, 56.16234f, 3.4062848f, 55.84947f, 5.3816614f, -12320935);
        line(canvas, 61.19756f, 4.615135f, 60.579525f, 6.517248f, -12320935);
        line(canvas, 65.98169f, 6.5967846f, 64.165726f, 10.16081f, -12320935);
        line(canvas, 70.39691f, 9.302439f, 69.221344f, 10.920473f, -12320935);
        line(canvas, 74.334526f, 12.665476f, 72.92031f, 14.07969f, -12320935);
        line(canvas, 77.69756f, 16.603086f, 74.461494f, 18.954227f, -12320935);
        line(canvas, 80.40321f, 21.018314f, 78.6212f, 21.926294f, -12320935);
        line(canvas, 82.384865f, 25.802439f, 80.48275f, 26.420473f, -12320935);
        line(canvas, 83.59371f, 30.837662f, 79.64296f, 31.4634f, -14423578);
        line(canvas, 84.0f, 36.0f, 82.0f, 36.0f, -14423578);
        line(canvas, 83.59371f, 41.16234f, 81.61834f, 40.84947f, -14423578);
        line(canvas, 82.384865f, 46.19756f, 78.58064f, 44.961494f, -14423578);
        line(canvas, 80.40321f, 50.981686f, 78.6212f, 50.073704f, -14423578);
        line(canvas, 77.69756f, 55.39691f, 76.07953f, 54.221344f, -14423578);
        line(canvas, 74.334526f, 59.334522f, 71.506096f, 56.506096f, -14423578);
        text(canvas, "0", 34.029438f, 54.970562f, 5.0f, -3407897);
        text(canvas, "30", 28.174644f, 45.41641f, 5.0f, -3407897);
        text(canvas, "60", 27.29548f, 34.24557f, 5.0f, -3407897);
        text(canvas, "90", 31.583591f, 23.893154f, 5.0f, -3407897);
        text(canvas, "120", 40.10423f, 16.615843f, 5.0f, -3407897);
        text(canvas, "150", 51.0f, 14.0f, 5.0f, -3407897);
        text(canvas, "180", 61.89577f, 16.615843f, 5.0f, -3407897);
        text(canvas, "210", 70.416405f, 23.893154f, 5.0f, -3407897);
        text(canvas, "240", 74.70452f, 34.24557f, 5.0f, -3407897);
        text(canvas, "270", 73.825356f, 45.41641f, 5.0f, -3407897);
        text(canvas, "300", 67.970566f, 54.970562f, 5.0f, -3407897);
        line(canvas, 26.251263f, 60.748737f, 21.318317f, 54.547173f, -14112651);
        line(canvas, 19.814772f, 51.889668f, 17.03965f, 44.467266f, -14112651);
        line(canvas, 16.430908f, 41.475204f, 16.085258f, 33.558525f, -14112651);
        line(canvas, 16.430908f, 30.524794f, 18.548565f, 22.88877f, -14112651);
        line(canvas, 19.814772f, 20.110332f, 24.188444f, 13.502434f, -14112651);
        line(canvas, 26.251263f, 11.251263f, 32.452827f, 6.3183165f, -14112651);
        line(canvas, 35.110332f, 4.8147717f, 42.532734f, 2.0396495f, -14112651);
        line(canvas, 45.524796f, 1.4309081f, 53.441475f, 1.0852582f, -14112651);
        line(canvas, 56.475204f, 1.4309081f, 64.11123f, 3.5485651f, -14112651);
        line(canvas, 66.88966f, 4.8147717f, 73.49757f, 9.188444f, -14112651);
        line(canvas, 75.74874f, 11.251263f, 80.68169f, 17.452826f, -14112651);
        line(canvas, 82.18523f, 20.110332f, 84.96035f, 27.532734f, -14423578);
        line(canvas, 85.56909f, 30.524794f, 85.91474f, 38.441475f, -14423578);
        line(canvas, 85.56909f, 41.475204f, 83.45143f, 49.11123f, -14423578);
        line(canvas, 82.18523f, 51.889668f, 77.811554f, 58.497566f, -14423578);
        float min = (Math.min(this.cur, 300.0f) * 0.9f) + 135.0f;
        canvas.save();
        canvas.rotate(min, 51.0f, 36.0f);
        line(canvas, 51.0f, 36.0f, 78.0f, 36.0f, -14423578);
        canvas.restore();
        rect(canvas, 49.0f, 34.0f, 53.0f, 38.0f, -12320935);
        text(canvas, String.valueOf((int) this.cur), 51.0f, 52.0f, 16.0f, -721409);
        text(canvas, "KM/H", 51.0f, 59.0f, 6.0f, -3407897);
    }

    private void gearDisplay(Canvas canvas) {
        int i = this.gear;
        String valueOf = i >= 0 ? "-" : i == 0 ? "N" : String.valueOf(i);
        text(canvas, "GEAR", 145.0f, 17.0f, 8.0f, -3407897);
        text(canvas, valueOf, 145.0f, 40.0f, 28.0f, -14423578);
        line(canvas, 20.0f, 63.0f, 150.0f, 63.0f, -14112651);
        if (i == 0) {
            rect(canvas, 19.0f, 65.0f, 31.0f, 76.0f, -821544391);
            line(canvas, 19.0f, 76.0f, 31.0f, 76.0f, -14423578);
            text(canvas, "N", 25.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "N", 25.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 1) {
            rect(canvas, 34.0f, 65.0f, 46.0f, 76.0f, -821544391);
            line(canvas, 34.0f, 76.0f, 46.0f, 76.0f, -14423578);
            text(canvas, "1", 40.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "1", 40.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 2) {
            rect(canvas, 49.0f, 65.0f, 61.0f, 76.0f, -821544391);
            line(canvas, 49.0f, 76.0f, 61.0f, 76.0f, -14423578);
            text(canvas, "2", 55.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "2", 55.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 3) {
            rect(canvas, 64.0f, 65.0f, 76.0f, 76.0f, -821544391);
            line(canvas, 64.0f, 76.0f, 76.0f, 76.0f, -14423578);
            text(canvas, "3", 70.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "3", 70.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 4) {
            rect(canvas, 79.0f, 65.0f, 91.0f, 76.0f, -821544391);
            line(canvas, 79.0f, 76.0f, 91.0f, 76.0f, -14423578);
            text(canvas, "4", 85.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "4", 85.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 5) {
            rect(canvas, 94.0f, 65.0f, 106.0f, 76.0f, -821544391);
            line(canvas, 94.0f, 76.0f, 106.0f, 76.0f, -14423578);
            text(canvas, "5", 100.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "5", 100.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 6) {
            rect(canvas, 109.0f, 65.0f, 121.0f, 76.0f, -821544391);
            line(canvas, 109.0f, 76.0f, 121.0f, 76.0f, -14423578);
            text(canvas, "6", 115.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "6", 115.0f, 74.0f, 9.0f, -3407897);
        }
        if (i == 7) {
            rect(canvas, 124.0f, 65.0f, 136.0f, 76.0f, -821544391);
            line(canvas, 124.0f, 76.0f, 136.0f, 76.0f, -14423578);
            text(canvas, "7", 130.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "7", 130.0f, 74.0f, 9.0f, -3407897);
        }
        if (i != 8) {
            text(canvas, "8", 145.0f, 74.0f, 9.0f, -3407897);
            return;
        }
        rect(canvas, 139.0f, 65.0f, 151.0f, 76.0f, -821544391);
        line(canvas, 139.0f, 76.0f, 151.0f, 76.0f, -14423578);
        text(canvas, "8", 145.0f, 74.0f, 10.0f, -721409);
    }

    private void line(Canvas canvas, float f, float f2, float f3, float f4, int i) {
        Paint paint = this.pt;
        paint.setColor(i);
        paint.setStrokeWidth(1.2f);
        canvas.drawLine(f, f2, f3, f4, paint);
    }

    private void panel(Canvas canvas) {
        Path path = this.path;
        path.rewind();
        path.moveTo(2.0f, 19.0f);
        path.lineTo(18.0f, 3.0f);
        path.lineTo(107.0f, 3.0f);
        path.lineTo(114.0f, 6.0f);
        path.lineTo(159.0f, 6.0f);
        path.lineTo(168.0f, 15.0f);
        path.lineTo(168.0f, 59.0f);
        path.lineTo(153.0f, 75.0f);
        path.lineTo(118.0f, 75.0f);
        path.lineTo(112.0f, 79.0f);
        path.lineTo(19.0f, 79.0f);
        path.lineTo(2.0f, 65.0f);
        path.close();
        Paint paint = this.pt;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-620229349);
        canvas.drawPath(path, paint);
        line(canvas, 2.0f, 19.0f, 18.0f, 3.0f, -12320935);
        line(canvas, 18.0f, 3.0f, 107.0f, 3.0f, -12320935);
        line(canvas, 107.0f, 3.0f, 114.0f, 6.0f, -12320935);
        line(canvas, 114.0f, 6.0f, 159.0f, 6.0f, -14423578);
        line(canvas, 159.0f, 6.0f, 168.0f, 15.0f, -14423578);
        line(canvas, 168.0f, 15.0f, 168.0f, 59.0f, -14423578);
        line(canvas, 168.0f, 59.0f, 153.0f, 75.0f, -12320935);
        line(canvas, 153.0f, 75.0f, 118.0f, 75.0f, -14423578);
        line(canvas, 118.0f, 75.0f, 112.0f, 79.0f, -14423578);
        line(canvas, 112.0f, 79.0f, 19.0f, 79.0f, -12320935);
        line(canvas, 19.0f, 79.0f, 2.0f, 65.0f, -12320935);
        line(canvas, 2.0f, 65.0f, 2.0f, 19.0f, -12320935);
        line(canvas, 21.0f, 7.0f, 24.0f, 7.0f, -14423578);
        line(canvas, 26.0f, 7.0f, 29.0f, 7.0f, -14423578);
        line(canvas, 31.0f, 7.0f, 34.0f, 7.0f, -14423578);
        line(canvas, 36.0f, 7.0f, 39.0f, 7.0f, -14112651);
        line(canvas, 116.0f, 9.0f, 153.0f, 9.0f, -14423578);
        line(canvas, 9.0f, 61.0f, 17.0f, 69.0f, -12320935);
    }

    private void rect(Canvas canvas, float f, float f2, float f3, float f4, int i) {
        Paint paint = this.pt;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        canvas.drawRect(f, f2, f3, f4, paint);
    }

    private void text(Canvas canvas, String str, float f, float f2, float f3, int i) {
        Paint paint = this.pt;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        paint.setTextSize(f3);
        canvas.drawText(str, f, f2, paint);
    }

    public void render(Canvas canvas, int i, boolean z) {
        this.cur = i & 1023;
        this.valid = true;
        int i2 = ((i >>> 10) & 15) - 1;
        this.gear = i2;
        this.rpmPercent = i2 != -1 ? Math.min((i >>> 14) & 127, 100) : -1;
        this.rpm = (Math.max(r1, 0) * 0.061f) + 0.9f;
        canvas.save();
        canvas.translate(0.0f, 15.0f);
        canvas.scale(0.7058824f, 0.7058824f);
        if (z) {
            panel(canvas);
        }
        digits(canvas);
        bar(canvas);
        gearDisplay(canvas);
        canvas.restore();
    }
}
