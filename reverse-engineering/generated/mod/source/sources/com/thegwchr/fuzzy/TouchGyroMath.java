package com.thegwchr.fuzzy;

/* loaded from: classes.dex */
final class TouchGyroMath {
    static final float DEFAULT_SENSITIVITY = 2.0f;
    static final float MAX_SENSITIVITY = 8.0f;

    static final class Filter {
        private float headingRate;
        private boolean initialized;
        private float pitchRate;

        Filter() {
        }

        void reset() {
            this.initialized = false;
            this.pitchRate = 0.0f;
            this.headingRate = 0.0f;
        }

        void smooth(float[] fArr, float f) {
            float f2 = fArr[0] / f;
            float f3 = fArr[1] / f;
            if (this.initialized) {
                float f4 = (float) (-Math.expm1((-f) / (0.008f / ((((float) Math.sqrt((f2 * f2) + (f3 * f3))) * 15.0f) + 1.0f))));
                float f5 = this.headingRate;
                this.headingRate = f5 + ((f2 - f5) * f4);
                float f6 = this.pitchRate;
                this.pitchRate = f6 + (f4 * (f3 - f6));
            } else {
                this.headingRate = f2;
                this.pitchRate = f3;
                this.initialized = true;
            }
            fArr[0] = this.headingRate * f;
            fArr[1] = this.pitchRate * f;
        }
    }

    TouchGyroMath() {
    }

    static boolean integrate(int i, float f, float f2, float f3, float f4, float f5, float f6, boolean z, float f7, float f8, float[] fArr) {
        float f9;
        float f10;
        fArr[1] = 0.0f;
        fArr[0] = 0.0f;
        if (f7 <= 0.0f || f7 > 0.1f || !Float.isFinite(f) || !Float.isFinite(f2) || !Float.isFinite(f3)) {
            return false;
        }
        if (i == 1) {
            f9 = -f;
            f10 = f2;
        } else if (i == 2) {
            f10 = -f;
            f9 = -f2;
        } else if (i != 3) {
            f10 = f;
            f9 = f2;
        } else {
            f10 = -f2;
            f9 = f;
        }
        float sqrt = (float) Math.sqrt((f4 * f4) + (f5 * f5) + (f6 * f6));
        if (z && Float.isFinite(sqrt) && sqrt > 1.0f) {
            f9 = (((f * f4) + (f2 * f5)) + (f3 * f6)) / sqrt;
        }
        float max = Float.isFinite(f8) ? Math.max(0.25f, Math.min(MAX_SENSITIVITY, f8)) : DEFAULT_SENSITIVITY;
        fArr[0] = f9 * f7 * max;
        fArr[1] = (-f10) * f7 * max;
        return true;
    }
}
