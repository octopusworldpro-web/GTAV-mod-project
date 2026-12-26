package com.thegwchr.fuzzy;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import java.io.InputStream;
import java.util.List;

/* loaded from: classes.dex */
public class NSSplitLanding extends View {
    private long epoch;
    private LauncherActivity host;
    private long last;
    private Paint paint;
    private Path path;
    private RectF rect;
    private List sandbox;
    private int selected;
    private long selectedAt;
    private List story;
    private Bitmap titleSandbox;
    private Bitmap titleStory;

    public NSSplitLanding(LauncherActivity launcherActivity, List list, List list2) {
        super(launcherActivity);
        this.host = launcherActivity;
        this.story = list;
        this.sandbox = list2;
        this.paint = new Paint(3);
        this.path = new Path();
        this.rect = new RectF();
        this.epoch = SystemClock.uptimeMillis();
        this.titleStory = loadTitle("launcher/ns_titles/story.png");
        this.titleSandbox = loadTitle("launcher/ns_titles/sandbox.png");
        setContentDescription(NSLauncherID.l("Story left, Sandbox right"));
    }

    private void bitmap(Canvas canvas, Bitmap bitmap, boolean z, float f, int i) {
        if (bitmap != null) {
            float width = getWidth();
            float height = getHeight();
            float width2 = bitmap.getWidth();
            float height2 = bitmap.getHeight();
            float max = Math.max((0.6f * width) / width2, height / height2) * ((0.05f * f) + 1.04f) * zoom(z);
            float f2 = width2 * max;
            float f3 = height2 * max;
            float f4 = ((z ? 0.72f : 0.28f) * width) - (f2 / 2.0f);
            float f5 = (height - f3) / 2.0f;
            RectF rectF = this.rect;
            rectF.set(f4, f5, f2 + f4, f3 + f5);
            Paint paint = this.paint;
            paint.setAlpha(i);
            canvas.drawBitmap(bitmap, (Rect) null, rectF, paint);
        }
    }

    private void cycle(Canvas canvas, List list, boolean z, long j) {
        int size;
        if (list == null || (size = list.size()) <= 0) {
            return;
        }
        long j2 = 8000;
        if (z) {
            j2 = 11000;
            j += 2700;
        }
        int i = ((int) (j / j2)) % size;
        float f = (j % j2) / j2;
        bitmap(canvas, (Bitmap) list.get(i), z, f, 255);
        if (f > 0.875f) {
            bitmap(canvas, (Bitmap) list.get((i + 1) % size), z, 0.0f, (int) ((f - 0.875f) * 8.0f * 255.0f));
        }
    }

    private void descLine(Canvas canvas, String str, float f, float f2) {
        Paint paint = this.paint;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(paint.getTextSize() * 0.085f);
        paint.setColor(-16777216);
        canvas.drawText(str, f, f2, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-1);
        canvas.drawText(str, f, f2, paint);
    }

    private void drawTitle(Canvas canvas, boolean z) {
        Bitmap bitmap = this.titleStory;
        float f = 0.26f;
        float f2 = 0.4f;
        if (z) {
            bitmap = this.titleSandbox;
            f = 0.755f;
            f2 = 0.43f;
        }
        if (bitmap == null) {
            Paint paint = this.paint;
            String str = "STORY MODE";
            int i = -17627;
            if (z) {
                str = "SANDBOX MODE";
                i = -1095659;
            }
            paint.setColor(i);
            paint.setTypeface(Typeface.DEFAULT_BOLD);
            paint.setTextAlign(Paint.Align.CENTER);
            float width = getWidth();
            paint.setTextSize(0.045f * width);
            canvas.drawText(str, f * width, getHeight() * 0.44f, paint);
            return;
        }
        float width2 = getWidth();
        float f3 = f * width2;
        float f4 = f2 * width2;
        float height = (bitmap.getHeight() / bitmap.getWidth()) * f4;
        float height2 = getHeight() * 0.42f;
        float f5 = f4 / 2.0f;
        float f6 = height / 2.0f;
        RectF rectF = this.rect;
        rectF.set(f3 - f5, height2 - f6, f3 + f5, height2 + f6);
        Paint paint2 = this.paint;
        paint2.setAlpha(255);
        paint2.clearShadowLayer();
        canvas.drawBitmap(bitmap, (Rect) null, rectF, paint2);
    }

    private void labels(Canvas canvas, boolean z) {
        drawTitle(canvas, z);
        float width = getWidth();
        float height = getHeight();
        float f = 0.275f;
        String l = NSLauncherID.l("Experience the original GTA V campaign.");
        String l2 = NSLauncherID.l("DLC mods and selected trainer features");
        String l3 = NSLauncherID.l("are disabled to improve mission stability.");
        if (z) {
            f = 0.775f;
            l = NSLauncherID.l("Explore Los Santos with full freedom.");
            l2 = NSLauncherID.l("DLC mods and trainer features");
            l3 = NSLauncherID.l("are available using a separate save file.");
        }
        float f2 = f * width;
        Paint paint = this.paint;
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTypeface(Typeface.DEFAULT);
        paint.setTextSkewX(-0.2f);
        float min = Math.min(0.05f * height, 0.023f * width);
        paint.setTextSize(min);
        float max = Math.max(Math.max(paint.measureText(l), paint.measureText(l2)), paint.measureText(l3));
        float f3 = 0.405f * width;
        if (max > f3) {
            paint.setTextSize(min * (f3 / max));
        }
        float f4 = 0.025f * width;
        descLine(canvas, l, f2, 0.65f * height);
        float f5 = f2 - f4;
        descLine(canvas, l2, f5, 0.725f * height);
        descLine(canvas, l3, f5 - f4, 0.8f * height);
        paint.setTextSkewX(0.0f);
        paint.clearShadowLayer();
    }

    private Bitmap loadTitle(String str) {
        try {
            InputStream open = getContext().getAssets().open(str);
            Bitmap decodeStream = BitmapFactory.decodeStream(open);
            open.close();
            return decodeStream;
        } catch (Exception e) {
            return null;
        }
    }

    private void pane(Canvas canvas, List list, boolean z, long j) {
        Path path = this.path;
        path.reset();
        float width = getWidth();
        float height = getHeight();
        float f = 0.58f * width;
        float f2 = 0.42f * width;
        if (z) {
            path.moveTo(f, 0.0f);
            path.lineTo(width, 0.0f);
            path.lineTo(width, height);
            path.lineTo(f2, height);
        } else {
            path.moveTo(0.0f, 0.0f);
            path.lineTo(f, 0.0f);
            path.lineTo(f2, height);
            path.lineTo(0.0f, height);
        }
        path.close();
        canvas.save();
        canvas.clipPath(path);
        cycle(canvas, list, z, j);
        canvas.drawColor(1426063360);
        labels(canvas, z);
        canvas.restore();
    }

    private float zoom(boolean z) {
        if (this.selected != (z ? 1 : 0) + 1) {
            return 1.0f;
        }
        float min = 1.0f - Math.min((SystemClock.uptimeMillis() - this.selectedAt) / 360.0f, 1.0f);
        return 1.0f + ((1.0f - (min * min)) * 0.17f);
    }

    public void launchSelected(boolean z) {
        if (this.selected == (z ? 1 : 0) + 1 && isShown() && getWindowVisibility() == 0) {
            this.host.nsPlaySplit(z);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        canvas.drawColor(-15658735);
        long uptimeMillis = SystemClock.uptimeMillis();
        if (this.selected != 0) {
            long j = this.selectedAt;
            long j2 = uptimeMillis - j;
            if (j2 > 1200) {
                this.selected = 0;
                uptimeMillis = j + j2;
            } else {
                uptimeMillis = j;
            }
        }
        long j3 = uptimeMillis - this.epoch;
        pane(canvas, this.story, false, j3);
        pane(canvas, this.sandbox, true, j3);
        float width = getWidth();
        float height = getHeight();
        Paint paint = this.paint;
        paint.setColor(-1);
        paint.setStrokeWidth(3.0f);
        canvas.drawLine(width * 0.58f, 0.0f, 0.42f * width, height, paint);
        if (isShown() && getWindowVisibility() == 0) {
            postInvalidateDelayed(40L);
        }
    }

    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r1v9 */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() != 1) {
            return true;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - this.last < 1000) {
            return true;
        }
        this.last = uptimeMillis;
        ?? r1 = motionEvent.getX() >= (0.58f - ((motionEvent.getY() / ((float) getHeight())) * 0.16f)) * ((float) getWidth()) ? 1 : 0;
        this.selected = r1 + 1;
        this.selectedAt = uptimeMillis;
        postDelayed(new NSSplitLaunch(this, r1), 360L);
        invalidate();
        return true;
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        if (i == 0) {
            this.selected = 0;
            invalidate();
        }
    }
}
