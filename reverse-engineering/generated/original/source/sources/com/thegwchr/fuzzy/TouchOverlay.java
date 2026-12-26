package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.SparseArray;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.InputStream;
import java.util.ArrayList;

/* loaded from: classes.dex */
final class TouchOverlay extends View implements Choreographer.FrameCallback {
    private static final int AMBER = -997296;
    private static final int DRAG_DPAD = 3;
    private static final int DRAG_PAIR_X = 1;
    private static final int DRAG_PAIR_Y = 2;
    private static final int DRAG_STICK_L_X = 6;
    private static final float FOCUS_TIME = 0.09f;
    private static final int GLYPH_SIZE = 64;
    private static final int HEADER = 4;
    private static final int INK = -15724524;
    private static final float KNOB_TIME = 0.03f;
    private static final int LAYOUT_GENERATION = 2;
    private static final int MAX_ITEMS = 48;
    private static final float PRESS_TIME = 0.035f;
    private static final float RING_OUTER = 0.9296875f;
    private static final int SHAPE_BUTTON = 0;
    private static final int SHAPE_PROMPT = 4;
    private static final int SHAPE_STICK_BASE = 1;
    private static final int SHAPE_STICK_KNOB = 2;
    private static final int SHAPE_TRAY = 3;
    private static final float SHOW_TIME = 0.075f;
    private final Activity activity;
    private final SparseArray<Anim> anims;
    private boolean attached;
    private final Path chevron;
    private int dragPointer;
    private final ArrayList<Anim> drawn;
    private final boolean editor;
    private Dialog editorDialog;
    private boolean editorOpen;
    private final Paint fill;
    private float focus;
    private final String[] hintLabels;
    private float hintRevision;
    private final Bitmap[] icons;
    private final Paint image;
    private final PorterDuffColorFilter inkIcon;
    private long lastFrame;
    private final SharedPreferences layouts;
    private float offsetX;
    private float offsetY;
    private int previewContext;
    private final TouchPreviewTransform previewTransform;
    private final String[] promptLabels;
    private final float[] read;
    private final RectF rect;
    private final Paint ring;
    private boolean running;
    private int selectedIcon;
    private float selectedScale;
    private float selectedX;
    private float selectedY;
    private Runnable selectionChanged;
    private final float[] shown;
    private int shownCount;
    private final Paint text;
    private float windowHeight;
    private float windowWidth;
    private static final String[] ICONS = {null, "fire", "aim", "jump", "enter", "melee", "cover", "action", "phone", "weapons", "special", "crouch", "switch", "view", "pause", "gas", "brake", "exit", "handbrake", "horn", "radio", "lights", "behind", "cinematic", "skip", "up", "down", "left", "right", "select", "back", "crouch", "reload", "next_weapon", "gear", "yaw_left", "yaw_right", "ascend", "descend", "deploy", "detach", "sprint", "edit", null, null, null, "more", "heavy", "block", "detonate", "secondary", "smoke", "boost", "roof", "counter", "bomb", "zoom_in", "zoom_out", "pad_a", "pad_b", "pad_x", "pad_y", "pad_lb", "pad_rb", "pad_lt", "pad_rt", "pad_ls", "pad_rs", "pad_up", "pad_down", "pad_left", "pad_right", "pad_look_left", "pad_look_right", "pad_look_up", "pad_look_down", "pad_dpad", "pad_dpad_ud", "pad_dpad_lr", "wings", "hover", "hydraulics", "steer_left", "steer_right", "keypad", "chat_all", "chat_team"};
    private static final int DRAG_STICK_L_Y = 7;
    private static final int DRAG_STICK_R_X = 8;
    private static final int DRAG_STICK_R_Y = 9;
    private static final int MAX_PROMPTS = 12;
    private static final int STRIDE = 15;
    private static final int SHAPE_DRAG = 5;
    private static final int[] CONTEXTS = {1, 2, DRAG_STICK_L_Y, DRAG_STICK_R_X, DRAG_STICK_R_Y, 10, 11, MAX_PROMPTS, 13, 14, 3, STRIDE, 4, SHAPE_DRAG, 16, 17};
    private static final String[] ADDED_CAPTIONS = {"DUCK", "RELOAD", "WEAPON", "GEAR", "YAW L", "YAW R", "UP", "DOWN", "OPEN", "CUT", "SPRINT", "EDIT"};
    private static final String[] EXTRA_CAPTIONS = {"MORE", "HEAVY", "BLOCK", "BOMB", "ACTION 2", "SMOKE", "BOOST", "ROOF", "FLARES", "BAY", "ZOOM +", "ZOOM −", "A", "B", "X", "Y", "LB", "RB", "LT", "RT", "L3", "R3", "↑", "↓", "←", "→", "LOOK ←", "LOOK →", "LOOK ↑", "LOOK ↓"};

    private static final class Anim {
        int drag;
        float dragX;
        float dragY;
        boolean highlighted;
        int icon;
        int iconA;
        int iconB;
        int key;
        boolean live;
        float press;
        boolean pressed;
        boolean primary;
        int prompt;
        float r;
        int shape;
        float show;
        float width;
        float x;
        float y;

        private Anim() {
        }
    }

    TouchOverlay(Activity activity) {
        this(activity, false);
    }

    private static int alpha(int i, float f) {
        return (i & 16777215) | (Math.max(SHAPE_BUTTON, Math.min(255, Math.round(f * 255.0f))) << 24);
    }

    private static float approach(float f, float f2) {
        return 1.0f - ((float) Math.exp((-f) / f2));
    }

    private static float arrive(float f) {
        float f2 = f - 1.0f;
        return (2.2f * f2 * f2 * f2) + 1.0f + (1.2f * f2 * f2);
    }

    private String caption(int i) {
        return (i < 43 || i > 45) ? (i < 46 || i >= 76) ? i == 79 ? "WINGS" : i == 80 ? "HOVER" : i == 81 ? "HYDRAULICS" : (i < 31 || i >= 43) ? i == 0 ? "STICK" : "" : ADDED_CAPTIONS[i - 31] : EXTRA_CAPTIONS[i - 46] : this.hintLabels[i - 43];
    }

    private void chevronLit(boolean z, float f) {
        this.fill.setColor(alpha(z ? AMBER : 16777215, (z ? 1.0f : 0.55f) * f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void configureSelected(boolean z) {
        int i = this.selectedIcon;
        if (i < 0) {
            return;
        }
        GTAVNativeActivity.nativeTouchEditor(1, this.previewContext, i, this.selectedX, this.selectedY, this.selectedScale);
        if (z) {
            String str = this.previewContext + ":" + this.selectedIcon + ":";
            this.layouts.edit().putFloat(str + "x", this.selectedX).putFloat(str + "y", this.selectedY).putFloat(str + "size", this.selectedScale).apply();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String controlName(int i) {
        if (i >= 0) {
            String[] strArr = ICONS;
            if (i < strArr.length && "steer_left".equals(strArr[i])) {
                return Tr.t(Tr.STEER_LEFT);
            }
        }
        if (i >= 0) {
            String[] strArr2 = ICONS;
            if (i < strArr2.length && "steer_right".equals(strArr2[i])) {
                return Tr.t(Tr.STEER_RIGHT);
            }
        }
        String controlName = Tr.controlName(i);
        return controlName != null ? controlName : caption(i);
    }

    private int dp(float f) {
        return Math.round(f * getResources().getDisplayMetrics().density);
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0079  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0098  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00f5  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0123  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void drawButton(Canvas canvas, Anim anim, float f, float f2, float f3) {
        Bitmap bitmap;
        boolean z;
        float f4;
        float arrive = anim.r * (this.editor ? 1.0f : ((arrive(anim.show) * 0.2f) + 0.8f) * (1.0f - (anim.press * 0.06f)));
        boolean z2 = (this.editor && this.selectedIcon == anim.icon) ? true : SHAPE_BUTTON;
        boolean z3 = (anim.highlighted || z2) ? true : SHAPE_BUTTON;
        float min = Math.min(1.0f, f + 0.35f) * f2;
        int i = anim.icon;
        if (i > 0) {
            Bitmap[] bitmapArr = this.icons;
            if (i < bitmapArr.length) {
                bitmap = bitmapArr[i];
                z = (bitmap != null || ICONS[i].startsWith("pad_")) ? SHAPE_BUTTON : true;
                float f5 = SHOW_TIME * arrive;
                f4 = anim.press;
                if (f4 > 0.0f) {
                    this.fill.setColor(alpha(16777215, f4 * 0.55f * f2));
                    canvas.drawCircle(anim.x, anim.y, arrive - (f5 * 0.5f), this.fill);
                }
                if (!z) {
                    this.fill.setColor(alpha(SHAPE_BUTTON, 0.27f * min));
                    canvas.drawCircle(anim.x, anim.y, arrive, this.fill);
                    this.ring.setStrokeWidth(f5);
                    this.ring.setColor(alpha(SHAPE_BUTTON, min));
                    canvas.drawCircle(anim.x, anim.y, arrive - (f5 * 0.5f), this.ring);
                }
                if (z3) {
                    this.ring.setStrokeWidth(f5);
                    this.ring.setColor(alpha(z2 ? -1 : AMBER, Math.max(min, 0.8f) * f3));
                    canvas.drawCircle(anim.x, anim.y, (f5 * (f3 + 0.5f)) + arrive, this.ring);
                }
                if (bitmap == null) {
                    float f6 = z ? arrive / RING_OUTER : arrive * 0.6f;
                    RectF rectF = this.rect;
                    float f7 = anim.x;
                    float f8 = anim.y;
                    rectF.set(f7 - f6, f8 - f6, f7 + f6, f8 + f6);
                    this.image.setAlpha(Math.round(min * 255.0f));
                    canvas.drawBitmap(bitmap, (Rect) null, this.rect, this.image);
                    return;
                }
                String caption = caption(anim.icon);
                this.text.setTextSize(0.48f * arrive);
                float measureText = this.text.measureText(caption);
                if (measureText > arrive * 1.6f) {
                    Paint paint = this.text;
                    paint.setTextSize(((paint.getTextSize() * arrive) * 1.6f) / measureText);
                }
                this.text.setColor(alpha(16777215, min));
                Paint.FontMetrics fontMetrics = this.text.getFontMetrics();
                canvas.drawText(caption, anim.x, anim.y - ((fontMetrics.ascent + fontMetrics.descent) * 0.5f), this.text);
                return;
            }
        }
        bitmap = null;
        if (bitmap != null) {
        }
        float f52 = SHOW_TIME * arrive;
        f4 = anim.press;
        if (f4 > 0.0f) {
        }
        if (!z) {
        }
        if (z3) {
        }
        if (bitmap == null) {
        }
    }

    private void drawChevron(Canvas canvas, float f, float f2, float f3, int i) {
        canvas.save();
        canvas.translate(f, f2);
        canvas.rotate(i);
        this.chevron.reset();
        this.chevron.moveTo(f3, 0.0f);
        float f4 = -f3;
        float f5 = 0.7f * f4;
        this.chevron.lineTo(f5, f4);
        this.chevron.lineTo(f5, f3);
        this.chevron.close();
        canvas.drawPath(this.chevron, this.fill);
        canvas.restore();
    }

    /* JADX WARN: Removed duplicated region for block: B:53:0x01f6  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0237  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void drawDrag(Canvas canvas, Anim anim) {
        boolean z;
        float f;
        Canvas canvas2;
        TouchOverlay touchOverlay;
        int i;
        String str;
        float f2;
        float arrive = arrive(anim.show);
        float f3 = anim.r;
        float f4 = f3 * 0.62f;
        float max = Math.max(1.5f, 0.022f * f3);
        float f5 = anim.show;
        int i2 = anim.drag;
        boolean z2 = i2 == 1 || i2 == DRAG_STICK_L_X || i2 == DRAG_STICK_R_X;
        boolean z3 = i2 == 2 || i2 == DRAG_STICK_L_Y || i2 == DRAG_STICK_R_Y;
        float f6 = (arrive * 0.28f) + 0.72f;
        float f7 = (z3 ? f4 : f3 + f4) * f6;
        float f8 = (z2 ? f4 : f3 + f4) * f6;
        RectF rectF = this.rect;
        float f9 = anim.x;
        float f10 = anim.y;
        rectF.set(f9 - f7, f10 - f8, f9 + f7, f10 + f8);
        boolean z4 = false;
        this.fill.setColor(alpha(SHAPE_BUTTON, 0.74f * f5));
        canvas.drawRoundRect(this.rect, Math.min(f7, f8), Math.min(f7, f8), this.fill);
        this.ring.setStrokeWidth(max);
        this.ring.setColor(alpha(16777215, 0.24f * f5));
        canvas.drawRoundRect(this.rect, Math.min(f7, f8), Math.min(f7, f8), this.ring);
        this.fill.setColor(alpha(16777215, 0.18f * f5));
        float f11 = 0.2f * f4;
        canvas.drawCircle(anim.x, anim.y, f11, this.fill);
        int i3 = anim.drag;
        if (i3 == 1) {
            z = true;
        } else {
            if (i3 != 2) {
                float f12 = f3 + (0.45f * f4);
                boolean z5 = i3 == 3 ? true : SHAPE_BUTTON;
                boolean z6 = Math.abs(anim.dragX) >= Math.abs(anim.dragY) ? true : SHAPE_BUTTON;
                if (z3) {
                    f2 = f11;
                } else {
                    chevronLit((z5 && z6 && anim.dragX < -0.3f) ? true : SHAPE_BUTTON, f5);
                    f2 = f11;
                    drawChevron(canvas, anim.x - f12, anim.y, f2, 180);
                    chevronLit((z5 && z6 && anim.dragX > 0.3f) ? true : SHAPE_BUTTON, f5);
                    drawChevron(canvas, anim.x + f12, anim.y, f2, SHAPE_BUTTON);
                }
                if (z2) {
                    touchOverlay = this;
                    canvas2 = canvas;
                } else {
                    chevronLit((!z5 || z6 || anim.dragY >= -0.3f) ? SHAPE_BUTTON : true, f5);
                    drawChevron(canvas, anim.x, anim.y - f12, f2, 270);
                    if (z5 && !z6 && anim.dragY > 0.3f) {
                        z4 = true;
                    }
                    chevronLit(z4, f5);
                    canvas2 = canvas;
                    drawChevron(canvas2, anim.x, anim.y + f12, f2, 90);
                    touchOverlay = this;
                }
                f = f4;
                float f13 = anim.x + (anim.dragX * f3);
                float f14 = anim.y + (anim.dragY * f3);
                float f15 = f * 0.66f;
                touchOverlay.fill.setColor(alpha(16777215, 0.95f * f5));
                canvas2.drawCircle(f13, f14, f15, touchOverlay.fill);
                i = anim.icon;
                if (i > 0) {
                    Bitmap[] bitmapArr = touchOverlay.icons;
                    if (i < bitmapArr.length && bitmapArr[i] != null) {
                        float f16 = f15 * 0.72f;
                        touchOverlay.rect.set(f13 - f16, f14 - f16, f13 + f16, f14 + f16);
                        touchOverlay.image.setColorFilter(touchOverlay.inkIcon);
                        touchOverlay.image.setAlpha(Math.round(255.0f * f5));
                        canvas2.drawBitmap(touchOverlay.icons[anim.icon], (Rect) null, touchOverlay.rect, touchOverlay.image);
                        touchOverlay.image.setColorFilter(null);
                    }
                }
                int i4 = anim.prompt;
                str = i4 < MAX_PROMPTS ? touchOverlay.promptLabels[i4] : null;
                if (str != null || str.isEmpty()) {
                }
                touchOverlay.text.setTextSize(f * 0.5f);
                touchOverlay.text.setColor(alpha(16777215, f5));
                canvas2.drawText(str, anim.x, (anim.y - f8) - (f * 0.32f), touchOverlay.text);
                return;
            }
            z = true;
        }
        boolean z7 = i3 == z ? z : SHAPE_BUTTON;
        float f17 = z7 ? anim.dragX : anim.dragY;
        float f18 = f3 + (0.35f * f4);
        int i5 = anim.iconA;
        float f19 = anim.x;
        if (z7) {
            f19 -= f18;
        }
        float f20 = f19;
        float f21 = anim.y;
        if (!z7) {
            f21 -= f18;
        }
        f = f4;
        drawDragEnd(canvas, i5, f20, f21, f, f17 < -0.3f ? z : SHAPE_BUTTON, f5);
        int i6 = anim.iconB;
        float f22 = anim.x;
        if (z7) {
            f22 += f18;
        }
        float f23 = f22;
        float f24 = anim.y;
        if (!z7) {
            f24 += f18;
        }
        float f25 = f24;
        touchOverlay = this;
        canvas2 = canvas;
        touchOverlay.drawDragEnd(canvas2, i6, f23, f25, f, f17 > 0.3f ? z : SHAPE_BUTTON, f5);
        float f132 = anim.x + (anim.dragX * f3);
        float f142 = anim.y + (anim.dragY * f3);
        float f152 = f * 0.66f;
        touchOverlay.fill.setColor(alpha(16777215, 0.95f * f5));
        canvas2.drawCircle(f132, f142, f152, touchOverlay.fill);
        i = anim.icon;
        if (i > 0) {
        }
        int i42 = anim.prompt;
        if (i42 < MAX_PROMPTS) {
        }
        if (str != null) {
        }
    }

    private void drawDragEnd(Canvas canvas, int i, float f, float f2, float f3, boolean z, float f4) {
        float f5 = f3 * 0.56f;
        if (z) {
            this.fill.setColor(alpha(AMBER, 0.95f * f4));
            canvas.drawCircle(f, f2, 1.28f * f5, this.fill);
        }
        if (i > 0) {
            Bitmap[] bitmapArr = this.icons;
            if (i >= bitmapArr.length || bitmapArr[i] == null) {
                return;
            }
            this.rect.set(f - f5, f2 - f5, f + f5, f2 + f5);
            this.image.setColorFilter(z ? this.inkIcon : null);
            this.image.setAlpha(Math.round((z ? 1.0f : 0.75f) * f4 * 255.0f));
            canvas.drawBitmap(this.icons[i], (Rect) null, this.rect, this.image);
            this.image.setColorFilter(null);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x00fb  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0177  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x017c  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x016f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void drawPrompt(Canvas canvas, Anim anim, float f, float f2) {
        String str;
        float f3;
        String str2;
        float f4;
        TouchOverlay touchOverlay = this;
        Canvas canvas2 = canvas;
        float max = Math.max(f, 0.75f) * (anim.primary ? 1.0f : 0.7f) * f2;
        float arrive = 1.0f - arrive(anim.show);
        float f5 = anim.r;
        float f6 = anim.y + (arrive * f5 * 0.5f);
        float f7 = anim.width * (1.0f - (anim.press * KNOB_TIME));
        RectF rectF = touchOverlay.rect;
        float f8 = anim.x;
        rectF.set(f8 - f7, f6 - f5, f8 + f7, f6 + f5);
        touchOverlay.fill.setColor(alpha(mix(SHAPE_BUTTON, 16777215, anim.press), ((anim.press * 0.32f) + 0.6f) * max));
        canvas2.drawRoundRect(touchOverlay.rect, f5, f5, touchOverlay.fill);
        touchOverlay.ring.setStrokeWidth(Math.max(1.0f, KNOB_TIME * f5));
        touchOverlay.ring.setColor(alpha(16777215, 0.16f * max));
        canvas2.drawRoundRect(touchOverlay.rect, f5, f5, touchOverlay.ring);
        boolean z = anim.press > 0.5f ? true : SHAPE_BUTTON;
        int i = z ? INK : 16777215;
        float f9 = (1.05f * f5) + (anim.x - f7);
        float f10 = f5 * 0.68f;
        int i2 = anim.icon;
        if (i2 > 0) {
            Bitmap[] bitmapArr = touchOverlay.icons;
            if (i2 < bitmapArr.length && bitmapArr[i2] != null) {
                touchOverlay.rect.set(f9 - f10, f6 - f10, f9 + f10, f6 + f10);
                touchOverlay.image.setColorFilter(z ? touchOverlay.inkIcon : null);
                touchOverlay.image.setAlpha(Math.round(255.0f * max));
                str = null;
                canvas2.drawBitmap(touchOverlay.icons[anim.icon], (Rect) null, touchOverlay.rect, touchOverlay.image);
                touchOverlay.image.setColorFilter(null);
                float f11 = anim.x;
                float f12 = (f11 + f7) - (f5 * 0.5f);
                if (anim.drag == 0) {
                    float f13 = 0.17f * f5;
                    float f14 = (f11 + f7) - (0.72f * f5);
                    touchOverlay.fill.setColor(alpha(i, max * 0.7f));
                    int i3 = anim.drag;
                    boolean z2 = (i3 == 2 || i3 == DRAG_STICK_L_Y || i3 == DRAG_STICK_R_Y) ? false : true;
                    boolean z3 = (i3 == 1 || i3 == DRAG_STICK_L_X || i3 == DRAG_STICK_R_X) ? false : true;
                    if (z2) {
                        float f15 = f13 * 1.7f;
                        touchOverlay.drawChevron(canvas2, f14 - f15, f6, f13, 180);
                        drawChevron(canvas, f14 + f15, f6, f13, SHAPE_BUTTON);
                    }
                    f3 = f6;
                    if (z3) {
                        float f16 = 1.7f * f13;
                        touchOverlay = this;
                        canvas2 = canvas;
                        f4 = f14;
                        touchOverlay.drawChevron(canvas2, f4, f3 - f16, f13, 270);
                        touchOverlay.drawChevron(canvas2, f4, f3 + f16, f13, 90);
                    } else {
                        touchOverlay = this;
                        canvas2 = canvas;
                        f4 = f14;
                    }
                    f12 = f4 - (f13 * 3.2f);
                } else {
                    f3 = f6;
                }
                int i4 = anim.prompt;
                str2 = i4 >= MAX_PROMPTS ? touchOverlay.promptLabels[i4] : str;
                if (str2 != null || str2.isEmpty()) {
                }
                float f17 = anim.icon > 0 ? f9 + f10 + (f5 * 0.3f) : (anim.x - f7) + (f5 * 0.7f);
                float f18 = f12 - f17;
                touchOverlay.text.setTextSize(f10);
                float measureText = touchOverlay.text.measureText(str2);
                if (measureText > f18 && f18 > 0.0f) {
                    Paint paint = touchOverlay.text;
                    paint.setTextSize((paint.getTextSize() * f18) / measureText);
                }
                touchOverlay.text.setColor(alpha(i, max));
                touchOverlay.text.setTextAlign(Paint.Align.LEFT);
                Paint.FontMetrics fontMetrics = touchOverlay.text.getFontMetrics();
                canvas2.drawText(str2, f17, f3 - ((fontMetrics.ascent + fontMetrics.descent) * 0.5f), touchOverlay.text);
                touchOverlay.text.setTextAlign(Paint.Align.CENTER);
                return;
            }
        }
        str = null;
        float f112 = anim.x;
        float f122 = (f112 + f7) - (f5 * 0.5f);
        if (anim.drag == 0) {
        }
        int i42 = anim.prompt;
        if (i42 >= MAX_PROMPTS) {
        }
        if (str2 != null) {
        }
    }

    private int keyOf(int i, int i2, int i3) {
        if (i == 0) {
            return 1048576 | i2;
        }
        if (i == 1 || i == 2) {
            return i | 3145728 | ((i3 & 1) << DRAG_STICK_R_X);
        }
        if (i != 4) {
            return i != SHAPE_DRAG ? i | 3145728 : 2097152 | i3;
        }
        String str = i3 < MAX_PROMPTS ? this.promptLabels[i3] : null;
        return (((str == null ? SHAPE_BUTTON : str.hashCode()) & 16777215) << 4) | 1073741824 | (i3 & STRIDE);
    }

    private static int mix(int i, int i2, float f) {
        int round = Math.round(((i >> 16) & 255) + ((((i2 >> 16) & 255) - r0) * f));
        int i3 = (i >> DRAG_STICK_R_X) & 255;
        return Math.round((i & 255) + (((i2 & 255) - r4) * f)) | (round << 16) | (Math.round(i3 + ((((i2 >> DRAG_STICK_R_X) & 255) - i3) * f)) << DRAG_STICK_R_X);
    }

    private void sendGlyphs() {
        int[] iArr = new int[4096];
        int i = SHAPE_BUTTON;
        while (true) {
            Bitmap[] bitmapArr = this.icons;
            if (i >= bitmapArr.length) {
                GTAVNativeActivity.nativeTouchGlyph(-1, SHAPE_BUTTON, SHAPE_BUTTON, null);
                return;
            }
            Bitmap bitmap = bitmapArr[i];
            if (bitmap != null) {
                Bitmap createScaledBitmap = Bitmap.createScaledBitmap(bitmap, GLYPH_SIZE, GLYPH_SIZE, true);
                createScaledBitmap.getPixels(iArr, SHAPE_BUTTON, GLYPH_SIZE, SHAPE_BUTTON, SHAPE_BUTTON, GLYPH_SIZE, GLYPH_SIZE);
                GTAVNativeActivity.nativeTouchGlyph(i, GLYPH_SIZE, GLYPH_SIZE, iArr);
                if (createScaledBitmap != this.icons[i]) {
                    createScaledBitmap.recycle();
                }
            }
            i++;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:53:0x012f, code lost:
    
        if (r20 > 1.0f) goto L42;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean settle(int i, float f) {
        boolean z;
        float f2;
        int i2;
        float f3;
        float approach = approach(f, SHOW_TIME);
        float approach2 = approach(f, PRESS_TIME);
        float approach3 = approach(f, KNOB_TIME);
        for (int i3 = SHAPE_BUTTON; i3 < this.drawn.size(); i3++) {
            this.drawn.get(i3).live = false;
        }
        int i4 = SHAPE_BUTTON;
        int i5 = i4;
        boolean z2 = i5 == true ? 1 : 0;
        int i6 = i5;
        while (i4 < i) {
            int i7 = i4 * STRIDE;
            int i8 = i7 + 4;
            float[] fArr = this.read;
            int i9 = (int) fArr[i7 + DRAG_STICK_R_X];
            int i10 = (int) fArr[i7 + DRAG_STICK_L_Y];
            int i11 = (int) fArr[i7 + 13];
            float f4 = 1.0f;
            int keyOf = keyOf(i9, i10, i11);
            Anim anim = this.anims.get(keyOf);
            if (anim == null) {
                f2 = approach;
                anim = new Anim();
                anim.key = keyOf;
                anim.show = this.editor ? 1.0f : SHAPE_BUTTON;
                float[] fArr2 = this.read;
                anim.x = fArr2[i8];
                anim.y = fArr2[i7 + SHAPE_DRAG];
                this.anims.put(keyOf, anim);
                this.drawn.add(anim);
            } else {
                f2 = approach;
            }
            anim.live = true;
            if (i9 != 2 || this.editor) {
                float[] fArr3 = this.read;
                anim.x = fArr3[i8];
                anim.y = fArr3[i7 + SHAPE_DRAG];
                i2 = i6;
            } else {
                float f5 = anim.x;
                float[] fArr4 = this.read;
                float f6 = fArr4[i8];
                float f7 = f5 + ((f6 - f5) * approach3);
                anim.x = f7;
                float f8 = anim.y;
                int i12 = i7 + SHAPE_DRAG;
                anim.y = f8 + ((fArr4[i12] - f8) * approach3);
                i2 = (i6 == true ? 1 : 0) | (Math.abs(f6 - f7) + Math.abs(this.read[i12] - anim.y) > 0.5f ? (char) 1 : (char) 0);
            }
            float[] fArr5 = this.read;
            anim.r = fArr5[i7 + DRAG_STICK_L_X];
            anim.icon = i10;
            anim.shape = i9;
            anim.prompt = i11;
            anim.pressed = fArr5[i7 + DRAG_STICK_R_Y] != 0.0f;
            anim.primary = fArr5[i7 + 10] != 0.0f;
            anim.highlighted = fArr5[i7 + 11] != 0.0f;
            anim.width = fArr5[i7 + MAX_PROMPTS];
            float f9 = anim.dragX;
            float f10 = fArr5[i7 + 14];
            float f11 = f10 - f9;
            float f12 = anim.show;
            if (f12 != 0.0f) {
                f3 = approach3 * 2.0f;
            }
            f3 = 1.0f;
            float f13 = f9 + (f11 * f3);
            anim.dragX = f13;
            float f14 = anim.dragY;
            int i13 = i7 + STRIDE;
            float f15 = fArr5[i13] - f14;
            if (f12 != 0.0f) {
                float f16 = 2.0f * approach3;
                if (f16 <= 1.0f) {
                    f4 = f16;
                }
            }
            anim.dragY = f14 + (f15 * f4);
            int i14 = (Math.abs(f10 - f13) + Math.abs(this.read[i13] - anim.dragY) > 0.005f ? (char) 1 : (char) 0) | i2;
            float[] fArr6 = this.read;
            anim.drag = (int) fArr6[i7 + 16];
            anim.iconA = (int) fArr6[i7 + 17];
            anim.iconB = (int) fArr6[i7 + 18];
            z2 |= i9 == SHAPE_DRAG;
            int i15 = i14 | (anim.highlighted ? 1 : 0);
            i4++;
            approach = f2;
            i6 = i15;
        }
        float f17 = approach;
        int size = this.drawn.size();
        boolean z3 = i6;
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            Anim anim2 = this.drawn.get(size);
            boolean z4 = anim2.live;
            float f18 = z4 ? 1.0f : SHAPE_BUTTON;
            float f19 = (anim2.pressed && z4) ? 1.0f : SHAPE_BUTTON;
            float f20 = anim2.show;
            float f21 = f20 + ((f18 - f20) * f17);
            anim2.show = f21;
            float f22 = anim2.press;
            anim2.press = f22 + ((f19 - f22) * approach2);
            if (Math.abs(f18 - f21) > 0.004f || Math.abs(f19 - anim2.press) > 0.004f) {
                z = true;
            } else {
                anim2.show = f18;
                anim2.press = f19;
                z = z3;
            }
            if (!anim2.live && anim2.show == 0.0f) {
                this.anims.remove(anim2.key);
                this.drawn.remove(size);
            }
            z3 = z;
        }
        float f23 = (!z2 || this.editor) ? SHAPE_BUTTON : 1.0f;
        float f24 = this.focus;
        float approach4 = f24 + ((f23 - f24) * approach(f, FOCUS_TIME));
        this.focus = approach4;
        if (Math.abs(f23 - approach4) > 0.004f) {
            return true;
        }
        this.focus = f23;
        return z3;
    }

    void detach() {
        Dialog dialog = this.editorDialog;
        if (dialog != null) {
            dialog.dismiss();
        }
        stop();
    }

    @Override // android.view.Choreographer.FrameCallback
    public void doFrame(long j) {
        if (this.running) {
            int nativeTouchPreview = this.editor ? GTAVNativeActivity.nativeTouchPreview(this.previewContext, this.read) : GTAVNativeActivity.nativeTouchDrawList(this.read);
            int i = (nativeTouchPreview * STRIDE) + 4;
            if (!this.editor) {
                float f = this.hintRevision;
                float f2 = this.read[1];
                if (f != f2) {
                    this.hintRevision = f2;
                    for (int i2 = SHAPE_BUTTON; i2 < 3; i2++) {
                        this.hintLabels[i2] = GTAVNativeActivity.nativeTouchHint(i2);
                    }
                    for (int i3 = SHAPE_BUTTON; i3 < MAX_PROMPTS; i3++) {
                        this.promptLabels[i3] = GTAVNativeActivity.nativeTouchHint(i3 + 3);
                    }
                }
            }
            boolean z = nativeTouchPreview != this.shownCount ? true : SHAPE_BUTTON;
            for (int i4 = SHAPE_BUTTON; i4 < i && !z; i4++) {
                z = this.read[i4] != this.shown[i4] ? true : SHAPE_BUTTON;
            }
            if (z) {
                System.arraycopy(this.read, SHAPE_BUTTON, this.shown, SHAPE_BUTTON, i);
                this.shownCount = nativeTouchPreview;
            }
            float[] fArr = this.read;
            float f3 = fArr[2];
            if (f3 > 0.0f) {
                float f4 = fArr[3];
                if (f4 > 0.0f) {
                    this.windowWidth = f3;
                    this.windowHeight = f4;
                }
            }
            float min = this.lastFrame != 0 ? Math.min(0.1f, (j - r3) / 1.0E9f) : 0.0f;
            this.lastFrame = j;
            if (settle(nativeTouchPreview, min) || z) {
                invalidate();
            }
            Choreographer.getInstance().postFrameCallback(this);
        }
    }

    boolean isEditorOpen() {
        return this.editorOpen;
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.editor) {
            this.attached = true;
            start();
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        if (this.editor) {
            stop();
            this.attached = false;
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        TouchOverlay touchOverlay = this;
        Canvas canvas2 = canvas;
        if (touchOverlay.drawn.isEmpty() && touchOverlay.focus == 0.0f) {
            return;
        }
        canvas2.save();
        boolean z = touchOverlay.editor;
        float f = 12.0f;
        float f2 = 1.0f;
        int i2 = 3;
        int i3 = SHAPE_BUTTON;
        if (z) {
            TouchPreviewTransform touchPreviewTransform = touchOverlay.previewTransform;
            float width = touchOverlay.getWidth();
            float height = touchOverlay.getHeight();
            float[] fArr = touchOverlay.shown;
            if (!touchPreviewTransform.fit(width, height, fArr[2], fArr[3], touchOverlay.dp(12.0f))) {
                canvas2.restore();
                return;
            }
            touchOverlay.fill.setColor(INK);
            RectF rectF = touchOverlay.rect;
            TouchPreviewTransform touchPreviewTransform2 = touchOverlay.previewTransform;
            float f3 = touchPreviewTransform2.left;
            float f4 = touchPreviewTransform2.top;
            rectF.set(f3, f4, touchPreviewTransform2.width + f3, touchPreviewTransform2.height + f4);
            canvas2.drawRoundRect(touchOverlay.rect, touchOverlay.dp(16.0f), touchOverlay.dp(16.0f), touchOverlay.fill);
            canvas2.clipRect(touchOverlay.rect);
            TouchPreviewTransform touchPreviewTransform3 = touchOverlay.previewTransform;
            canvas2.translate(touchPreviewTransform3.left, touchPreviewTransform3.top);
            float f5 = touchOverlay.previewTransform.scale;
            canvas2.scale(f5, f5);
            touchOverlay.ring.setColor(541672783);
            touchOverlay.ring.setStrokeWidth(1.0f / touchOverlay.previewTransform.scale);
            float f6 = touchOverlay.shown[2] / 24.0f;
            float f7 = f6;
            while (true) {
                float[] fArr2 = touchOverlay.shown;
                if (f7 >= fArr2[2]) {
                    break;
                }
                canvas2.drawLine(f7, 0.0f, f7, fArr2[3], touchOverlay.ring);
                f7 += f6;
                canvas2 = canvas;
            }
            float f8 = f6;
            while (true) {
                float[] fArr3 = touchOverlay.shown;
                if (f8 >= fArr3[3]) {
                    break;
                }
                canvas.drawLine(0.0f, f8, fArr3[2], f8, touchOverlay.ring);
                f8 += f6;
            }
            canvas2 = canvas;
        } else {
            float f9 = touchOverlay.focus;
            if (f9 > 0.0f) {
                canvas2.drawColor(alpha(SHAPE_BUTTON, f9 * 0.34f));
            }
            if (touchOverlay.windowWidth > 0.0f && touchOverlay.windowHeight > 0.0f) {
                canvas2.scale(touchOverlay.getWidth() / touchOverlay.windowWidth, touchOverlay.getHeight() / touchOverlay.windowHeight);
            }
        }
        float f10 = touchOverlay.shown[SHAPE_BUTTON];
        float sin = (((float) Math.sin(System.nanoTime() / 1.8E8d)) * 0.25f) + 0.75f;
        float f11 = 1.0f - (touchOverlay.focus * 0.6f);
        int i4 = SHAPE_BUTTON;
        while (i4 < i2) {
            int i5 = i3;
            while (i5 < touchOverlay.drawn.size()) {
                Anim anim = touchOverlay.drawn.get(i5);
                int i6 = anim.shape;
                float f12 = f;
                if ((i6 == i2 ? i3 : i6 == SHAPE_DRAG ? 2 : 1) != i4) {
                    i = i3;
                } else {
                    float f13 = anim.show;
                    float f14 = (anim.pressed ? f2 : f11) * f13;
                    if (i6 == 0) {
                        i = SHAPE_BUTTON;
                        touchOverlay.drawButton(canvas2, anim, f10, f14, sin);
                    } else if (i6 != 1) {
                        if (i6 == 2) {
                            float f15 = anim.r * ((anim.press * 0.08f) + 0.92f);
                            float min = Math.min(f2, f10 + 0.35f) * f14;
                            touchOverlay.fill.setColor(alpha(16777215, 0.92f * min));
                            canvas2.drawCircle(anim.x, anim.y, f15, touchOverlay.fill);
                            touchOverlay.ring.setStrokeWidth(anim.r * FOCUS_TIME);
                            touchOverlay.ring.setColor(alpha(SHAPE_BUTTON, min));
                            canvas2.drawCircle(anim.x, anim.y, f15, touchOverlay.ring);
                        } else if (i6 == i2) {
                            touchOverlay.fill.setColor(alpha(2170662, f13 * 0.93f));
                            RectF rectF2 = touchOverlay.rect;
                            float f16 = anim.x;
                            float f17 = anim.r;
                            float f18 = anim.y;
                            rectF2.set(f16 - f17, f18 - (f17 * 0.5f), f16 + f17, f18 + (f17 * 0.5f));
                            RectF rectF3 = touchOverlay.rect;
                            float f19 = anim.r;
                            canvas2.drawRoundRect(rectF3, f19 * 0.1f, f19 * 0.1f, touchOverlay.fill);
                            touchOverlay.text.setColor(alpha(-1, anim.show));
                            touchOverlay.text.setTextSize((anim.r * f12) / 200.0f);
                            canvas2.drawText(Tr.t(Tr.CONTROLLER_TRAY), anim.x, touchOverlay.rect.top + ((anim.r * f12) / 200.0f), touchOverlay.text);
                        } else if (i6 == 4) {
                            touchOverlay.drawPrompt(canvas2, anim, f10, f14);
                        } else if (i6 == SHAPE_DRAG) {
                            touchOverlay.drawDrag(canvas2, anim);
                        }
                        i = SHAPE_BUTTON;
                    } else {
                        float f20 = (f13 * 0.1f) + 0.9f;
                        float min2 = Math.min(f2, f10 + 0.35f) * f14;
                        Paint paint = touchOverlay.fill;
                        i = SHAPE_BUTTON;
                        paint.setColor(alpha(SHAPE_BUTTON, 0.2f * min2));
                        canvas2.drawCircle(anim.x, anim.y, anim.r * f20, touchOverlay.fill);
                        touchOverlay.ring.setStrokeWidth(anim.r * 0.05f);
                        Paint paint2 = touchOverlay.ring;
                        boolean z2 = anim.highlighted;
                        paint2.setColor(alpha(z2 ? AMBER : SHAPE_BUTTON, (z2 ? sin : 0.9f) * min2));
                        canvas2.drawCircle(anim.x, anim.y, anim.r * f20, touchOverlay.ring);
                    }
                }
                i5++;
                touchOverlay = this;
                canvas2 = canvas;
                i3 = i;
                f = f12;
                f2 = 1.0f;
                i2 = 3;
            }
            i4++;
            touchOverlay = this;
            canvas2 = canvas;
            f2 = 1.0f;
            i2 = 3;
        }
        canvas.restore();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        char c;
        float f;
        boolean z = this.editor;
        int i = SHAPE_BUTTON;
        if (z) {
            float[] fArr = this.shown;
            if (fArr[2] > 0.0f) {
                char c2 = 3;
                if (fArr[3] > 0.0f) {
                    TouchPreviewTransform touchPreviewTransform = this.previewTransform;
                    float width = getWidth();
                    float height = getHeight();
                    float[] fArr2 = this.shown;
                    if (!touchPreviewTransform.fit(width, height, fArr2[2], fArr2[3], dp(12.0f))) {
                        return false;
                    }
                    if (motionEvent.getActionMasked() != 0) {
                        int findPointerIndex = motionEvent.findPointerIndex(this.dragPointer);
                        if (motionEvent.getActionMasked() == 2 && findPointerIndex >= 0 && this.selectedIcon >= 0) {
                            this.selectedX = Math.max(0.0f, Math.min(1.0f, (this.previewTransform.sourceX(motionEvent.getX(findPointerIndex)) - this.offsetX) / this.shown[2]));
                            this.selectedY = Math.max(0.0f, Math.min(1.0f, (this.previewTransform.sourceY(motionEvent.getY(findPointerIndex)) - this.offsetY) / this.shown[3]));
                            configureSelected(false);
                        }
                        if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3 || (motionEvent.getActionMasked() == DRAG_STICK_L_X && motionEvent.getPointerId(motionEvent.getActionIndex()) == this.dragPointer)) {
                            configureSelected(true);
                            this.dragPointer = -1;
                        }
                        return true;
                    }
                    this.dragPointer = motionEvent.getPointerId(SHAPE_BUTTON);
                    float sourceX = this.previewTransform.sourceX(motionEvent.getX());
                    float sourceY = this.previewTransform.sourceY(motionEvent.getY());
                    float f2 = Float.MAX_VALUE;
                    int i2 = -1;
                    while (i < this.shownCount) {
                        int i3 = i * STRIDE;
                        int i4 = i3 + 4;
                        if (((int) this.shown[i3 + DRAG_STICK_R_X]) == 2 || !this.previewTransform.contains(motionEvent.getX(), motionEvent.getY())) {
                            c = c2;
                            f = sourceY;
                        } else {
                            float[] fArr3 = this.shown;
                            c = c2;
                            f = sourceY;
                            float hypot = (float) Math.hypot(sourceX - fArr3[i4], sourceY - fArr3[i3 + SHAPE_DRAG]);
                            if (hypot <= this.shown[i3 + DRAG_STICK_L_X] * 1.3f && hypot < f2) {
                                f2 = hypot;
                                i2 = i4;
                            }
                        }
                        i++;
                        c2 = c;
                        sourceY = f;
                    }
                    char c3 = c2;
                    float f3 = sourceY;
                    int i5 = i2 < 0 ? -1 : (int) this.shown[i2 + 3];
                    this.selectedIcon = i5;
                    if (i5 >= 0) {
                        float[] fArr4 = this.shown;
                        float f4 = fArr4[i2];
                        this.selectedX = f4 / fArr4[2];
                        float f5 = fArr4[i2 + 1];
                        this.selectedY = f5 / fArr4[c3];
                        this.offsetX = sourceX - f4;
                        this.offsetY = f3 - f5;
                        this.selectedScale = this.layouts.getFloat(this.previewContext + ":" + this.selectedIcon + ":size", 1.0f);
                    }
                    Runnable runnable = this.selectionChanged;
                    if (runnable != null) {
                        runnable.run();
                    }
                    invalidate();
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x01ae  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x01e5 A[LOOP:1: B:20:0x01e1->B:22:0x01e5, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x01b0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    void showEditor() {
        GtaFrontend.OptionRow optionRow;
        int i;
        int i2;
        this.editorOpen = true;
        GTAVNativeActivity.nativeTouchEditor(3, SHAPE_BUTTON, SHAPE_BUTTON, 0.0f, 0.0f, 0.0f);
        final TouchOverlay touchOverlay = new TouchOverlay(this.activity, true);
        final GTAVNativeActivity gTAVNativeActivity = (GTAVNativeActivity) this.activity;
        FrameLayout frameLayout = new FrameLayout(this.activity);
        frameLayout.addView(touchOverlay, new FrameLayout.LayoutParams(-1, -1));
        final LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        TextView title = GtaFrontend.title(this.activity, Tr.t(Tr.TOUCH_LAYOUT));
        title.setTextSize(26.0f);
        linearLayout.addView(title);
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(8.0f);
        linearLayout.addView(scrollView, layoutParams);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(dp(getResources().getConfiguration().screenWidthDp < 700 ? 270.0f : 330.0f), Math.round(getResources().getDisplayMetrics().heightPixels * 0.82f), 8388661);
        layoutParams2.setMargins(SHAPE_BUTTON, dp(16.0f), dp(24.0f), SHAPE_BUTTON);
        frameLayout.addView(linearLayout, layoutParams2);
        String[] strArr = new String[CONTEXTS.length];
        for (int i3 = SHAPE_BUTTON; i3 < CONTEXTS.length; i3++) {
            strArr[i3] = Tr.LAYOUTS[i3][Tr.LANGUAGE];
        }
        String[] strArr2 = {Tr.t(Tr.OFF_UPPER), Tr.t(Tr.ON_UPPER)};
        GtaFrontend.OptionRow optionRow2 = new GtaFrontend.OptionRow(this.activity, Tr.t(Tr.LAYOUT_UPPER), strArr, SHAPE_BUTTON);
        final GtaFrontend.Row row = new GtaFrontend.Row(this.activity, Tr.t(Tr.SELECT_CONTROL));
        final GtaFrontend.SliderRow sliderRow = new GtaFrontend.SliderRow(this.activity, Tr.t(Tr.SIZE), 0.33f);
        sliderRow.setEnabled(false);
        GtaFrontend.OptionRow optionRow3 = new GtaFrontend.OptionRow(this.activity, Tr.t(Tr.SHOW_MORE), strArr2, this.layouts.getBoolean("show_more", false) ? 1 : 0);
        GtaFrontend.OptionRow optionRow4 = new GtaFrontend.OptionRow(this.activity, Tr.t(Tr.STEERING), new String[]{Tr.t(Tr.STEERING_ANALOG), Tr.t(Tr.STEERING_BUTTONS)}, this.layouts.getBoolean("steering_buttons", false) ? 1 : 0);
        boolean gyroAvailable = gTAVNativeActivity.gyroAvailable();
        Activity activity = this.activity;
        String t = gyroAvailable ? Tr.t(Tr.GYRO_AIM) : Tr.t(Tr.GYRO_NONE);
        if (gyroAvailable) {
            optionRow = optionRow4;
            if (this.layouts.getBoolean("gyro_aim", false)) {
                i = 1;
                GtaFrontend.OptionRow optionRow5 = new GtaFrontend.OptionRow(activity, t, strArr2, i);
                optionRow5.setEnabled(gyroAvailable);
                final GtaFrontend.SliderRow sliderRow2 = new GtaFrontend.SliderRow(this.activity, Tr.f(Tr.GYRO_SENS, Integer.valueOf(Math.round(this.layouts.getFloat("gyro_sensitivity", 2.0f) * 100.0f))), (this.layouts.getFloat("gyro_sensitivity", 2.0f) - 0.25f) / 7.75f);
                sliderRow2.setEnabled(optionRow5.index() != 1);
                GtaFrontend.Row row2 = new GtaFrontend.Row(this.activity, Tr.t(Tr.RESET_LAYOUT));
                GtaFrontend.Row[] rowArr = {optionRow2, row, sliderRow, optionRow3, optionRow, optionRow5, sliderRow2, row2};
                GtaFrontend.selectable(rowArr);
                i2 = SHAPE_BUTTON;
                while (i2 < DRAG_STICK_R_X) {
                    GtaFrontend.Row row3 = rowArr[i2];
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.bottomMargin = dp(2.0f);
                    linearLayout2.addView(row3, layoutParams3);
                    i2++;
                    rowArr = rowArr;
                }
                optionRow2.setSelectedRow(true);
                View description = GtaFrontend.description(this.activity, Tr.t(Tr.GUIDANCE) + "\n\n" + Tr.t(Tr.SAVED_AUTO));
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams4.topMargin = dp(8.0f);
                linearLayout2.addView(description, layoutParams4);
                final Runnable runnable = new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.1
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        GTAVNativeActivity.nativeTouchEditor(2, touchOverlay.previewContext, TouchOverlay.SHAPE_BUTTON, 0.0f, 0.0f, 0.0f);
                        SharedPreferences.Editor edit = this.this$0.layouts.edit();
                        for (String str : this.this$0.layouts.getAll().keySet()) {
                            if (str.startsWith(touchOverlay.previewContext + ":")) {
                                edit.remove(str);
                            }
                        }
                        edit.apply();
                        touchOverlay.selectedIcon = -1;
                        touchOverlay.selectionChanged.run();
                    }
                };
                LinearLayout pillBar = GtaFrontend.pillBar(this.activity);
                GtaFrontend.addPill(pillBar, new View[]{GtaFrontend.pill(this.activity, "Y", Tr.t(Tr.LAYOUT_UPPER), new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.2
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        LinearLayout linearLayout3 = linearLayout;
                        linearLayout3.setVisibility(linearLayout3.getVisibility() == 0 ? TouchOverlay.DRAG_STICK_R_X : TouchOverlay.SHAPE_BUTTON);
                    }
                })}[SHAPE_BUTTON]);
                GtaFrontend.addPill(pillBar, GtaFrontend.pill(this.activity, "X", Tr.t(Tr.RESET_LAYOUT), runnable));
                GtaFrontend.addPill(pillBar, GtaFrontend.pill(this.activity, "B", Tr.t(Tr.DONE), new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.3
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        r2[TouchOverlay.SHAPE_BUTTON].dismiss();
                    }
                }));
                FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(-2, -2, 49);
                layoutParams5.topMargin = dp(16.0f);
                frameLayout.addView(pillBar, layoutParams5);
                touchOverlay.selectionChanged = new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.4
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        String t2;
                        boolean z = touchOverlay.selectedIcon >= 0;
                        sliderRow.setEnabled(z);
                        sliderRow.setFraction((touchOverlay.selectedScale - 0.6f) / 1.2f);
                        TextView textView = row.label;
                        if (z) {
                            TouchOverlay touchOverlay2 = touchOverlay;
                            t2 = touchOverlay2.controlName(touchOverlay2.selectedIcon);
                        } else {
                            t2 = Tr.t(Tr.SELECT_CONTROL);
                        }
                        textView.setText(t2);
                        sliderRow.label.setText(z ? Tr.f(Tr.SIZE_PCT, Integer.valueOf(Math.round(touchOverlay.selectedScale * 100.0f))) : Tr.t(Tr.SIZE));
                    }
                };
                optionRow2.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.5
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
                    public void changed(int i4) {
                        touchOverlay.configureSelected(true);
                        touchOverlay.previewContext = TouchOverlay.CONTEXTS[i4];
                        touchOverlay.selectedIcon = -1;
                        touchOverlay.shownCount = TouchOverlay.SHAPE_BUTTON;
                        touchOverlay.selectionChanged.run();
                    }
                };
                sliderRow.listener = new GtaFrontend.SliderRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.6
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GtaFrontend.SliderRow.Listener
                    public void changed(float f, boolean z) {
                        if (touchOverlay.selectedIcon < 0) {
                            return;
                        }
                        touchOverlay.selectedScale = (Math.round(f * 120.0f) / 100.0f) + 0.6f;
                        touchOverlay.configureSelected(z);
                        sliderRow.label.setText(Tr.f(Tr.SIZE_PCT, Integer.valueOf(Math.round(touchOverlay.selectedScale * 100.0f))));
                    }
                };
                optionRow3.listener = new GtaFrontend.OptionRow.Listener() { // from class: com.thegwchr.fuzzy.TouchOverlay.7
                    @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
                    public void changed(int i4) {
                        TouchOverlay.this.layouts.edit().putBoolean("show_more", i4 == 1).apply();
                        GTAVNativeActivity.nativeTouchEditor(TouchOverlay.DRAG_STICK_L_X, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, i4, 0.0f, 0.0f);
                    }
                };
                optionRow.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.8
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
                    public void changed(int i4) {
                        this.this$0.layouts.edit().putBoolean("steering_buttons", i4 == 1).apply();
                        GTAVNativeActivity.nativeTouchEditor(TouchOverlay.DRAG_STICK_L_Y, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, i4, 0.0f, 0.0f);
                        touchOverlay.selectedIcon = -1;
                        touchOverlay.selectionChanged.run();
                    }
                };
                optionRow5.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.9
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
                    public void changed(int i4) {
                        this.this$0.layouts.edit().putBoolean("gyro_aim", i4 == 1 ? true : TouchOverlay.SHAPE_BUTTON).apply();
                        sliderRow2.setEnabled(i4 == 1);
                        gTAVNativeActivity.refreshGyro();
                    }
                };
                sliderRow2.listener = new GtaFrontend.SliderRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.10
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GtaFrontend.SliderRow.Listener
                    public void changed(float f, boolean z) {
                        float round = (Math.round((f * 7.75f) * 100.0f) / 100.0f) + 0.25f;
                        this.this$0.layouts.edit().putFloat("gyro_sensitivity", round).apply();
                        sliderRow2.label.setText(Tr.f(Tr.GYRO_SENS, Integer.valueOf(Math.round(round * 100.0f))));
                        if (z) {
                            gTAVNativeActivity.refreshGyro();
                        }
                    }
                };
                row2.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.11
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        runnable.run();
                    }
                });
                Dialog screen = GtaFrontend.screen(this.activity, frameLayout, -16777216);
                final Dialog[] dialogArr = {screen};
                this.editorDialog = screen;
                screen.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.12
                    final /* synthetic */ TouchOverlay this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // android.content.DialogInterface.OnDismissListener
                    public void onDismiss(DialogInterface dialogInterface) {
                        touchOverlay.configureSelected(true);
                        touchOverlay.stop();
                        GTAVNativeActivity.nativeTouchEditor(4, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, 0.0f, 0.0f, 0.0f);
                        this.this$0.editorOpen = false;
                        this.this$0.editorDialog = null;
                    }
                });
                dialogArr[SHAPE_BUTTON].show();
            }
        } else {
            optionRow = optionRow4;
        }
        i = SHAPE_BUTTON;
        GtaFrontend.OptionRow optionRow52 = new GtaFrontend.OptionRow(activity, t, strArr2, i);
        optionRow52.setEnabled(gyroAvailable);
        final GtaFrontend.SliderRow sliderRow22 = new GtaFrontend.SliderRow(this.activity, Tr.f(Tr.GYRO_SENS, Integer.valueOf(Math.round(this.layouts.getFloat("gyro_sensitivity", 2.0f) * 100.0f))), (this.layouts.getFloat("gyro_sensitivity", 2.0f) - 0.25f) / 7.75f);
        sliderRow22.setEnabled(optionRow52.index() != 1);
        GtaFrontend.Row row22 = new GtaFrontend.Row(this.activity, Tr.t(Tr.RESET_LAYOUT));
        GtaFrontend.Row[] rowArr2 = {optionRow2, row, sliderRow, optionRow3, optionRow, optionRow52, sliderRow22, row22};
        GtaFrontend.selectable(rowArr2);
        i2 = SHAPE_BUTTON;
        while (i2 < DRAG_STICK_R_X) {
        }
        optionRow2.setSelectedRow(true);
        View description2 = GtaFrontend.description(this.activity, Tr.t(Tr.GUIDANCE) + "\n\n" + Tr.t(Tr.SAVED_AUTO));
        LinearLayout.LayoutParams layoutParams42 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams42.topMargin = dp(8.0f);
        linearLayout2.addView(description2, layoutParams42);
        final Runnable runnable2 = new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.1
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                GTAVNativeActivity.nativeTouchEditor(2, touchOverlay.previewContext, TouchOverlay.SHAPE_BUTTON, 0.0f, 0.0f, 0.0f);
                SharedPreferences.Editor edit = this.this$0.layouts.edit();
                for (String str : this.this$0.layouts.getAll().keySet()) {
                    if (str.startsWith(touchOverlay.previewContext + ":")) {
                        edit.remove(str);
                    }
                }
                edit.apply();
                touchOverlay.selectedIcon = -1;
                touchOverlay.selectionChanged.run();
            }
        };
        LinearLayout pillBar2 = GtaFrontend.pillBar(this.activity);
        GtaFrontend.addPill(pillBar2, new View[]{GtaFrontend.pill(this.activity, "Y", Tr.t(Tr.LAYOUT_UPPER), new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.2
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                LinearLayout linearLayout3 = linearLayout;
                linearLayout3.setVisibility(linearLayout3.getVisibility() == 0 ? TouchOverlay.DRAG_STICK_R_X : TouchOverlay.SHAPE_BUTTON);
            }
        })}[SHAPE_BUTTON]);
        GtaFrontend.addPill(pillBar2, GtaFrontend.pill(this.activity, "X", Tr.t(Tr.RESET_LAYOUT), runnable2));
        GtaFrontend.addPill(pillBar2, GtaFrontend.pill(this.activity, "B", Tr.t(Tr.DONE), new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.3
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                dialogArr[TouchOverlay.SHAPE_BUTTON].dismiss();
            }
        }));
        FrameLayout.LayoutParams layoutParams52 = new FrameLayout.LayoutParams(-2, -2, 49);
        layoutParams52.topMargin = dp(16.0f);
        frameLayout.addView(pillBar2, layoutParams52);
        touchOverlay.selectionChanged = new Runnable(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.4
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                String t2;
                boolean z = touchOverlay.selectedIcon >= 0;
                sliderRow.setEnabled(z);
                sliderRow.setFraction((touchOverlay.selectedScale - 0.6f) / 1.2f);
                TextView textView = row.label;
                if (z) {
                    TouchOverlay touchOverlay2 = touchOverlay;
                    t2 = touchOverlay2.controlName(touchOverlay2.selectedIcon);
                } else {
                    t2 = Tr.t(Tr.SELECT_CONTROL);
                }
                textView.setText(t2);
                sliderRow.label.setText(z ? Tr.f(Tr.SIZE_PCT, Integer.valueOf(Math.round(touchOverlay.selectedScale * 100.0f))) : Tr.t(Tr.SIZE));
            }
        };
        optionRow2.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.5
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i4) {
                touchOverlay.configureSelected(true);
                touchOverlay.previewContext = TouchOverlay.CONTEXTS[i4];
                touchOverlay.selectedIcon = -1;
                touchOverlay.shownCount = TouchOverlay.SHAPE_BUTTON;
                touchOverlay.selectionChanged.run();
            }
        };
        sliderRow.listener = new GtaFrontend.SliderRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.6
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.SliderRow.Listener
            public void changed(float f, boolean z) {
                if (touchOverlay.selectedIcon < 0) {
                    return;
                }
                touchOverlay.selectedScale = (Math.round(f * 120.0f) / 100.0f) + 0.6f;
                touchOverlay.configureSelected(z);
                sliderRow.label.setText(Tr.f(Tr.SIZE_PCT, Integer.valueOf(Math.round(touchOverlay.selectedScale * 100.0f))));
            }
        };
        optionRow3.listener = new GtaFrontend.OptionRow.Listener() { // from class: com.thegwchr.fuzzy.TouchOverlay.7
            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i4) {
                TouchOverlay.this.layouts.edit().putBoolean("show_more", i4 == 1).apply();
                GTAVNativeActivity.nativeTouchEditor(TouchOverlay.DRAG_STICK_L_X, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, i4, 0.0f, 0.0f);
            }
        };
        optionRow.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.8
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i4) {
                this.this$0.layouts.edit().putBoolean("steering_buttons", i4 == 1).apply();
                GTAVNativeActivity.nativeTouchEditor(TouchOverlay.DRAG_STICK_L_Y, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, i4, 0.0f, 0.0f);
                touchOverlay.selectedIcon = -1;
                touchOverlay.selectionChanged.run();
            }
        };
        optionRow52.listener = new GtaFrontend.OptionRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.9
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.OptionRow.Listener
            public void changed(int i4) {
                this.this$0.layouts.edit().putBoolean("gyro_aim", i4 == 1 ? true : TouchOverlay.SHAPE_BUTTON).apply();
                sliderRow22.setEnabled(i4 == 1);
                gTAVNativeActivity.refreshGyro();
            }
        };
        sliderRow22.listener = new GtaFrontend.SliderRow.Listener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.10
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GtaFrontend.SliderRow.Listener
            public void changed(float f, boolean z) {
                float round = (Math.round((f * 7.75f) * 100.0f) / 100.0f) + 0.25f;
                this.this$0.layouts.edit().putFloat("gyro_sensitivity", round).apply();
                sliderRow22.label.setText(Tr.f(Tr.GYRO_SENS, Integer.valueOf(Math.round(round * 100.0f))));
                if (z) {
                    gTAVNativeActivity.refreshGyro();
                }
            }
        };
        row22.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.11
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable2.run();
            }
        });
        Dialog screen2 = GtaFrontend.screen(this.activity, frameLayout, -16777216);
        final Dialog[] dialogArr2 = {screen2};
        this.editorDialog = screen2;
        screen2.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.TouchOverlay.12
            final /* synthetic */ TouchOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                touchOverlay.configureSelected(true);
                touchOverlay.stop();
                GTAVNativeActivity.nativeTouchEditor(4, TouchOverlay.SHAPE_BUTTON, TouchOverlay.SHAPE_BUTTON, 0.0f, 0.0f, 0.0f);
                this.this$0.editorOpen = false;
                this.this$0.editorDialog = null;
            }
        });
        dialogArr2[SHAPE_BUTTON].show();
    }

    void start() {
        if (this.running || !this.attached) {
            return;
        }
        this.running = true;
        Choreographer.getInstance().postFrameCallback(this);
    }

    void stop() {
        if (this.running) {
            this.running = false;
            Choreographer.getInstance().removeFrameCallback(this);
        }
    }

    private TouchOverlay(Activity activity, boolean z) {
        super(activity);
        int i;
        this.icons = new Bitmap[ICONS.length];
        this.read = new float[724];
        this.shown = new float[724];
        this.previewContext = 1;
        this.selectedIcon = -1;
        this.selectedScale = 1.0f;
        this.dragPointer = -1;
        this.hintLabels = new String[]{"", "", ""};
        this.promptLabels = new String[MAX_PROMPTS];
        this.hintRevision = -1.0f;
        this.previewTransform = new TouchPreviewTransform();
        this.fill = new Paint(1);
        this.ring = new Paint(1);
        this.image = new Paint(3);
        this.text = new Paint(1);
        this.rect = new RectF();
        this.chevron = new Path();
        this.inkIcon = new PorterDuffColorFilter(INK, PorterDuff.Mode.SRC_IN);
        this.anims = new SparseArray<>();
        this.drawn = new ArrayList<>();
        this.activity = activity;
        this.editor = z;
        int i2 = SHAPE_BUTTON;
        SharedPreferences sharedPreferences = activity.getSharedPreferences("touch_layouts_v1", SHAPE_BUTTON);
        this.layouts = sharedPreferences;
        if (!z) {
            if (sharedPreferences.getInt("layout_generation", 1) < 2) {
                SharedPreferences.Editor edit = sharedPreferences.edit();
                for (String str : sharedPreferences.getAll().keySet()) {
                    if (str.matches("\\d+:\\d+:.*")) {
                        edit.remove(str);
                    }
                }
                edit.putInt("layout_generation", 2).apply();
            }
            GTAVNativeActivity.nativeTouchEditor(DRAG_STICK_L_X, SHAPE_BUTTON, SHAPE_BUTTON, this.layouts.getBoolean("show_more", false) ? 1.0f : SHAPE_BUTTON, 0.0f, 0.0f);
            GTAVNativeActivity.nativeTouchEditor(DRAG_STICK_L_Y, SHAPE_BUTTON, SHAPE_BUTTON, this.layouts.getBoolean("steering_buttons", false) ? 1.0f : SHAPE_BUTTON, 0.0f, 0.0f);
            for (int i3 = 1; i3 < 18; i3++) {
                if (i3 != DRAG_STICK_L_X) {
                    int i4 = SHAPE_BUTTON;
                    while (i4 < ICONS.length) {
                        String str2 = i3 + ":" + i4 + ":";
                        if (this.layouts.contains(str2 + "x")) {
                            i = i4;
                            GTAVNativeActivity.nativeTouchEditor(1, i3, i, this.layouts.getFloat(str2 + "x", 0.5f), this.layouts.getFloat(str2 + "y", 0.5f), this.layouts.getFloat(str2 + "size", 1.0f));
                        } else {
                            i = i4;
                        }
                        i4 = i + 1;
                    }
                }
            }
        }
        this.fill.setStyle(Paint.Style.FILL);
        this.ring.setStyle(Paint.Style.STROKE);
        this.text.setTypeface(GameUiFont.get(activity));
        this.text.setTextAlign(Paint.Align.CENTER);
        while (true) {
            String[] strArr = ICONS;
            if (i2 >= strArr.length) {
                if (z) {
                    return;
                }
                sendGlyphs();
                return;
            }
            if (strArr[i2] != null) {
                try {
                    InputStream open = activity.getAssets().open("touch/" + strArr[i2] + ".png");
                    try {
                        this.icons[i2] = BitmapFactory.decodeStream(open);
                        if (open != null) {
                            open.close();
                        }
                    } catch (Throwable th) {
                        if (open != null) {
                            try {
                                open.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                        }
                        throw th;
                    }
                } catch (Exception e) {
                    GTAVNativeActivity.logStatus("GTAVTouch", "touch icon " + ICONS[i2] + " missing: " + e);
                }
            }
            i2++;
        }
    }
}
