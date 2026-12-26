.class final Lcom/thegwchr/fuzzy/NSAutoGpu;
.super Ljava/lang/Object;


# static fields
.field private static volatile busy:Z


# direct methods
.method private static choose(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;[I)Z
    .locals 8

    move-object v0, p0

    move-object v1, p1

    const/4 v2, 0x0

    move-object v3, p2

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v6, p3

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v0

    return v0
.end method

.method static done()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/thegwchr/fuzzy/NSAutoGpu;->busy:Z

    return-void
.end method

.method static download(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Online GPU driver download disabled. Use Import Driver."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static fetch(Ljava/lang/String;Ljava/io/OutputStream;I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Online GPU driver download disabled. Use Import Driver."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static folder(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ns_auto_gpu_folder"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->nsHasPack(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method static gpu()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_3

    const/4 v2, 0x1

    new-array v3, v2, [I

    new-array v4, v2, [I

    invoke-static {v1, v3, v0, v4, v0}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x5

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    new-array v4, v2, [Landroid/opengl/EGLConfig;

    new-array v5, v2, [I

    invoke-static {v1, v3, v4, v5}, Lcom/thegwchr/fuzzy/NSAutoGpu;->choose(Landroid/opengl/EGLDisplay;[I[Landroid/opengl/EGLConfig;[I)Z

    move-result v3

    if-eqz v3, :cond_2

    aget v3, v5, v0

    if-lez v3, :cond_2

    aget-object v3, v4, v0

    const/4 v4, 0x3

    new-array v4, v4, [I

    fill-array-data v4, :array_1

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v1, v3, v5, v4, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v4

    if-eq v4, v5, :cond_2

    const/4 v5, 0x5

    new-array v5, v5, [I

    fill-array-data v5, :array_2

    invoke-static {v1, v3, v5, v0}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v3

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v3, v5, :cond_1

    invoke-static {v1, v3, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x1f01

    invoke-static {v6}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v1, v5, v5, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    invoke-static {v1, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    invoke-static {v1, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    invoke-static {v1}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    return-object v7

    :cond_0
    invoke-static {v1, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    :cond_1
    invoke-static {v1, v4}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    :cond_2
    invoke-static {v1}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    :cond_3
    const/4 v0, 0x0

    return-object v0

    :array_0
    .array-data 4
        0x3033
        0x1
        0x3040
        0x4
        0x3038
    .end array-data

    :array_1
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data

    :array_2
    .array-data 4
        0x3057
        0x1
        0x3056
        0x1
        0x3038
    .end array-data
.end method

.method static install(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/thegwchr/fuzzy/NSAutoGpu;->gpu()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->recommend(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSDriverCatalog;->ensure(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ns_auto_gpu_folder"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unable to save driver preference."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    return-object v0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "GPU not in automatic compatibility list. Select System or import a driver."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static markIntent(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string v0, "nsAutoGpuTrial"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    return-void
.end method

.method static marker(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ns_auto_gpu_trial"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static normalizeManual(Landroid/content/Context;)V
    .locals 4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "vulkanDriver"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p0, "auto"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method static onGameResume(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 4

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "nsAutoGpuTrial"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->marker(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/thegwchr/fuzzy/NSAutoGpuReady;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/NSAutoGpuReady;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Lcom/thegwchr/fuzzy/NSAutoGpuReady;->start()V

    :cond_0
    return-void
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static resolve(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "auto"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "system"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static startIfNeeded(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->normalizeManual(Landroid/content/Context;)V

    const/4 v0, 0x0

    return v0
.end method
