package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES20;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;

/* loaded from: classes.dex */
final class NSAutoGpu {
    private static volatile boolean busy;

    private static boolean choose(EGLDisplay eGLDisplay, int[] iArr, EGLConfig[] eGLConfigArr, int[] iArr2) {
        return EGL14.eglChooseConfig(eGLDisplay, iArr, 0, eGLConfigArr, 0, 1, iArr2, 0);
    }

    static void done() {
        busy = false;
    }

    static String download(Context context, int i) {
        throw new IOException("Online GPU driver download disabled. Use Import Driver.");
    }

    static String fetch(String str, OutputStream outputStream, int i) {
        throw new IOException("Online GPU driver download disabled. Use Import Driver.");
    }

    static String folder(Context context) {
        String string = prefs(context).getString("ns_auto_gpu_folder", null);
        if (VulkanDrivers.nsHasPack(context, string)) {
            return string;
        }
        return null;
    }

    static String gpu() {
        EGLConfig eGLConfig;
        EGLContext eGLContext;
        EGLContext eglCreateContext;
        EGLDisplay eglGetDisplay = EGL14.eglGetDisplay(0);
        if (eglGetDisplay == EGL14.EGL_NO_DISPLAY || !EGL14.eglInitialize(eglGetDisplay, new int[1], 0, new int[1], 0)) {
            return null;
        }
        EGLConfig[] eGLConfigArr = new EGLConfig[1];
        int[] iArr = new int[1];
        if (choose(eglGetDisplay, new int[]{12339, 1, 12352, 4, 12344}, eGLConfigArr, iArr) && iArr[0] > 0 && (eglCreateContext = EGL14.eglCreateContext(eglGetDisplay, (eGLConfig = eGLConfigArr[0]), (eGLContext = EGL14.EGL_NO_CONTEXT), new int[]{12440, 2, 12344}, 0)) != eGLContext) {
            EGLSurface eglCreatePbufferSurface = EGL14.eglCreatePbufferSurface(eglGetDisplay, eGLConfig, new int[]{12375, 1, 12374, 1, 12344}, 0);
            EGLSurface eGLSurface = EGL14.EGL_NO_SURFACE;
            if (eglCreatePbufferSurface != eGLSurface) {
                if (EGL14.eglMakeCurrent(eglGetDisplay, eglCreatePbufferSurface, eglCreatePbufferSurface, eglCreateContext)) {
                    String glGetString = GLES20.glGetString(7937);
                    EGL14.eglMakeCurrent(eglGetDisplay, eGLSurface, eGLSurface, EGL14.EGL_NO_CONTEXT);
                    EGL14.eglDestroySurface(eglGetDisplay, eglCreatePbufferSurface);
                    EGL14.eglDestroyContext(eglGetDisplay, eglCreateContext);
                    EGL14.eglTerminate(eglGetDisplay);
                    return glGetString;
                }
                EGL14.eglDestroySurface(eglGetDisplay, eglCreatePbufferSurface);
            }
            EGL14.eglDestroyContext(eglGetDisplay, eglCreateContext);
        }
        EGL14.eglTerminate(eglGetDisplay);
        return null;
    }

    static String install(Context context) {
        int recommend = NSDriverCatalog.recommend(gpu());
        if (recommend < 0) {
            throw new IOException("GPU not in automatic compatibility list. Select System or import a driver.");
        }
        String ensure = NSDriverCatalog.ensure(context, recommend);
        if (prefs(context).edit().putString("ns_auto_gpu_folder", ensure).commit()) {
            return ensure;
        }
        throw new IOException("Unable to save driver preference.");
    }

    static void markIntent(Context context, Intent intent) {
        intent.removeExtra("nsAutoGpuTrial");
    }

    static File marker(Context context) {
        return new File(context.getFilesDir(), "ns_auto_gpu_trial");
    }

    static void normalizeManual(Context context) {
        SharedPreferences prefs = prefs(context);
        if ("auto".equals(prefs.getString("vulkanDriver", ""))) {
            prefs.edit().putString("vulkanDriver", "").apply();
        }
    }

    static void onGameResume(GTAVNativeActivity gTAVNativeActivity) {
        Intent intent = gTAVNativeActivity.getIntent();
        if (intent == null || !intent.getBooleanExtra("nsAutoGpuTrial", false)) {
            return;
        }
        File marker = marker(gTAVNativeActivity);
        if (marker.exists()) {
            new NSAutoGpuReady(marker).start();
        }
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher", 0);
    }

    static String resolve(Context context, String str) {
        if (str == null || "auto".equals(str) || "system".equals(str) || str.isEmpty()) {
            return null;
        }
        return str;
    }

    static boolean startIfNeeded(LauncherActivity launcherActivity, boolean z, String str, String str2) {
        normalizeManual(launcherActivity);
        return false;
    }
}
