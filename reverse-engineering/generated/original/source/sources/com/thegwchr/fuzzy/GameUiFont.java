package com.thegwchr.fuzzy;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontFamily;
import android.util.Log;
import java.io.IOException;

/* loaded from: classes.dex */
final class GameUiFont {
    private static Typeface face;

    private GameUiFont() {
    }

    static synchronized Typeface get(Context context) {
        Typeface typeface;
        synchronized (GameUiFont.class) {
            if (face == null) {
                try {
                    face = new Typeface.CustomFallbackBuilder(new FontFamily.Builder(new Font.Builder(context.getAssets(), "hud/chalet.otf").build()).build()).setSystemFallback("sans-serif").build();
                } catch (IOException | RuntimeException e) {
                    Log.w("GTAVAndroid", "Chalet UI font unavailable", e);
                    face = Typeface.DEFAULT;
                }
            }
            typeface = face;
        }
        return typeface;
    }
}
