package com.thegwchr.fuzzy;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;
import android.view.View;
import android.widget.TextView;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
final class Avatars {
    private static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(8388608) { // from class: com.thegwchr.fuzzy.Avatars.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private static final ExecutorService LOADER = Executors.newFixedThreadPool(2);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final int R_TAG = 2131693313;

    private Avatars() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void apply(View view, Bitmap bitmap, boolean z) {
        if (z) {
            int min = Math.min(bitmap.getWidth(), bitmap.getHeight());
            Bitmap createBitmap = Bitmap.createBitmap(min, min, Bitmap.Config.ARGB_8888);
            Paint paint = new Paint(1);
            Shader.TileMode tileMode = Shader.TileMode.CLAMP;
            paint.setShader(new BitmapShader(bitmap, tileMode, tileMode));
            float f = min / 2.0f;
            new Canvas(createBitmap).drawCircle(f, f, f, paint);
            bitmap = createBitmap;
        }
        view.setBackground(new BitmapDrawable(view.getResources(), bitmap));
        if (view instanceof TextView) {
            ((TextView) view).setText("");
        }
    }

    static void load(final GwscClient gwscClient, final String str, final View view, final boolean z) {
        if (str == null || str.isEmpty() || "null".equals(str)) {
            return;
        }
        view.setTag(R_TAG, str);
        Bitmap bitmap = CACHE.get(str);
        if (bitmap != null) {
            apply(view, bitmap, z);
        } else {
            LOADER.execute(new Runnable() { // from class: com.thegwchr.fuzzy.Avatars.2
                @Override // java.lang.Runnable
                public void run() {
                    Bitmap bitmap2 = null;
                    try {
                        HttpURLConnection open = GwscClient.this.open(str);
                        open.setConnectTimeout(5000);
                        open.setReadTimeout(10000);
                        if (open.getResponseCode() == 200) {
                            InputStream inputStream = open.getInputStream();
                            try {
                                bitmap2 = BitmapFactory.decodeStream(inputStream);
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                            } finally {
                            }
                        }
                    } catch (Exception unused) {
                    }
                    final Bitmap bitmap3 = bitmap2;
                    if (bitmap3 == null) {
                        return;
                    }
                    Avatars.CACHE.put(str, bitmap3);
                    Handler handler = Avatars.MAIN;
                    final String str2 = str;
                    final View view2 = view;
                    final boolean z2 = z;
                    handler.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.Avatars.2.1
                        final /* synthetic */ AnonymousClass2 this$0;

                        {
                            this.this$0 = this;
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            if (str2.equals(view2.getTag(Avatars.R_TAG))) {
                                Avatars.apply(view2, bitmap3, z2);
                            }
                        }
                    });
                }
            });
        }
    }
}
