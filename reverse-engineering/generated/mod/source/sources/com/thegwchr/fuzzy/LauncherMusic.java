package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

/* loaded from: classes.dex */
final class LauncherMusic {
    private static final String ASSET = "ui/snd0_bgm.mp3";
    private static final long FADE_IN_MS = 1200;
    private static final long FADE_OUT_MS = 600;
    private static final long GAP_MS = 400;
    private static final long TAIL_MS = 2500;
    private static final long TICK_MS = 40;
    private static final float VOLUME = 0.55f;
    private static float fadeFrom;
    private static long fadeMs;
    private static long fadeStart;
    private static float fadeTo;
    private static float level;
    private static boolean missing;
    private static MediaPlayer player;
    private static long runStart;
    private static boolean wanted;
    private static final Handler handler = new Handler(Looper.getMainLooper());
    private static final Runnable tick = new Runnable() { // from class: com.thegwchr.fuzzy.LauncherMusic.3
        @Override // java.lang.Runnable
        public void run() {
            float f;
            if (LauncherMusic.player == null) {
                return;
            }
            long uptimeMillis = SystemClock.uptimeMillis();
            float min = LauncherMusic.fadeMs <= 0 ? 1.0f : Math.min(1.0f, (uptimeMillis - LauncherMusic.fadeStart) / LauncherMusic.fadeMs);
            float unused = LauncherMusic.level = LauncherMusic.fadeFrom + ((LauncherMusic.fadeTo - LauncherMusic.fadeFrom) * min);
            try {
                f = Math.min(1.0f, (uptimeMillis - LauncherMusic.runStart) / 1200.0f);
                try {
                    int duration = LauncherMusic.player.getDuration();
                    int currentPosition = LauncherMusic.player.getCurrentPosition();
                    if (duration > 5000) {
                        float f2 = (duration - currentPosition) / 2500.0f;
                        if (f2 < 1.0f) {
                            f = Math.min(f, Math.max(0.0f, f2));
                        }
                    }
                } catch (IllegalStateException unused2) {
                }
            } catch (IllegalStateException unused3) {
                f = 1.0f;
            }
            float f3 = LauncherMusic.level * LauncherMusic.VOLUME * f * f;
            LauncherMusic.player.setVolume(f3, f3);
            if (LauncherMusic.wanted || min < 1.0f) {
                LauncherMusic.handler.postDelayed(this, LauncherMusic.TICK_MS);
            } else if (LauncherMusic.player.isPlaying()) {
                LauncherMusic.player.pause();
            }
        }
    };

    private LauncherMusic() {
    }

    private static void fade(float f, long j) {
        fadeFrom = level;
        fadeTo = f;
        fadeMs = j;
        fadeStart = SystemClock.uptimeMillis();
        Handler handler2 = handler;
        Runnable runnable = tick;
        handler2.removeCallbacks(runnable);
        handler2.post(runnable);
    }

    static void pause() {
        if (player == null) {
            return;
        }
        wanted = false;
        fade(0.0f, FADE_OUT_MS);
    }

    static void play(Context context) {
        if (missing) {
            return;
        }
        if (player == null) {
            try {
                AssetFileDescriptor openFd = context.getApplicationContext().getAssets().openFd(ASSET);
                try {
                    MediaPlayer mediaPlayer = new MediaPlayer();
                    mediaPlayer.setAudioAttributes(new AudioAttributes.Builder().setUsage(14).setContentType(2).build());
                    mediaPlayer.setDataSource(openFd.getFileDescriptor(), openFd.getStartOffset(), openFd.getLength());
                    mediaPlayer.setLooping(false);
                    mediaPlayer.setVolume(0.0f, 0.0f);
                    mediaPlayer.prepare();
                    mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.thegwchr.fuzzy.LauncherMusic.1
                        @Override // android.media.MediaPlayer.OnCompletionListener
                        public void onCompletion(final MediaPlayer mediaPlayer2) {
                            LauncherMusic.handler.postDelayed(new Runnable(this) { // from class: com.thegwchr.fuzzy.LauncherMusic.1.1
                                final /* synthetic */ AnonymousClass1 this$0;

                                {
                                    this.this$0 = this;
                                }

                                @Override // java.lang.Runnable
                                public void run() {
                                    if (LauncherMusic.player == mediaPlayer2 && LauncherMusic.wanted) {
                                        mediaPlayer2.seekTo(0);
                                        long unused = LauncherMusic.runStart = SystemClock.uptimeMillis();
                                        mediaPlayer2.start();
                                    }
                                }
                            }, LauncherMusic.GAP_MS);
                        }
                    });
                    player = mediaPlayer;
                    runStart = SystemClock.uptimeMillis();
                    openFd.close();
                } finally {
                }
            } catch (Exception e) {
                missing = true;
                Log.i("GTAVLauncher", "launcher music unavailable: " + e);
                return;
            }
        }
        wanted = true;
        if (!player.isPlaying()) {
            player.start();
        }
        fade(1.0f, FADE_IN_MS);
    }

    static void release() {
        wanted = false;
        handler.removeCallbacksAndMessages(null);
        MediaPlayer mediaPlayer = player;
        if (mediaPlayer != null) {
            mediaPlayer.release();
        }
        player = null;
        level = 0.0f;
    }

    static void stop() {
        if (player == null) {
            return;
        }
        pause();
        handler.postDelayed(new Runnable() { // from class: com.thegwchr.fuzzy.LauncherMusic.2
            @Override // java.lang.Runnable
            public void run() {
                if (LauncherMusic.wanted) {
                    return;
                }
                LauncherMusic.release();
            }
        }, 680L);
    }
}
