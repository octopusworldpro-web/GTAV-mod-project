package com.thegwchr.fuzzy;

/* loaded from: classes.dex */
final class TouchPreviewTransform {
    float height;
    float left;
    float scale = 1.0f;
    float top;
    float width;

    TouchPreviewTransform() {
    }

    boolean contains(float f, float f2) {
        float f3 = this.left;
        if (f < f3) {
            return false;
        }
        float f4 = this.top;
        return f2 >= f4 && f <= f3 + this.width && f2 <= f4 + this.height;
    }

    boolean fit(float f, float f2, float f3, float f4, float f5) {
        if (f3 <= 0.0f || f4 <= 0.0f) {
            return false;
        }
        float f6 = f5 * 2.0f;
        if (f <= f6 || f2 <= f6) {
            return false;
        }
        float min = Math.min((f - f6) / f3, (f2 - f6) / f4);
        this.scale = min;
        float f7 = f3 * min;
        this.width = f7;
        float f8 = f4 * min;
        this.height = f8;
        this.left = (f - f7) * 0.5f;
        this.top = (f2 - f8) * 0.5f;
        return true;
    }

    float sourceX(float f) {
        return (f - this.left) / this.scale;
    }

    float sourceY(float f) {
        return (f - this.top) / this.scale;
    }
}
