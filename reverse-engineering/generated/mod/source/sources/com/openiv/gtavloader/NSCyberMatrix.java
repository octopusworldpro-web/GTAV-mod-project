package com.openiv.gtavloader;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;

/* loaded from: classes2.dex */
final class NSCyberMatrix {
    private float cur;
    private int gear;
    private boolean mph;
    private Path path;
    private Paint pt;
    private RectF rc;
    private float rpm;
    private int rpmPercent;
    private boolean valid;

    public NSCyberMatrix() {
        Paint paint = new Paint(3);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTypeface(Typeface.create("sans-serif-condensed", 1));
        this.pt = paint;
        this.rc = new RectF();
        this.path = new Path();
    }

    private void bar(Canvas canvas) {
        int i = this.rpmPercent;
        text(canvas, "RPM", 17.0f, 54.0f, 7.0f, -3735590);
        if (i >= 5) {
            rect(canvas, 33.0f, 46.0f, 37.6f, 54.0f, -12386491);
        } else {
            rect(canvas, 33.0f, 46.0f, 37.6f, 54.0f, -1723838100);
        }
        if (i >= 10) {
            rect(canvas, 38.65f, 46.0f, 43.25f, 54.0f, -12386491);
        } else {
            rect(canvas, 38.65f, 46.0f, 43.25f, 54.0f, -1723838100);
        }
        if (i >= 15) {
            rect(canvas, 44.3f, 46.0f, 48.9f, 54.0f, -12386491);
        } else {
            rect(canvas, 44.3f, 46.0f, 48.9f, 54.0f, -1723838100);
        }
        if (i >= 20) {
            rect(canvas, 49.95f, 46.0f, 54.55f, 54.0f, -12386491);
        } else {
            rect(canvas, 49.95f, 46.0f, 54.55f, 54.0f, -1723838100);
        }
        if (i >= 25) {
            rect(canvas, 55.6f, 46.0f, 60.2f, 54.0f, -12386491);
        } else {
            rect(canvas, 55.6f, 46.0f, 60.2f, 54.0f, -1723838100);
        }
        if (i >= 30) {
            rect(canvas, 61.25f, 46.0f, 65.85f, 54.0f, -12386491);
        } else {
            rect(canvas, 61.25f, 46.0f, 65.85f, 54.0f, -1723838100);
        }
        if (i >= 35) {
            rect(canvas, 66.9f, 46.0f, 71.5f, 54.0f, -12386491);
        } else {
            rect(canvas, 66.9f, 46.0f, 71.5f, 54.0f, -1723838100);
        }
        if (i >= 40) {
            rect(canvas, 72.55f, 46.0f, 77.15f, 54.0f, -12386491);
        } else {
            rect(canvas, 72.55f, 46.0f, 77.15f, 54.0f, -1723838100);
        }
        if (i >= 45) {
            rect(canvas, 78.2f, 46.0f, 82.8f, 54.0f, -12386491);
        } else {
            rect(canvas, 78.2f, 46.0f, 82.8f, 54.0f, -1723838100);
        }
        if (i >= 50) {
            rect(canvas, 83.85f, 46.0f, 88.45f, 54.0f, -12386491);
        } else {
            rect(canvas, 83.85f, 46.0f, 88.45f, 54.0f, -1723838100);
        }
        if (i >= 55) {
            rect(canvas, 89.5f, 46.0f, 94.1f, 54.0f, -12386491);
        } else {
            rect(canvas, 89.5f, 46.0f, 94.1f, 54.0f, -1723838100);
        }
        if (i >= 60) {
            rect(canvas, 95.15f, 46.0f, 99.75f, 54.0f, -12386491);
        } else {
            rect(canvas, 95.15f, 46.0f, 99.75f, 54.0f, -1723838100);
        }
        if (i >= 65) {
            rect(canvas, 100.8f, 46.0f, 105.4f, 54.0f, -12386491);
        } else {
            rect(canvas, 100.8f, 46.0f, 105.4f, 54.0f, -1723838100);
        }
        if (i >= 70) {
            rect(canvas, 106.45f, 46.0f, 111.05f, 54.0f, -12386491);
        } else {
            rect(canvas, 106.45f, 46.0f, 111.05f, 54.0f, -1723838100);
        }
        if (i >= 75) {
            rect(canvas, 112.1f, 46.0f, 116.7f, 54.0f, -16717657);
        } else {
            rect(canvas, 112.1f, 46.0f, 116.7f, 54.0f, -1723838100);
        }
        if (i >= 80) {
            rect(canvas, 117.75f, 46.0f, 122.35f, 54.0f, -16717657);
        } else {
            rect(canvas, 117.75f, 46.0f, 122.35f, 54.0f, -1723838100);
        }
        if (i >= 85) {
            rect(canvas, 123.4f, 46.0f, 128.0f, 54.0f, -16717657);
        } else {
            rect(canvas, 123.4f, 46.0f, 128.0f, 54.0f, -1723838100);
        }
        if (i >= 90) {
            rect(canvas, 129.05f, 46.0f, 133.65f, 54.0f, -16717657);
        } else {
            rect(canvas, 129.05f, 46.0f, 133.65f, 54.0f, -1723838100);
        }
        if (i >= 95) {
            rect(canvas, 134.7f, 46.0f, 139.3f, 54.0f, -16717657);
        } else {
            rect(canvas, 134.7f, 46.0f, 139.3f, 54.0f, -1723838100);
        }
        if (i >= 100) {
            rect(canvas, 140.35f, 46.0f, 144.95f, 54.0f, -16717657);
        } else {
            rect(canvas, 140.35f, 46.0f, 144.95f, 54.0f, -1723838100);
        }
        text(canvas, i >= 0 ? "--" : String.valueOf(i).concat("%"), 155.0f, 54.0f, 7.0f, -16717657);
        text(canvas, "0", 33.0f, 60.0f, 5.2f, -11244157);
        text(canvas, "20", 55.4f, 60.0f, 5.2f, -11244157);
        text(canvas, "40", 77.8f, 60.0f, 5.2f, -11244157);
        text(canvas, "60", 100.2f, 60.0f, 5.2f, -11244157);
        text(canvas, "80", 122.6f, 60.0f, 5.2f, -16717657);
        text(canvas, "100", 145.0f, 60.0f, 5.2f, -16717657);
    }

    private void digits(Canvas canvas) {
        text(canvas, String.valueOf((int) this.cur), 62.0f, 39.0f, 39.0f, -12386491);
        text(canvas, "KM/H", 106.0f, 37.0f, 8.0f, -3735590);
        line(canvas, 15.0f, 43.0f, 113.0f, 43.0f, -12386491);
        line(canvas, 121.0f, 13.0f, 121.0f, 42.0f, -16717657);
    }

    private void gearDisplay(Canvas canvas) {
        int i = this.gear;
        String valueOf = i >= 0 ? "-" : i == 0 ? "N" : String.valueOf(i);
        text(canvas, "GEAR", 145.0f, 17.0f, 8.0f, -3735590);
        text(canvas, valueOf, 145.0f, 40.0f, 28.0f, -16717657);
        line(canvas, 20.0f, 63.0f, 150.0f, 63.0f, -14308247);
        if (i == 0) {
            rect(canvas, 19.0f, 65.0f, 31.0f, 76.0f, -822068695);
            line(canvas, 19.0f, 76.0f, 31.0f, 76.0f, -16717657);
            text(canvas, "N", 25.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "N", 25.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 1) {
            rect(canvas, 34.0f, 65.0f, 46.0f, 76.0f, -822068695);
            line(canvas, 34.0f, 76.0f, 46.0f, 76.0f, -16717657);
            text(canvas, "1", 40.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "1", 40.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 2) {
            rect(canvas, 49.0f, 65.0f, 61.0f, 76.0f, -822068695);
            line(canvas, 49.0f, 76.0f, 61.0f, 76.0f, -16717657);
            text(canvas, "2", 55.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "2", 55.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 3) {
            rect(canvas, 64.0f, 65.0f, 76.0f, 76.0f, -822068695);
            line(canvas, 64.0f, 76.0f, 76.0f, 76.0f, -16717657);
            text(canvas, "3", 70.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "3", 70.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 4) {
            rect(canvas, 79.0f, 65.0f, 91.0f, 76.0f, -822068695);
            line(canvas, 79.0f, 76.0f, 91.0f, 76.0f, -16717657);
            text(canvas, "4", 85.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "4", 85.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 5) {
            rect(canvas, 94.0f, 65.0f, 106.0f, 76.0f, -822068695);
            line(canvas, 94.0f, 76.0f, 106.0f, 76.0f, -16717657);
            text(canvas, "5", 100.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "5", 100.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 6) {
            rect(canvas, 109.0f, 65.0f, 121.0f, 76.0f, -822068695);
            line(canvas, 109.0f, 76.0f, 121.0f, 76.0f, -16717657);
            text(canvas, "6", 115.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "6", 115.0f, 74.0f, 9.0f, -3735590);
        }
        if (i == 7) {
            rect(canvas, 124.0f, 65.0f, 136.0f, 76.0f, -822068695);
            line(canvas, 124.0f, 76.0f, 136.0f, 76.0f, -16717657);
            text(canvas, "7", 130.0f, 74.0f, 10.0f, -721409);
        } else {
            text(canvas, "7", 130.0f, 74.0f, 9.0f, -3735590);
        }
        if (i != 8) {
            text(canvas, "8", 145.0f, 74.0f, 9.0f, -3735590);
            return;
        }
        rect(canvas, 139.0f, 65.0f, 151.0f, 76.0f, -822068695);
        line(canvas, 139.0f, 76.0f, 151.0f, 76.0f, -16717657);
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
        line(canvas, 2.0f, 19.0f, 18.0f, 3.0f, -12386491);
        line(canvas, 18.0f, 3.0f, 107.0f, 3.0f, -12386491);
        line(canvas, 107.0f, 3.0f, 114.0f, 6.0f, -12386491);
        line(canvas, 114.0f, 6.0f, 159.0f, 6.0f, -16717657);
        line(canvas, 159.0f, 6.0f, 168.0f, 15.0f, -16717657);
        line(canvas, 168.0f, 15.0f, 168.0f, 59.0f, -16717657);
        line(canvas, 168.0f, 59.0f, 153.0f, 75.0f, -12386491);
        line(canvas, 153.0f, 75.0f, 118.0f, 75.0f, -16717657);
        line(canvas, 118.0f, 75.0f, 112.0f, 79.0f, -16717657);
        line(canvas, 112.0f, 79.0f, 19.0f, 79.0f, -12386491);
        line(canvas, 19.0f, 79.0f, 2.0f, 65.0f, -12386491);
        line(canvas, 2.0f, 65.0f, 2.0f, 19.0f, -12386491);
        line(canvas, 21.0f, 7.0f, 24.0f, 7.0f, -16717657);
        line(canvas, 26.0f, 7.0f, 29.0f, 7.0f, -16717657);
        line(canvas, 31.0f, 7.0f, 34.0f, 7.0f, -16717657);
        line(canvas, 36.0f, 7.0f, 39.0f, 7.0f, -14308247);
        line(canvas, 116.0f, 9.0f, 153.0f, 9.0f, -16717657);
        line(canvas, 9.0f, 61.0f, 17.0f, 69.0f, -12386491);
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
