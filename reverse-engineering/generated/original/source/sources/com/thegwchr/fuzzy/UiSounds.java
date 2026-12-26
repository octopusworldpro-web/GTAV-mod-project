package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.AudioAttributes;
import android.media.SoundPool;
import android.os.SystemClock;

/* loaded from: classes.dex */
final class UiSounds {
    private static int accept;
    private static int back;
    private static long lastMove;
    private static int move;
    private static SoundPool pool;

    private UiSounds() {
    }

    static void accept() {
        play(accept);
    }

    static void back() {
        play(back);
    }

    static synchronized void init(Context context) {
        synchronized (UiSounds.class) {
            if (pool != null) {
                return;
            }
            pool = new SoundPool.Builder().setMaxStreams(4).setAudioAttributes(new AudioAttributes.Builder().setUsage(14).setContentType(4).build()).build();
            Context applicationContext = context.getApplicationContext();
            move = load(applicationContext, "ui/select_choose.wav");
            accept = load(applicationContext, "ui/select_choose_accept.wav");
            back = load(applicationContext, "ui/select_choose_back-or-decline.wav");
        }
    }

    private static int load(Context context, String str) {
        try {
            AssetFileDescriptor openFd = context.getAssets().openFd(str);
            try {
                int load = pool.load(openFd, 1);
                if (openFd != null) {
                    openFd.close();
                }
                return load;
            } finally {
            }
        } catch (Exception unused) {
            return 0;
        }
    }

    static void move() {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - lastMove < 35) {
            return;
        }
        lastMove = uptimeMillis;
        play(move);
    }

    private static void play(int i) {
        SoundPool soundPool = pool;
        if (soundPool == null || i == 0) {
            return;
        }
        soundPool.play(i, 0.8f, 0.8f, 1, 0, 1.0f);
    }
}
