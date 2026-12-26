.class final Lcom/thegwchr/fuzzy/TouchOverlay;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/TouchOverlay$Anim;
    }
.end annotation


# static fields
.field private static final ADDED_CAPTIONS:[Ljava/lang/String;

.field private static final AMBER:I = -0xf37b0

.field private static final CONTEXTS:[I

.field private static final DRAG_DPAD:I = 0x3

.field private static final DRAG_PAIR_X:I = 0x1

.field private static final DRAG_PAIR_Y:I = 0x2

.field private static final DRAG_STICK_L_X:I = 0x6

.field private static final DRAG_STICK_L_Y:I = 0x7

.field private static final DRAG_STICK_R_X:I = 0x8

.field private static final DRAG_STICK_R_Y:I = 0x9

.field private static final EXTRA_CAPTIONS:[Ljava/lang/String;

.field private static final FOCUS_TIME:F = 0.09f

.field private static final GLYPH_SIZE:I = 0x40

.field private static final HEADER:I = 0x4

.field private static final ICONS:[Ljava/lang/String;

.field private static final INK:I = -0xefefec

.field private static final KNOB_TIME:F = 0.03f

.field private static final LAYOUT_GENERATION:I = 0x2

.field private static final MAX_ITEMS:I = 0x30

.field private static final MAX_PROMPTS:I = 0xc

.field private static final PRESS_TIME:F = 0.035f

.field private static final RING_OUTER:F = 0.9296875f

.field private static final SHAPE_BUTTON:I = 0x0

.field private static final SHAPE_DRAG:I = 0x5

.field private static final SHAPE_PROMPT:I = 0x4

.field private static final SHAPE_STICK_BASE:I = 0x1

.field private static final SHAPE_STICK_KNOB:I = 0x2

.field private static final SHAPE_TRAY:I = 0x3

.field private static final SHOW_TIME:F = 0.075f

.field private static final STRIDE:I = 0xf


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final anims:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/thegwchr/fuzzy/TouchOverlay$Anim;",
            ">;"
        }
    .end annotation
.end field

.field private attached:Z

.field private final chevron:Landroid/graphics/Path;

.field private dragPointer:I

.field private final drawn:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/thegwchr/fuzzy/TouchOverlay$Anim;",
            ">;"
        }
    .end annotation
.end field

.field private final editor:Z

.field private editorDialog:Landroid/app/Dialog;

.field private editorOpen:Z

.field private final fill:Landroid/graphics/Paint;

.field private focus:F

.field private final hintLabels:[Ljava/lang/String;

.field private hintRevision:F

.field private final icons:[Landroid/graphics/Bitmap;

.field private final image:Landroid/graphics/Paint;

.field private final inkIcon:Landroid/graphics/PorterDuffColorFilter;

.field private lastFrame:J

.field private final layouts:Landroid/content/SharedPreferences;

.field private offsetX:F

.field private offsetY:F

.field private previewContext:I

.field private final previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

.field private final promptLabels:[Ljava/lang/String;

.field private final read:[F

.field private final rect:Landroid/graphics/RectF;

.field private final ring:Landroid/graphics/Paint;

.field private running:Z

.field private selectedIcon:I

.field private selectedScale:F

.field private selectedX:F

.field private selectedY:F

.field private selectionChanged:Ljava/lang/Runnable;

.field private final shown:[F

.field private shownCount:I

.field private final text:Landroid/graphics/Paint;

.field private windowHeight:F

.field private windowWidth:F


# direct methods
.method static constructor <clinit>()V
    .locals 88

    const-string v86, "chat_all"

    const-string v87, "chat_team"

    const/4 v1, 0x0

    const-string v2, "fire"

    const-string v3, "aim"

    const-string v4, "jump"

    const-string v5, "enter"

    const-string v6, "melee"

    const-string v7, "cover"

    const-string v8, "action"

    const-string v9, "phone"

    const-string v10, "weapons"

    const-string v11, "special"

    const-string v12, "crouch"

    const-string v13, "switch"

    const-string v14, "view"

    const-string v15, "pause"

    const-string v16, "gas"

    const-string v17, "brake"

    const-string v18, "exit"

    const-string v19, "handbrake"

    const-string v20, "horn"

    const-string v21, "radio"

    const-string v22, "lights"

    const-string v23, "behind"

    const-string v24, "cinematic"

    const-string v25, "skip"

    const-string v26, "up"

    const-string v27, "down"

    const-string v28, "left"

    const-string v29, "right"

    const-string v30, "select"

    const-string v31, "back"

    const-string v32, "crouch"

    const-string v33, "reload"

    const-string v34, "next_weapon"

    const-string v35, "gear"

    const-string v36, "yaw_left"

    const-string v37, "yaw_right"

    const-string v38, "ascend"

    const-string v39, "descend"

    const-string v40, "deploy"

    const-string v41, "detach"

    const-string v42, "sprint"

    const-string v43, "edit"

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const-string v47, "more"

    const-string v48, "heavy"

    const-string v49, "block"

    const-string v50, "detonate"

    const-string v51, "secondary"

    const-string v52, "smoke"

    const-string v53, "boost"

    const-string v54, "roof"

    const-string v55, "counter"

    const-string v56, "bomb"

    const-string v57, "zoom_in"

    const-string v58, "zoom_out"

    const-string v59, "pad_a"

    const-string v60, "pad_b"

    const-string v61, "pad_x"

    const-string v62, "pad_y"

    const-string v63, "pad_lb"

    const-string v64, "pad_rb"

    const-string v65, "pad_lt"

    const-string v66, "pad_rt"

    const-string v67, "pad_ls"

    const-string v68, "pad_rs"

    const-string v69, "pad_up"

    const-string v70, "pad_down"

    const-string v71, "pad_left"

    const-string v72, "pad_right"

    const-string v73, "pad_look_left"

    const-string v74, "pad_look_right"

    const-string v75, "pad_look_up"

    const-string v76, "pad_look_down"

    const-string v77, "pad_dpad"

    const-string v78, "pad_dpad_ud"

    const-string v79, "pad_dpad_lr"

    const-string v80, "wings"

    const-string v81, "hover"

    const-string v82, "hydraulics"

    const-string v83, "steer_left"

    const-string v84, "steer_right"

    const-string v85, "keypad"

    filled-new-array/range {v1 .. v87}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->CONTEXTS:[I

    const-string v11, "SPRINT"

    const-string v12, "EDIT"

    const-string v1, "DUCK"

    const-string v2, "RELOAD"

    const-string v3, "WEAPON"

    const-string v4, "GEAR"

    const-string v5, "YAW L"

    const-string v6, "YAW R"

    const-string v7, "UP"

    const-string v8, "DOWN"

    const-string v9, "OPEN"

    const-string v10, "CUT"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ADDED_CAPTIONS:[Ljava/lang/String;

    const-string v29, "LOOK \u2191"

    const-string v30, "LOOK \u2193"

    const-string v1, "MORE"

    const-string v2, "HEAVY"

    const-string v3, "BLOCK"

    const-string v4, "BOMB"

    const-string v5, "ACTION 2"

    const-string v6, "SMOKE"

    const-string v7, "BOOST"

    const-string v8, "ROOF"

    const-string v9, "FLARES"

    const-string v10, "BAY"

    const-string v11, "ZOOM +"

    const-string v12, "ZOOM \u2212"

    const-string v13, "A"

    const-string v14, "B"

    const-string v15, "X"

    const-string v16, "Y"

    const-string v17, "LB"

    const-string v18, "RB"

    const-string v19, "LT"

    const-string v20, "RT"

    const-string v21, "L3"

    const-string v22, "R3"

    const-string v23, "\u2191"

    const-string v24, "\u2193"

    const-string v25, "\u2190"

    const-string v26, "\u2192"

    const-string v27, "LOOK \u2190"

    const-string v28, "LOOK \u2192"

    filled-new-array/range {v1 .. v30}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->EXTRA_CAPTIONS:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x2
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0x3
        0xf
        0x4
        0x5
        0x10
        0x11
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/TouchOverlay;-><init>(Landroid/app/Activity;Z)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Z)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    .line 2
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3
    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    const/16 v0, 0x2d4

    .line 4
    new-array v4, v0, [F

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    .line 5
    new-array v0, v0, [F

    iput-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    const/4 v0, 0x1

    .line 6
    iput v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    const/4 v4, -0x1

    iput v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    const/high16 v5, 0x3f800000    # 1.0f

    .line 7
    iput v5, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    .line 8
    iput v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->dragPointer:I

    .line 9
    const-string v4, ""

    filled-new-array {v4, v4, v4}, [Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->hintLabels:[Ljava/lang/String;

    const/16 v4, 0xc

    .line 10
    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->promptLabels:[Ljava/lang/String;

    const/high16 v4, -0x40800000    # -1.0f

    .line 11
    iput v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->hintRevision:F

    .line 12
    new-instance v4, Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-direct {v4}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;-><init>()V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    .line 13
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    .line 14
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    .line 15
    new-instance v4, Landroid/graphics/Paint;

    const/4 v6, 0x3

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    .line 16
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    .line 17
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    .line 18
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    .line 19
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    const v6, -0xefefec

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->inkIcon:Landroid/graphics/PorterDuffColorFilter;

    .line 20
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->anims:Landroid/util/SparseArray;

    .line 21
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    .line 22
    iput-object v2, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    .line 23
    iput-boolean v3, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    .line 24
    const-string v4, "touch_layouts_v1"

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    iput-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    if-nez v3, :cond_8

    .line 25
    const-string v7, "layout_generation"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    const/4 v9, 0x2

    if-ge v8, v9, :cond_2

    .line 26
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    .line 27
    invoke-interface {v4}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const-string v11, "\\d+:\\d+:.*"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v8, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 28
    :cond_1
    invoke-interface {v8, v7, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 29
    :cond_2
    iget-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    const-string v7, "show_more"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v7, 0x0

    if-eqz v4, :cond_3

    move v11, v5

    goto :goto_1

    :cond_3
    move v11, v7

    :goto_1
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    .line 30
    iget-object v4, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    const-string v8, "steering_buttons"

    invoke-interface {v4, v8, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_4

    move v11, v5

    goto :goto_2

    :cond_4
    move v11, v7

    :goto_2
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x7

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    move v15, v0

    :goto_3
    const/16 v0, 0x12

    if-ge v15, v0, :cond_8

    const/4 v0, 0x6

    if-ne v15, v0, :cond_5

    goto/16 :goto_6

    :cond_5
    move v0, v6

    .line 31
    :goto_4
    sget-object v4, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v0, v4, :cond_7

    .line 32
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 33
    iget-object v7, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "x"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v7, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v9, 0x3f000000    # 0.5f

    .line 34
    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v7, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "y"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v7, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "size"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v4, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    const/4 v14, 0x1

    move/from16 v16, v0

    .line 35
    invoke-static/range {v14 .. v19}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    goto :goto_5

    :cond_6
    move/from16 v16, v0

    :goto_5
    add-int/lit8 v0, v16, 0x1

    goto/16 :goto_4

    :cond_7
    :goto_6
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_3

    .line 36
    :cond_8
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 37
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 38
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/GameUiFont;->get(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 39
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 40
    :goto_7
    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    array-length v4, v0

    if-ge v6, v4, :cond_c

    .line 41
    aget-object v4, v0, v6

    if-nez v4, :cond_9

    goto :goto_a

    .line 42
    :cond_9
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "touch/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v0, v6

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".png"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :try_start_1
    iget-object v0, v1, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5

    aput-object v5, v0, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_b

    .line 44
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    goto :goto_9

    :catchall_0
    move-exception v0

    move-object v5, v0

    if-eqz v4, :cond_a

    .line 45
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_8
    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 46
    :goto_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "touch icon "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " missing: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "GTAVTouch"

    invoke-static {v4, v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->logStatus(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_c
    if-nez v3, :cond_d

    .line 47
    invoke-direct {v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->sendGlyphs()V

    :cond_d
    return-void
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/TouchOverlay;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    return p0
.end method

.method static synthetic access$1002(Lcom/thegwchr/fuzzy/TouchOverlay;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorOpen:Z

    return p1
.end method

.method static synthetic access$102(Lcom/thegwchr/fuzzy/TouchOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    return p1
.end method

.method static synthetic access$1102(Lcom/thegwchr/fuzzy/TouchOverlay;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/TouchOverlay;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$300(Lcom/thegwchr/fuzzy/TouchOverlay;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    return p0
.end method

.method static synthetic access$302(Lcom/thegwchr/fuzzy/TouchOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    return p1
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/TouchOverlay;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectionChanged:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$500(Lcom/thegwchr/fuzzy/TouchOverlay;)F
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    return p0
.end method

.method static synthetic access$502(Lcom/thegwchr/fuzzy/TouchOverlay;F)F
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    return p1
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/TouchOverlay;I)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->controlName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/thegwchr/fuzzy/TouchOverlay;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->configureSelected(Z)V

    return-void
.end method

.method static synthetic access$800()[I
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->CONTEXTS:[I

    return-object v0
.end method

.method static synthetic access$902(Lcom/thegwchr/fuzzy/TouchOverlay;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->shownCount:I

    return p1
.end method

.method private static alpha(IF)I
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static approach(FF)F
    .locals 0

    neg-float p0, p0

    div-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    return p1
.end method

.method private static arrive(F)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p0, v0

    const v1, 0x400ccccd    # 2.2f

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    add-float/2addr v1, v0

    const v0, 0x3f99999a    # 1.2f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    add-float/2addr v1, v0

    return v1
.end method

.method private caption(I)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2b

    if-lt p1, v0, :cond_0

    const/16 v1, 0x2d

    if-gt p1, v1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->hintLabels:[Ljava/lang/String;

    sub-int/2addr p1, v0

    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/16 p0, 0x2e

    if-lt p1, p0, :cond_1

    const/16 v1, 0x4c

    if-ge p1, v1, :cond_1

    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->EXTRA_CAPTIONS:[Ljava/lang/String;

    sub-int/2addr p1, p0

    aget-object p0, v0, p1

    return-object p0

    :cond_1
    const/16 p0, 0x4f

    if-ne p1, p0, :cond_2

    const-string p0, "WINGS"

    return-object p0

    :cond_2
    const/16 p0, 0x50

    if-ne p1, p0, :cond_3

    const-string p0, "HOVER"

    return-object p0

    :cond_3
    const/16 p0, 0x51

    if-ne p1, p0, :cond_4

    const-string p0, "HYDRAULICS"

    return-object p0

    :cond_4
    const/16 p0, 0x1f

    if-lt p1, p0, :cond_5

    if-ge p1, v0, :cond_5

    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ADDED_CAPTIONS:[Ljava/lang/String;

    sub-int/2addr p1, p0

    aget-object p0, v0, p1

    return-object p0

    :cond_5
    if-nez p1, :cond_6

    const-string p0, "STICK"

    return-object p0

    :cond_6
    const-string p0, ""

    return-object p0
.end method

.method private chevronLit(ZF)V
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    if-eqz p1, :cond_0

    const v0, -0xf37b0

    goto :goto_0

    :cond_0
    const v0, 0xffffff

    :goto_0
    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const p1, 0x3f0ccccd    # 0.55f

    :goto_1
    mul-float/2addr p1, p2

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private configureSelected(Z)V
    .locals 6

    iget v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    iget v3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedX:F

    iget v4, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedY:F

    iget v5, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    const/4 v0, 0x1

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedX:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "y"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedY:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "size"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    invoke-interface {v0, p1, p0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    :goto_0
    return-void
.end method

.method private controlName(I)Ljava/lang/String;
    .locals 2

    if-ltz p1, :cond_0

    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    const-string v1, "steer_left"

    aget-object v0, v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->STEER_LEFT:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-ltz p1, :cond_1

    sget-object v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    array-length v1, v0

    if-ge p1, v1, :cond_1

    const-string v1, "steer_right"

    aget-object v0, v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->STEER_RIGHT:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p1}, Lcom/thegwchr/fuzzy/Tr;->controlName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/TouchOverlay;->caption(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dp(F)I
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private drawButton(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;FFF)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    const v5, 0x3f4ccccd    # 0.8f

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    invoke-static {v4}, Lcom/thegwchr/fuzzy/TouchOverlay;->arrive(F)F

    move-result v4

    const v7, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v7

    add-float/2addr v4, v5

    const v7, 0x3d75c28f    # 0.06f

    iget v8, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    mul-float/2addr v8, v7

    sub-float v7, v6, v8

    mul-float/2addr v4, v7

    :goto_0
    mul-float/2addr v3, v4

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    iget v9, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    if-ne v4, v9, :cond_1

    move v4, v7

    goto :goto_1

    :cond_1
    move v4, v8

    :goto_1
    iget-boolean v9, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->highlighted:Z

    if-nez v9, :cond_3

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v9, v8

    goto :goto_3

    :cond_3
    :goto_2
    move v9, v7

    :goto_3
    const v10, 0x3eb33333    # 0.35f

    add-float v10, p3, v10

    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float v6, v6, p4

    iget v10, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    if-lez v10, :cond_4

    iget-object v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    array-length v13, v12

    if-ge v10, v13, :cond_4

    aget-object v12, v12, v10

    goto :goto_4

    :cond_4
    const/4 v12, 0x0

    :goto_4
    if-eqz v12, :cond_5

    sget-object v13, Lcom/thegwchr/fuzzy/TouchOverlay;->ICONS:[Ljava/lang/String;

    aget-object v10, v13, v10

    const-string v13, "pad_"

    invoke-virtual {v10, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_5

    :cond_5
    move v7, v8

    :goto_5
    const v10, 0x3d99999a    # 0.075f

    mul-float/2addr v10, v3

    iget v13, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    const/4 v14, 0x0

    cmpl-float v14, v13, v14

    const v15, 0xffffff

    const/high16 v16, 0x3f000000    # 0.5f

    if-lez v14, :cond_6

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v17, 0x3f0ccccd    # 0.55f

    mul-float v13, v13, v17

    mul-float v13, v13, p4

    invoke-static {v15, v13}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v13

    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget v13, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v14, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    mul-float v17, v10, v16

    sub-float v15, v3, v17

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v15, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_6
    if-nez v7, :cond_7

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v13, 0x3e8a3d71    # 0.27f

    mul-float/2addr v13, v6

    invoke-static {v8, v13}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v13, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v13, v3, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-static {v8, v6}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v8

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget v8, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    mul-float v13, v10, v16

    sub-float v13, v3, v13

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v11, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_7
    if-eqz v9, :cond_9

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    if-eqz v4, :cond_8

    const/4 v4, -0x1

    goto :goto_6

    :cond_8
    const v4, -0xf37b0

    :goto_6
    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float v5, v5, p5

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v4

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v5, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    add-float v8, p5, v16

    mul-float/2addr v10, v8

    add-float/2addr v10, v3

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v10, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_9
    if-eqz v12, :cond_b

    if-eqz v7, :cond_a

    const/high16 v4, 0x3f6e0000    # 0.9296875f

    div-float/2addr v3, v4

    goto :goto_7

    :cond_a
    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v4

    :goto_7
    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget v5, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float v7, v5, v3

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float v8, v2, v3

    add-float/2addr v5, v3

    add-float/2addr v2, v3

    invoke-virtual {v4, v7, v8, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v12, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    :cond_b
    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/TouchOverlay;->caption(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    const v7, 0x3ef5c28f    # 0.48f

    mul-float/2addr v7, v3

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    const v7, 0x3fcccccd    # 1.6f

    mul-float v8, v3, v7

    cmpl-float v8, v5, v8

    if-lez v8, :cond_c

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    mul-float/2addr v9, v3

    mul-float/2addr v9, v7

    div-float/2addr v9, v5

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_c
    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    const v5, 0xffffff

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    iget v5, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget v6, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v6, v3

    mul-float v6, v6, v16

    sub-float/2addr v2, v6

    iget-object v0, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawChevron(Landroid/graphics/Canvas;FFFI)V
    .locals 0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    int-to-float p2, p5

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->rotate(F)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    const/4 p3, 0x0

    invoke-virtual {p2, p4, p3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    neg-float p3, p4

    const p5, 0x3f333333    # 0.7f

    mul-float/2addr p5, p3

    invoke-virtual {p2, p5, p3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    invoke-virtual {p2, p5, p4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    iget-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->chevron:Landroid/graphics/Path;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawDrag(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    invoke-static {v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->arrive(F)F

    move-result v2

    iget v9, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    const v3, 0x3f1eb852    # 0.62f

    mul-float v6, v9, v3

    const v3, 0x3cb43958    # 0.022f

    mul-float/2addr v3, v9

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget v7, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    iget v4, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->drag:I

    const/4 v11, 0x1

    if-eq v4, v11, :cond_1

    const/4 v5, 0x6

    if-eq v4, v5, :cond_1

    const/16 v5, 0x8

    if-ne v4, v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v12, v11

    :goto_1
    const/4 v5, 0x2

    if-eq v4, v5, :cond_3

    const/4 v13, 0x7

    if-eq v4, v13, :cond_3

    const/16 v13, 0x9

    if-ne v4, v13, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    move v4, v11

    :goto_3
    if-eqz v4, :cond_4

    move v13, v6

    goto :goto_4

    :cond_4
    add-float v13, v9, v6

    :goto_4
    const v14, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v14

    const v14, 0x3f3851ec    # 0.72f

    add-float/2addr v2, v14

    mul-float/2addr v13, v2

    if-eqz v12, :cond_5

    move v15, v6

    goto :goto_5

    :cond_5
    add-float v15, v9, v6

    :goto_5
    mul-float/2addr v15, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    move/from16 v16, v14

    iget v14, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float v5, v14, v13

    iget v11, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float v10, v11, v15

    add-float/2addr v14, v13

    add-float/2addr v11, v15

    invoke-virtual {v2, v5, v10, v14, v11}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v7

    const/4 v10, 0x0

    invoke-static {v10, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v11

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v11, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const v3, 0x3e75c28f    # 0.24f

    mul-float/2addr v3, v7

    const v11, 0xffffff

    invoke-static {v11, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v13, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, v7

    invoke-static {v11, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v6

    iget-object v13, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->drag:I

    const v13, -0x41666666    # -0.3f

    const v14, 0x3e99999a    # 0.3f

    const/4 v3, 0x1

    if-eq v2, v3, :cond_f

    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    const/4 v12, 0x1

    goto/16 :goto_d

    :cond_6
    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v6

    add-float v17, v9, v3

    const/4 v3, 0x3

    if-ne v2, v3, :cond_7

    const/16 v19, 0x1

    goto :goto_6

    :cond_7
    move/from16 v19, v10

    :goto_6
    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_8

    const/16 v20, 0x1

    goto :goto_7

    :cond_8
    move/from16 v20, v10

    :goto_7
    if-nez v4, :cond_b

    if-eqz v19, :cond_9

    if-eqz v20, :cond_9

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    cmpg-float v2, v2, v13

    if-gez v2, :cond_9

    const/4 v3, 0x1

    goto :goto_8

    :cond_9
    move v3, v10

    :goto_8
    invoke-direct {v0, v3, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->chevronLit(ZF)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float v2, v2, v17

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    move v4, v5

    const/16 v5, 0xb4

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    if-eqz v19, :cond_a

    if-eqz v20, :cond_a

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_a

    const/4 v3, 0x1

    goto :goto_9

    :cond_a
    move v3, v10

    :goto_9
    invoke-direct {v0, v3, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->chevronLit(ZF)V

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    add-float v2, v1, v17

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    const/4 v5, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    goto :goto_a

    :cond_b
    move v4, v5

    :goto_a
    if-nez v12, :cond_e

    if-eqz v19, :cond_c

    if-nez v20, :cond_c

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    cmpg-float v1, v1, v13

    if-gez v1, :cond_c

    const/4 v3, 0x1

    goto :goto_b

    :cond_c
    move v3, v10

    :goto_b
    invoke-direct {v0, v3, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->chevronLit(ZF)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float v3, v1, v17

    const/16 v5, 0x10e

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    if-eqz v19, :cond_d

    if-nez v20, :cond_d

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_d

    const/4 v10, 0x1

    :cond_d
    invoke-direct {v0, v10, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->chevronLit(ZF)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v1, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    add-float v3, v1, v17

    const/16 v5, 0x5a

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    move-object/from16 v0, p0

    :goto_c
    move v5, v6

    goto/16 :goto_19

    :cond_e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_c

    :cond_f
    move v12, v3

    :goto_d
    if-ne v2, v12, :cond_10

    move/from16 v17, v12

    goto :goto_e

    :cond_10
    move/from16 v17, v10

    :goto_e
    if-eqz v17, :cond_11

    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    :goto_f
    move/from16 v18, v0

    goto :goto_10

    :cond_11
    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    goto :goto_f

    :goto_10
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v6

    add-float v19, v9, v0

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->iconA:I

    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    if-eqz v17, :cond_12

    sub-float v0, v0, v19

    :cond_12
    move v3, v0

    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    if-eqz v17, :cond_13

    :goto_11
    move v4, v0

    goto :goto_12

    :cond_13
    sub-float v0, v0, v19

    goto :goto_11

    :goto_12
    cmpg-float v0, v18, v13

    move v5, v6

    if-gez v0, :cond_14

    move v6, v12

    :goto_13
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_14

    :cond_14
    move v6, v10

    goto :goto_13

    :goto_14
    invoke-direct/range {v0 .. v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawDragEnd(Landroid/graphics/Canvas;IFFFZF)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->iconB:I

    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    if-eqz v17, :cond_15

    add-float v0, v0, v19

    :cond_15
    move v3, v0

    iget v0, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    if-eqz v17, :cond_16

    :goto_15
    move v4, v0

    goto :goto_16

    :cond_16
    add-float v0, v0, v19

    goto :goto_15

    :goto_16
    cmpl-float v0, v18, v14

    if-lez v0, :cond_17

    move v6, v12

    :goto_17
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_18

    :cond_17
    move v6, v10

    goto :goto_17

    :goto_18
    invoke-direct/range {v0 .. v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawDragEnd(Landroid/graphics/Canvas;IFFFZF)V

    :goto_19
    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget v4, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    mul-float/2addr v4, v9

    add-float/2addr v3, v4

    const v4, 0x3f28f5c3    # 0.66f

    mul-float v6, v5, v4

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v9, 0x3f733333    # 0.95f

    mul-float/2addr v9, v7

    invoke-static {v11, v9}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v6, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v4, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    const/4 v9, 0x0

    if-lez v4, :cond_18

    iget-object v10, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    array-length v12, v10

    if-ge v4, v12, :cond_18

    aget-object v4, v10, v4

    if-eqz v4, :cond_18

    mul-float v6, v6, v16

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    sub-float v10, v2, v6

    sub-float v12, v3, v6

    add-float/2addr v2, v6

    add-float/2addr v3, v6

    invoke-virtual {v4, v10, v12, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->inkIcon:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    aget-object v2, v2, v3

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_18
    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->prompt:I

    const/16 v3, 0xc

    if-ge v2, v3, :cond_19

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->promptLabels:[Ljava/lang/String;

    aget-object v9, v3, v2

    :cond_19
    if-eqz v9, :cond_1a

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v6, v5, v3

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-static {v11, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v3, v8, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float/2addr v3, v15

    const v4, 0x3ea3d70a    # 0.32f

    mul-float v6, v5, v4

    sub-float/2addr v3, v6

    iget-object v0, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v2, v3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1a
    return-void
.end method

.method private drawDragEnd(Landroid/graphics/Canvas;IFFFZF)V
    .locals 3

    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr p5, v0

    if-eqz p6, :cond_0

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr v1, p7

    const v2, -0xf37b0

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3fa3d70a    # 1.28f

    mul-float/2addr v0, p5

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    if-lez p2, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    array-length v1, v0

    if-ge p2, v1, :cond_3

    aget-object v0, v0, p2

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    sub-float v1, p3, p5

    sub-float v2, p4, p5

    add-float/2addr p3, p5

    add-float/2addr p4, p5

    invoke-virtual {v0, v1, v2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/4 p4, 0x0

    if-eqz p6, :cond_1

    iget-object p5, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->inkIcon:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_0

    :cond_1
    move-object p5, p4

    :goto_0
    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    if-eqz p6, :cond_2

    const/high16 p5, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const/high16 p5, 0x3f400000    # 0.75f

    :goto_1
    mul-float/2addr p5, p7

    const/high16 p6, 0x437f0000    # 255.0f

    mul-float/2addr p5, p6

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    aget-object p2, p3, p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object p5, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4, p3, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    invoke-virtual {p0, p4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_3
    return-void
.end method

.method private drawPrompt(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;FF)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    const/high16 v2, 0x3f400000    # 0.75f

    move/from16 v3, p3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-boolean v3, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->primary:Z

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const v3, 0x3f333333    # 0.7f

    :goto_0
    mul-float/2addr v2, v3

    mul-float v8, v2, p4

    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    invoke-static {v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->arrive(F)F

    move-result v2

    sub-float v2, v4, v2

    iget v9, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float/2addr v2, v9

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v2, v10

    iget v3, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    add-float/2addr v3, v2

    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->width:F

    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    const v11, 0x3cf5c28f    # 0.03f

    mul-float/2addr v5, v11

    sub-float v5, v4, v5

    mul-float v12, v2, v5

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float v13, v5, v12

    sub-float v14, v3, v9

    add-float/2addr v5, v12

    add-float v15, v3, v9

    invoke-virtual {v2, v13, v14, v5, v15}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    const/4 v13, 0x0

    const v14, 0xffffff

    invoke-static {v13, v14, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->mix(IIF)I

    move-result v5

    const v15, 0x3ea3d70a    # 0.32f

    const p3, 0x3f333333    # 0.7f

    iget v7, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    mul-float/2addr v7, v15

    const v15, 0x3f19999a    # 0.6f

    add-float/2addr v7, v15

    mul-float/2addr v7, v8

    invoke-static {v5, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v9, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    mul-float/2addr v11, v9

    invoke-static {v4, v11}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v8

    invoke-static {v14, v4}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v9, v9, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    cmpl-float v2, v2, v10

    if-lez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    move v2, v13

    :goto_1
    if-eqz v2, :cond_2

    const v14, -0xefefec

    :cond_2
    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float/2addr v5, v12

    const v7, 0x3f866666    # 1.05f

    mul-float/2addr v7, v9

    add-float/2addr v7, v5

    const v5, 0x3f2e147b    # 0.68f

    mul-float v11, v9, v5

    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    move/from16 p4, v10

    if-lez v5, :cond_4

    iget-object v10, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    array-length v13, v10

    if-ge v5, v13, :cond_4

    aget-object v5, v10, v5

    if-eqz v5, :cond_4

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    sub-float v10, v7, v11

    sub-float v13, v3, v11

    add-float v4, v7, v11

    add-float v15, v3, v11

    invoke-virtual {v5, v10, v13, v4, v15}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    if-eqz v2, :cond_3

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->inkIcon:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    iget v4, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    aget-object v2, v2, v4

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v2, v10, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->image:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_3

    :cond_4
    const/4 v10, 0x0

    :goto_3
    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    add-float v4, v2, v12

    mul-float v5, v9, p4

    sub-float/2addr v4, v5

    iget v5, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->drag:I

    if-eqz v5, :cond_9

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v9

    add-float/2addr v2, v12

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v9

    sub-float v13, v2, v5

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    mul-float v5, v8, p3

    invoke-static {v14, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->drag:I

    const/4 v5, 0x2

    if-eq v2, v5, :cond_5

    const/4 v5, 0x7

    if-eq v2, v5, :cond_5

    const/16 v5, 0x9

    if-eq v2, v5, :cond_5

    const/16 v17, 0x1

    :goto_4
    const/4 v5, 0x1

    goto :goto_5

    :cond_5
    const/16 v17, 0x0

    goto :goto_4

    :goto_5
    if-eq v2, v5, :cond_6

    const/4 v15, 0x6

    if-eq v2, v15, :cond_6

    const/16 v15, 0x8

    if-eq v2, v15, :cond_6

    move/from16 v16, v5

    goto :goto_6

    :cond_6
    const/16 v16, 0x0

    :goto_6
    const v15, 0x3fd9999a    # 1.7f

    if-eqz v17, :cond_7

    mul-float v17, v4, v15

    sub-float v2, v13, v17

    const/16 v5, 0xb4

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    add-float v2, v13, v17

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    :cond_7
    move/from16 v17, v3

    if-eqz v16, :cond_8

    mul-float/2addr v15, v4

    sub-float v3, v17, v15

    const/16 v5, 0x10e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    add-float v3, v17, v15

    const/16 v5, 0x5a

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawChevron(Landroid/graphics/Canvas;FFFI)V

    goto :goto_7

    :cond_8
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v13

    :goto_7
    const v3, 0x404ccccd    # 3.2f

    mul-float/2addr v4, v3

    sub-float v4, v2, v4

    goto :goto_8

    :cond_9
    move/from16 v17, v3

    :goto_8
    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->prompt:I

    const/16 v3, 0xc

    if-ge v2, v3, :cond_a

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->promptLabels:[Ljava/lang/String;

    aget-object v15, v3, v2

    goto :goto_9

    :cond_a
    move-object v15, v10

    :goto_9
    if-eqz v15, :cond_d

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    if-lez v2, :cond_b

    add-float/2addr v7, v11

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v9, v2

    add-float/2addr v7, v9

    goto :goto_a

    :cond_b
    iget v2, v6, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    sub-float/2addr v2, v12

    mul-float v9, v9, p3

    add-float v7, v2, v9

    :goto_a
    sub-float/2addr v4, v7

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v3, v2, v4

    if-lez v3, :cond_c

    const/4 v3, 0x0

    cmpl-float v3, v4, v3

    if-lez v3, :cond_c

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v5

    mul-float/2addr v5, v4

    div-float/2addr v5, v2

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_c
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-static {v14, v8}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v2

    mul-float v3, v3, p4

    sub-float v3, v17, v3

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v7, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_d
    return-void
.end method

.method private keyOf(III)I
    .locals 2

    if-eqz p1, :cond_5

    const/high16 p2, 0x300000

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 p0, 0x5

    if-eq p1, p0, :cond_0

    or-int p0, p1, p2

    return p0

    :cond_0
    const/high16 p0, 0x200000

    or-int/2addr p0, p3

    return p0

    :cond_1
    const/16 p1, 0xc

    if-ge p3, p1, :cond_2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->promptLabels:[Ljava/lang/String;

    aget-object p0, p0, p3

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_1
    const p1, 0xffffff

    and-int/2addr p0, p1

    shl-int/2addr p0, v0

    const/high16 p1, 0x40000000    # 2.0f

    or-int/2addr p0, p1

    and-int/lit8 p1, p3, 0xf

    or-int/2addr p0, p1

    return p0

    :cond_4
    or-int p0, p1, p2

    and-int/lit8 p1, p3, 0x1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    return p0

    :cond_5
    const/high16 p0, 0x100000

    or-int/2addr p0, p2

    return p0
.end method

.method private static mix(IIF)I
    .locals 4

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float/2addr v0, p2

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-float v2, v1

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float/2addr v1, p2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    and-int/lit16 p0, p0, 0xff

    int-to-float v2, p0

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p1, v0, 0x10

    shl-int/lit8 p2, v1, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private sendGlyphs()V
    .locals 11

    const/16 v0, 0x1000

    new-array v2, v0, [I

    const/4 v0, 0x0

    move v9, v0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    array-length v3, v1

    if-ge v9, v3, :cond_2

    aget-object v1, v1, v9

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v10, 0x40

    const/4 v3, 0x1

    invoke-static {v1, v10, v10, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    const/16 v7, 0x40

    const/16 v8, 0x40

    const/4 v3, 0x0

    const/16 v4, 0x40

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    invoke-static {v9, v10, v10, v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchGlyph(III[I)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->icons:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v9

    if-eq v1, v3, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v0, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchGlyph(III[I)V

    return-void
.end method

.method private settle(IF)Z
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    const v2, 0x3d99999a    # 0.075f

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->approach(FF)F

    move-result v2

    const v3, 0x3d0f5c29    # 0.035f

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->approach(FF)F

    move-result v3

    const v4, 0x3cf5c28f    # 0.03f

    invoke-static {v1, v4}, Lcom/thegwchr/fuzzy/TouchOverlay;->approach(FF)F

    move-result v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;

    iput-boolean v5, v7, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->live:Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v5

    move v7, v6

    move v8, v7

    :goto_1
    move/from16 v12, p1

    if-ge v6, v12, :cond_e

    mul-int/lit8 v13, v6, 0xf

    add-int/lit8 v14, v13, 0x4

    iget-object v15, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    add-int/lit8 v16, v13, 0x8

    aget v5, v15, v16

    float-to-int v5, v5

    add-int/lit8 v16, v13, 0x7

    const/16 v17, 0x0

    aget v9, v15, v16

    float-to-int v9, v9

    add-int/lit8 v16, v13, 0xd

    aget v15, v15, v16

    float-to-int v15, v15

    const/high16 v16, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v9, v15}, Lcom/thegwchr/fuzzy/TouchOverlay;->keyOf(III)I

    move-result v10

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->anims:Landroid/util/SparseArray;

    invoke-virtual {v11, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;

    if-nez v11, :cond_2

    new-instance v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;

    move/from16 v19, v2

    const/4 v2, 0x0

    invoke-direct {v11, v2}, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay$1;)V

    iput v10, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->key:I

    iget-boolean v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-eqz v2, :cond_1

    move/from16 v2, v16

    goto :goto_2

    :cond_1
    move/from16 v2, v17

    :goto_2
    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    move-object/from16 v20, v2

    aget v2, v20, v14

    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    add-int/lit8 v2, v13, 0x5

    aget v2, v20, v2

    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->anims:Landroid/util/SparseArray;

    invoke-virtual {v2, v10, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3
    const/4 v2, 0x1

    goto :goto_4

    :cond_2
    move/from16 v19, v2

    goto :goto_3

    :goto_4
    iput-boolean v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->live:Z

    const/4 v2, 0x2

    if-ne v5, v2, :cond_4

    iget-boolean v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-nez v2, :cond_4

    iget v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget-object v10, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v14, v10, v14

    sub-float v20, v14, v2

    mul-float v20, v20, v4

    add-float v2, v2, v20

    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    move/from16 v20, v2

    iget v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    add-int/lit8 v21, v13, 0x5

    aget v10, v10, v21

    sub-float/2addr v10, v2

    mul-float/2addr v10, v4

    add-float/2addr v2, v10

    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float v14, v14, v20

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v10, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v10, v10, v21

    iget v14, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    sub-float/2addr v10, v14

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    add-float/2addr v2, v10

    const/high16 v10, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v10

    if-lez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_5

    :cond_3
    const/4 v2, 0x0

    :goto_5
    or-int/2addr v7, v2

    goto :goto_6

    :cond_4
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v10, v2, v14

    iput v10, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    add-int/lit8 v10, v13, 0x5

    aget v2, v2, v10

    iput v2, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    :goto_6
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    add-int/lit8 v10, v13, 0x6

    aget v10, v2, v10

    iput v10, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    iput v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->icon:I

    iput v5, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->shape:I

    iput v15, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->prompt:I

    add-int/lit8 v9, v13, 0x9

    aget v9, v2, v9

    cmpl-float v9, v9, v17

    if-eqz v9, :cond_5

    const/4 v9, 0x1

    goto :goto_7

    :cond_5
    const/4 v9, 0x0

    :goto_7
    iput-boolean v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->pressed:Z

    add-int/lit8 v9, v13, 0xa

    aget v9, v2, v9

    cmpl-float v9, v9, v17

    if-eqz v9, :cond_6

    const/4 v9, 0x1

    goto :goto_8

    :cond_6
    const/4 v9, 0x0

    :goto_8
    iput-boolean v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->primary:Z

    add-int/lit8 v9, v13, 0xb

    aget v9, v2, v9

    cmpl-float v9, v9, v17

    if-eqz v9, :cond_7

    const/4 v9, 0x1

    goto :goto_9

    :cond_7
    const/4 v9, 0x0

    :goto_9
    iput-boolean v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->highlighted:Z

    add-int/lit8 v9, v13, 0xc

    aget v9, v2, v9

    iput v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->width:F

    iget v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    add-int/lit8 v10, v13, 0xe

    aget v10, v2, v10

    sub-float v14, v10, v9

    iget v15, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    cmpl-float v20, v15, v17

    const/high16 v21, 0x40000000    # 2.0f

    if-nez v20, :cond_8

    :goto_a
    move/from16 v20, v16

    goto :goto_b

    :cond_8
    mul-float v20, v4, v21

    cmpl-float v22, v20, v16

    if-lez v22, :cond_9

    goto :goto_a

    :cond_9
    :goto_b
    mul-float v14, v14, v20

    add-float/2addr v9, v14

    iput v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragX:F

    iget v14, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    add-int/lit8 v20, v13, 0xf

    aget v2, v2, v20

    sub-float/2addr v2, v14

    cmpl-float v15, v15, v17

    if-nez v15, :cond_a

    goto :goto_c

    :cond_a
    mul-float v21, v21, v4

    cmpl-float v15, v21, v16

    if-lez v15, :cond_b

    goto :goto_c

    :cond_b
    move/from16 v16, v21

    :goto_c
    mul-float v2, v2, v16

    add-float/2addr v14, v2

    iput v14, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    sub-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget-object v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v9, v9, v20

    iget v10, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->dragY:F

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    add-float/2addr v2, v9

    const v9, 0x3ba3d70a    # 0.005f

    cmpl-float v2, v2, v9

    if-lez v2, :cond_c

    const/4 v2, 0x1

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    :goto_d
    or-int/2addr v2, v7

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    add-int/lit8 v9, v13, 0x10

    aget v9, v7, v9

    float-to-int v9, v9

    iput v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->drag:I

    add-int/lit8 v9, v13, 0x11

    aget v9, v7, v9

    float-to-int v9, v9

    iput v9, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->iconA:I

    add-int/lit8 v13, v13, 0x12

    aget v7, v7, v13

    float-to-int v7, v7

    iput v7, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->iconB:I

    const/4 v7, 0x5

    if-ne v5, v7, :cond_d

    const/16 v18, 0x1

    goto :goto_e

    :cond_d
    const/16 v18, 0x0

    :goto_e
    or-int v8, v8, v18

    iget-boolean v5, v11, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->highlighted:Z

    or-int v7, v2, v5

    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v19

    const/4 v5, 0x0

    goto/16 :goto_1

    :cond_e
    move/from16 v19, v2

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v18, 0x1

    add-int/lit8 v2, v2, -0x1

    :goto_f
    const v4, 0x3b83126f    # 0.004f

    if-ltz v2, :cond_14

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;

    iget-boolean v6, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->live:Z

    if-eqz v6, :cond_f

    move/from16 v9, v16

    goto :goto_10

    :cond_f
    move/from16 v9, v17

    :goto_10
    iget-boolean v10, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->pressed:Z

    if-eqz v10, :cond_10

    if-eqz v6, :cond_10

    move/from16 v6, v16

    goto :goto_11

    :cond_10
    move/from16 v6, v17

    :goto_11
    iget v10, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    sub-float v11, v9, v10

    mul-float v11, v11, v19

    add-float/2addr v10, v11

    iput v10, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    iget v11, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    sub-float v12, v6, v11

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    iput v11, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    sub-float v10, v9, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v4

    if-gtz v10, :cond_12

    iget v10, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    sub-float v10, v6, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v4, v10, v4

    if-lez v4, :cond_11

    goto :goto_12

    :cond_11
    iput v9, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    iput v6, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    goto :goto_13

    :cond_12
    :goto_12
    const/4 v7, 0x1

    :goto_13
    iget-boolean v4, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->live:Z

    if-nez v4, :cond_13

    iget v4, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    cmpl-float v4, v4, v17

    if-nez v4, :cond_13

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->anims:Landroid/util/SparseArray;

    iget v5, v5, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->key:I

    invoke-virtual {v4, v5}, Landroid/util/SparseArray;->remove(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_13
    add-int/lit8 v2, v2, -0x1

    goto :goto_f

    :cond_14
    if-eqz v8, :cond_15

    iget-boolean v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-nez v2, :cond_15

    move/from16 v9, v16

    goto :goto_14

    :cond_15
    move/from16 v9, v17

    :goto_14
    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    sub-float v3, v9, v2

    const v5, 0x3db851ec    # 0.09f

    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->approach(FF)F

    move-result v1

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iput v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    sub-float v1, v9, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v4

    if-lez v1, :cond_16

    const/16 v18, 0x1

    return v18

    :cond_16
    iput v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    return v7
.end method


# virtual methods
.method detach()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->stop()V

    return-void
.end method

.method public doFrame(J)V
    .locals 8

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->running:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchPreview(I[F)I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchDrawList([F)I

    move-result v0

    :goto_0
    mul-int/lit8 v1, v0, 0xf

    add-int/lit8 v1, v1, 0x4

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_3

    iget v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->hintRevision:F

    iget-object v6, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v6, v6, v4

    cmpl-float v2, v2, v6

    if-eqz v2, :cond_3

    iput v6, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->hintRevision:F

    move v2, v5

    :goto_1
    if-ge v2, v3, :cond_2

    iget-object v6, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->hintLabels:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchHint(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move v2, v5

    :goto_2
    const/16 v6, 0xc

    if-ge v2, v6, :cond_3

    iget-object v6, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->promptLabels:[Ljava/lang/String;

    add-int/lit8 v7, v2, 0x3

    invoke-static {v7}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchHint(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    iget v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->shownCount:I

    if-eq v0, v2, :cond_4

    move v2, v4

    goto :goto_3

    :cond_4
    move v2, v5

    :goto_3
    move v6, v5

    :goto_4
    if-ge v6, v1, :cond_6

    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    aget v2, v2, v6

    iget-object v7, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v7, v7, v6

    cmpl-float v2, v2, v7

    if-eqz v2, :cond_5

    move v2, v4

    goto :goto_5

    :cond_5
    move v2, v5

    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_6
    if-eqz v2, :cond_7

    iget-object v4, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    iget-object v6, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    invoke-static {v4, v5, v6, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->shownCount:I

    :cond_7
    iget-object v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->read:[F

    const/4 v4, 0x2

    aget v4, v1, v4

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-lez v6, :cond_8

    aget v1, v1, v3

    cmpl-float v3, v1, v5

    if-lez v3, :cond_8

    iput v4, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowWidth:F

    iput v1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowHeight:F

    :cond_8
    iget-wide v3, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->lastFrame:J

    const-wide/16 v6, 0x0

    cmp-long v1, v3, v6

    if-nez v1, :cond_9

    goto :goto_6

    :cond_9
    sub-long v3, p1, v3

    long-to-float v1, v3

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v3

    const v3, 0x3dcccccd    # 0.1f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    :goto_6
    iput-wide p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->lastFrame:J

    invoke-direct {p0, v0, v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->settle(IF)Z

    move-result p1

    if-nez p1, :cond_a

    if-eqz v2, :cond_b

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_b
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method isEditorOpen()Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorOpen:Z

    return p0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->attached:Z

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->start()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/TouchOverlay;->stop()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->attached:Z

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    cmpl-float v2, v2, v3

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-boolean v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v2, :cond_4

    iget-object v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v13, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v14, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v15, v2, v10

    aget v16, v2, v9

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v2

    int-to-float v2, v2

    move/from16 v17, v2

    invoke-virtual/range {v12 .. v17}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->fit(FFFFF)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_1
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v3, -0xefefec

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    iget v4, v3, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->left:F

    iget v5, v3, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->top:F

    iget v6, v3, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->width:F

    add-float/2addr v6, v4

    iget v3, v3, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->height:F

    add-float/2addr v3, v5

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    iget v3, v2, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->left:F

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->top:F

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const v3, 0x2049454f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    iget v3, v3, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->scale:F

    div-float v3, v8, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v2, v2, v10

    const/high16 v3, 0x41c00000    # 24.0f

    div-float v12, v2, v3

    move v2, v12

    :goto_0
    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v4, v3, v10

    cmpg-float v4, v2, v4

    if-gez v4, :cond_2

    aget v5, v3, v9

    iget-object v6, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v2, v12

    move-object/from16 v1, p1

    goto :goto_0

    :cond_2
    move v3, v12

    :goto_1
    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v2, v1, v9

    cmpg-float v2, v3, v2

    if-gez v2, :cond_3

    aget v4, v1, v10

    iget-object v6, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move v5, v3

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v3, v12

    goto :goto_1

    :cond_3
    move-object/from16 v1, p1

    goto :goto_2

    :cond_4
    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    cmpl-float v4, v2, v3

    if-lez v4, :cond_5

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v4

    invoke-static {v11, v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_5
    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowWidth:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowHeight:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowWidth:F

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->windowHeight:F

    div-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_6
    :goto_2
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v3, v2, v11

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    long-to-double v4, v4

    const-wide v12, 0x41a5752a00000000L    # 1.8E8

    div-double/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v2, v4

    const/high16 v4, 0x3f400000    # 0.75f

    add-float v5, v2, v4

    const v2, 0x3f19999a    # 0.6f

    iget v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->focus:F

    mul-float/2addr v4, v2

    sub-float v6, v8, v4

    move v12, v11

    :goto_3
    if-ge v12, v9, :cond_14

    move v13, v11

    :goto_4
    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v13, v2, :cond_13

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->drawn:Ljava/util/ArrayList;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;

    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->shape:I

    const/4 v14, 0x5

    const/4 v15, 0x1

    move/from16 v16, v7

    if-ne v4, v9, :cond_7

    move v7, v11

    goto :goto_5

    :cond_7
    if-ne v4, v14, :cond_8

    move v7, v10

    goto :goto_5

    :cond_8
    move v7, v15

    :goto_5
    if-eq v7, v12, :cond_9

    move v15, v11

    goto/16 :goto_a

    :cond_9
    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    iget-boolean v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->pressed:Z

    if-eqz v11, :cond_a

    move v11, v8

    goto :goto_6

    :cond_a
    move v11, v6

    :goto_6
    mul-float/2addr v11, v7

    if-eqz v4, :cond_12

    const v18, 0x3eb33333    # 0.35f

    const v19, 0x3dcccccd    # 0.1f

    if-eq v4, v15, :cond_f

    if-eq v4, v10, :cond_e

    if-eq v4, v9, :cond_d

    const/4 v7, 0x4

    if-eq v4, v7, :cond_c

    if-eq v4, v14, :cond_b

    :goto_7
    const/4 v15, 0x0

    goto/16 :goto_a

    :cond_b
    invoke-direct {v0, v1, v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawDrag(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;)V

    goto :goto_7

    :cond_c
    invoke-direct {v0, v1, v2, v3, v11}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawPrompt(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;FF)V

    goto :goto_7

    :cond_d
    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v11, 0x3f6e147b    # 0.93f

    mul-float/2addr v7, v11

    const v11, 0x211f26

    invoke-static {v11, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    sub-float v14, v7, v11

    iget v15, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    const/high16 v18, 0x3f000000    # 0.5f

    mul-float v20, v11, v18

    sub-float v9, v15, v20

    add-float/2addr v7, v11

    mul-float v11, v11, v18

    add-float/2addr v15, v11

    invoke-virtual {v4, v14, v9, v7, v15}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float v9, v7, v19

    mul-float v7, v7, v19

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v7, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    const/4 v7, -0x1

    iget v9, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->show:F

    invoke-static {v7, v9}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float v7, v7, v16

    const/high16 v9, 0x43480000    # 200.0f

    div-float/2addr v7, v9

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->CONTROLLER_TRAY:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->rect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float v2, v2, v16

    div-float/2addr v2, v9

    add-float/2addr v11, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v11, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_e
    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    const v7, 0x3da3d70a    # 0.08f

    iget v9, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->press:F

    mul-float/2addr v9, v7

    const v7, 0x3f6b851f    # 0.92f

    add-float/2addr v9, v7

    mul-float/2addr v4, v9

    add-float v9, v3, v18

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float/2addr v9, v11

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v14, 0xffffff

    mul-float/2addr v7, v9

    invoke-static {v14, v7}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v7

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v11, v4, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    const v14, 0x3db851ec    # 0.09f

    mul-float/2addr v11, v14

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-static {v11, v9}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget v7, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget-object v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_7

    :cond_f
    mul-float v7, v7, v19

    const v4, 0x3f666666    # 0.9f

    add-float/2addr v7, v4

    add-float v9, v3, v18

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float/2addr v9, v11

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    const v14, 0x3e4ccccd    # 0.2f

    mul-float/2addr v14, v9

    const/4 v15, 0x0

    invoke-static {v15, v14}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget v11, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v14, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float/2addr v4, v7

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->fill:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v14, v4, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget v8, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    const v11, 0x3d4ccccd    # 0.05f

    mul-float/2addr v8, v11

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    iget-boolean v8, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->highlighted:Z

    if-eqz v8, :cond_10

    const v11, -0xf37b0

    goto :goto_8

    :cond_10
    move v11, v15

    :goto_8
    if-eqz v8, :cond_11

    move/from16 v17, v5

    goto :goto_9

    :cond_11
    const v17, 0x3f666666    # 0.9f

    :goto_9
    mul-float v8, v17, v9

    invoke-static {v11, v8}, Lcom/thegwchr/fuzzy/TouchOverlay;->alpha(IF)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->x:F

    iget v8, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->y:F

    iget v2, v2, Lcom/thegwchr/fuzzy/TouchOverlay$Anim;->r:F

    mul-float/2addr v2, v7

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->ring:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v8, v2, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_12
    move v4, v11

    const/4 v15, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/TouchOverlay;->drawButton(Landroid/graphics/Canvas;Lcom/thegwchr/fuzzy/TouchOverlay$Anim;FFF)V

    :goto_a
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v11, v15

    move/from16 v7, v16

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x3

    goto/16 :goto_4

    :cond_13
    move/from16 v16, v7

    move v15, v11

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x3

    goto/16 :goto_3

    :cond_14
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editor:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_d

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    const/4 v4, 0x2

    aget v5, v2, v4

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-lez v5, :cond_d

    const/4 v5, 0x3

    aget v2, v2, v5

    cmpg-float v2, v2, v6

    if-gtz v2, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v9, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v10, v2, v4

    aget v11, v2, v5

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v2

    int-to-float v12, v2

    invoke-virtual/range {v7 .. v12}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->fit(FFFFF)Z

    move-result v2

    if-nez v2, :cond_1

    return v3

    :cond_1
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    if-nez v2, :cond_9

    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->dragPointer:I

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {v2, v6}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->sourceX(F)F

    move-result v2

    iget-object v6, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v10

    invoke-virtual {v6, v10}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->sourceY(F)F

    move-result v6

    const v10, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v11, -0x1

    :goto_0
    iget v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shownCount:I

    if-ge v3, v12, :cond_5

    mul-int/lit8 v12, v3, 0xf

    add-int/lit8 v13, v12, 0x4

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    add-int/lit8 v15, v12, 0x8

    aget v14, v14, v15

    float-to-int v14, v14

    if-eq v14, v4, :cond_2

    iget-object v14, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v15

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-virtual {v14, v15, v8}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->contains(FF)Z

    move-result v8

    if-nez v8, :cond_3

    :cond_2
    move/from16 v16, v5

    move/from16 v17, v6

    goto :goto_1

    :cond_3
    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v14, v8, v13

    sub-float v14, v2, v14

    float-to-double v14, v14

    add-int/lit8 v16, v12, 0x5

    aget v8, v8, v16

    sub-float v8, v6, v8

    move/from16 v16, v5

    move/from16 v17, v6

    float-to-double v5, v8

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    iget-object v6, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    add-int/lit8 v12, v12, 0x6

    aget v6, v6, v12

    const v8, 0x3fa66666    # 1.3f

    mul-float/2addr v6, v8

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_4

    cmpg-float v6, v5, v10

    if-gez v6, :cond_4

    move v10, v5

    move v11, v13

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v16

    move/from16 v6, v17

    goto :goto_0

    :cond_5
    move/from16 v16, v5

    move/from16 v17, v6

    if-gez v11, :cond_6

    const/4 v8, -0x1

    goto :goto_2

    :cond_6
    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    add-int/lit8 v3, v11, 0x3

    aget v1, v1, v3

    float-to-int v8, v1

    :goto_2
    iput v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    if-ltz v8, :cond_7

    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v3, v1, v11

    aget v4, v1, v4

    div-float v4, v3, v4

    iput v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedX:F

    add-int/2addr v11, v9

    aget v4, v1, v11

    aget v1, v1, v16

    div-float v1, v4, v1

    iput v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedY:F

    sub-float/2addr v2, v3

    iput v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->offsetX:F

    sub-float v6, v17, v4

    iput v6, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->offsetY:F

    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewContext:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":size"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedScale:F

    :cond_7
    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectionChanged:Ljava/lang/Runnable;

    if-eqz v1, :cond_8

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_8
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return v9

    :cond_9
    move/from16 v16, v5

    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->dragPointer:I

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    if-ne v5, v4, :cond_a

    if-ltz v2, :cond_a

    iget v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedIcon:I

    if-ltz v5, :cond_a

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v8

    invoke-virtual {v5, v8}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->sourceX(F)F

    move-result v5

    iget v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->offsetX:F

    sub-float/2addr v5, v8

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v4, v8, v4

    div-float/2addr v5, v4

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedX:F

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->previewTransform:Lcom/thegwchr/fuzzy/TouchPreviewTransform;

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {v4, v2}, Lcom/thegwchr/fuzzy/TouchPreviewTransform;->sourceY(F)F

    move-result v2

    iget v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->offsetY:F

    sub-float/2addr v2, v4

    iget-object v4, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->shown:[F

    aget v4, v4, v16

    div-float/2addr v2, v4

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->selectedY:F

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;->configureSelected(Z)V

    :cond_a
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-eq v2, v9, :cond_b

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    move/from16 v3, v16

    if-eq v2, v3, :cond_b

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_c

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->dragPointer:I

    if-ne v1, v2, :cond_c

    :cond_b
    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/TouchOverlay;->configureSelected(Z)V

    const/4 v1, -0x1

    iput v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->dragPointer:I

    :cond_c
    return v9

    :cond_d
    :goto_3
    return v3
.end method

.method showEditor()V
    .locals 24

    move-object/from16 v0, p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorOpen:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->nativeTouchEditor(IIIFFF)Z

    new-instance v4, Lcom/thegwchr/fuzzy/TouchOverlay;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v4, v5, v3}, Lcom/thegwchr/fuzzy/TouchOverlay;-><init>(Landroid/app/Activity;Z)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    check-cast v5, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->TOUCH_LAYOUT:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v10, 0x41d00000    # 26.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/ScrollView;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-direct {v10, v11}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v7, v10, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    iget v11, v11, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v14, 0x2bc

    if-ge v11, v14, :cond_0

    const/high16 v11, 0x43870000    # 270.0f

    goto :goto_0

    :cond_0
    const/high16 v11, 0x43a50000    # 330.0f

    :goto_0
    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v14

    iget v14, v14, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v14, v14

    const v15, 0x3f51eb85    # 0.82f

    mul-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const v15, 0x800035

    invoke-direct {v10, v11, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41800000    # 16.0f

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v14

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v15

    invoke-virtual {v10, v2, v14, v15, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v6, v7, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v10, Lcom/thegwchr/fuzzy/TouchOverlay;->CONTEXTS:[I

    array-length v10, v10

    new-array v10, v10, [Ljava/lang/String;

    move v14, v2

    :goto_1
    sget-object v15, Lcom/thegwchr/fuzzy/TouchOverlay;->CONTEXTS:[I

    array-length v15, v15

    if-ge v14, v15, :cond_1

    sget-object v15, Lcom/thegwchr/fuzzy/Tr;->LAYOUTS:[[Ljava/lang/String;

    aget-object v15, v15, v14

    sget v16, Lcom/thegwchr/fuzzy/Tr;->LANGUAGE:I

    aget-object v15, v15, v16

    aput-object v15, v10, v14

    add-int/2addr v14, v3

    goto :goto_1

    :cond_1
    sget-object v14, Lcom/thegwchr/fuzzy/Tr;->OFF_UPPER:[Ljava/lang/String;

    invoke-static {v14}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    sget-object v15, Lcom/thegwchr/fuzzy/Tr;->ON_UPPER:[Ljava/lang/String;

    invoke-static {v15}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    filled-new-array {v14, v15}, [Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v17, Lcom/thegwchr/fuzzy/Tr;->LAYOUT_UPPER:[Ljava/lang/String;

    invoke-static/range {v17 .. v17}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v15, v11, v13, v10, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V

    new-instance v10, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v13, Lcom/thegwchr/fuzzy/Tr;->SELECT_CONTROL:[Ljava/lang/String;

    invoke-static {v13}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v10, v11, v13}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v11, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object v13, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v17, Lcom/thegwchr/fuzzy/Tr;->SIZE:[Ljava/lang/String;

    invoke-static/range {v17 .. v17}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const v12, 0x3ea8f5c3    # 0.33f

    invoke-direct {v11, v13, v8, v12}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;F)V

    invoke-virtual {v11, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    new-instance v8, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    iget-object v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v13, Lcom/thegwchr/fuzzy/Tr;->SHOW_MORE:[Ljava/lang/String;

    invoke-static {v13}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    const-string v3, "show_more"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {v8, v12, v13, v14, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V

    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    iget-object v3, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->STEERING:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-object v13, Lcom/thegwchr/fuzzy/Tr;->STEERING_ANALOG:[Ljava/lang/String;

    invoke-static {v13}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    sget-object v18, Lcom/thegwchr/fuzzy/Tr;->STEERING_BUTTONS:[Ljava/lang/String;

    invoke-static/range {v18 .. v18}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v13, v2}, [Ljava/lang/String;

    move-result-object v2

    iget-object v13, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    move-object/from16 v18, v5

    const-string v5, "steering_buttons"

    move-object/from16 v20, v8

    const/4 v8, 0x0

    invoke-interface {v13, v5, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-direct {v1, v3, v12, v2, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V

    invoke-virtual/range {v18 .. v18}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->gyroAvailable()Z

    move-result v2

    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    if-eqz v2, :cond_2

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->GYRO_AIM:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_2
    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->GYRO_NONE:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_2
    if-eqz v2, :cond_3

    iget-object v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    const-string v13, "gyro_aim"

    move-object/from16 v21, v1

    const/4 v1, 0x0

    invoke-interface {v12, v13, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    move-object/from16 v21, v1

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-direct {v3, v5, v8, v14, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    new-instance v1, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->GYRO_SENS:[Ljava/lang/String;

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    const-string v12, "gyro_sensitivity"

    const/high16 v13, 0x40000000    # 2.0f

    invoke-interface {v8, v12, v13}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    const/high16 v14, 0x42c80000    # 100.0f

    mul-float/2addr v8, v14

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->layouts:Landroid/content/SharedPreferences;

    invoke-interface {v8, v12, v13}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v8

    const/high16 v12, 0x3e800000    # 0.25f

    sub-float/2addr v8, v12

    const/high16 v12, 0x40f80000    # 7.75f

    div-float/2addr v8, v12

    invoke-direct {v1, v2, v5, v8}, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;F)V

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->index()I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_5

    move v2, v5

    goto :goto_4

    :cond_5
    const/4 v2, 0x0

    :goto_4
    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    iget-object v8, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->RESET_LAYOUT:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v2, v8, v12}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const/16 v8, 0x8

    new-array v12, v8, [Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const/16 v19, 0x0

    aput-object v15, v12, v19

    aput-object v10, v12, v5

    const/4 v5, 0x2

    aput-object v11, v12, v5

    const/4 v5, 0x3

    aput-object v20, v12, v5

    const/4 v5, 0x4

    aput-object v21, v12, v5

    const/4 v5, 0x5

    aput-object v3, v12, v5

    const/4 v5, 0x6

    aput-object v1, v12, v5

    const/4 v5, 0x7

    aput-object v2, v12, v5

    invoke-static {v12}, Lcom/thegwchr/fuzzy/GtaFrontend;->selectable([Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    const/4 v5, 0x0

    :goto_5
    const/16 v8, 0x8

    if-ge v5, v8, :cond_6

    aget-object v14, v12, v5

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v22, v5

    move-object/from16 v23, v12

    const/4 v5, -0x1

    const/4 v12, -0x2

    invoke-direct {v8, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v13}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v5

    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v14, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x1

    add-int/lit8 v8, v22, 0x1

    move v5, v8

    move-object/from16 v12, v23

    goto :goto_5

    :cond_6
    const/4 v5, 0x1

    invoke-virtual {v15, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    iget-object v5, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->GUIDANCE:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\n\n"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->SAVED_AUTO:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v9, v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lcom/thegwchr/fuzzy/TouchOverlay$1;

    invoke-direct {v5, v0, v4}, Lcom/thegwchr/fuzzy/TouchOverlay$1;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;)V

    const/4 v8, 0x1

    new-array v8, v8, [Landroid/app/Dialog;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    iget-object v12, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v13, Lcom/thegwchr/fuzzy/Tr;->LAYOUT_UPPER:[Ljava/lang/String;

    invoke-static {v13}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcom/thegwchr/fuzzy/TouchOverlay$2;

    invoke-direct {v14, v0, v7}, Lcom/thegwchr/fuzzy/TouchOverlay$2;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Landroid/widget/LinearLayout;)V

    const-string v7, "Y"

    invoke-static {v12, v7, v13, v14}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v7

    filled-new-array {v7}, [Landroid/view/View;

    move-result-object v7

    const/16 v19, 0x0

    aget-object v7, v7, v19

    invoke-static {v9, v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->RESET_LAYOUT:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "X"

    invoke-static {v7, v13, v12, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v7

    invoke-static {v9, v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->DONE:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/Tr;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcom/thegwchr/fuzzy/TouchOverlay$3;

    invoke-direct {v13, v0, v8}, Lcom/thegwchr/fuzzy/TouchOverlay$3;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;[Landroid/app/Dialog;)V

    const-string v14, "B"

    invoke-static {v7, v14, v12, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v7

    invoke-static {v9, v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v12, 0x31

    const/4 v13, -0x2

    invoke-direct {v7, v13, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v12, 0x41800000    # 16.0f

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/TouchOverlay;->dp(F)I

    move-result v12

    iput v12, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v6, v9, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$4;

    invoke-direct {v7, v0, v4, v11, v10}, Lcom/thegwchr/fuzzy/TouchOverlay$4;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    iput-object v7, v4, Lcom/thegwchr/fuzzy/TouchOverlay;->selectionChanged:Ljava/lang/Runnable;

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$5;

    invoke-direct {v7, v0, v4}, Lcom/thegwchr/fuzzy/TouchOverlay$5;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;)V

    iput-object v7, v15, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$6;

    invoke-direct {v7, v0, v4, v11}, Lcom/thegwchr/fuzzy/TouchOverlay$6;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;)V

    iput-object v7, v11, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$7;

    invoke-direct {v7, v0}, Lcom/thegwchr/fuzzy/TouchOverlay$7;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;)V

    move-object/from16 v9, v20

    iput-object v7, v9, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$8;

    invoke-direct {v7, v0, v4}, Lcom/thegwchr/fuzzy/TouchOverlay$8;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;)V

    move-object/from16 v9, v21

    iput-object v7, v9, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v7, Lcom/thegwchr/fuzzy/TouchOverlay$9;

    move-object/from16 v9, v18

    invoke-direct {v7, v0, v1, v9}, Lcom/thegwchr/fuzzy/TouchOverlay$9;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v7, v3, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v3, Lcom/thegwchr/fuzzy/TouchOverlay$10;

    invoke-direct {v3, v0, v1, v9}, Lcom/thegwchr/fuzzy/TouchOverlay$10;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V

    iput-object v3, v1, Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$SliderRow$Listener;

    new-instance v1, Lcom/thegwchr/fuzzy/TouchOverlay$11;

    invoke-direct {v1, v0, v5}, Lcom/thegwchr/fuzzy/TouchOverlay$11;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->activity:Landroid/app/Activity;

    const/high16 v2, -0x1000000

    invoke-static {v1, v6, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v1

    const/16 v19, 0x0

    aput-object v1, v8, v19

    iput-object v1, v0, Lcom/thegwchr/fuzzy/TouchOverlay;->editorDialog:Landroid/app/Dialog;

    new-instance v2, Lcom/thegwchr/fuzzy/TouchOverlay$12;

    invoke-direct {v2, v0, v4}, Lcom/thegwchr/fuzzy/TouchOverlay$12;-><init>(Lcom/thegwchr/fuzzy/TouchOverlay;Lcom/thegwchr/fuzzy/TouchOverlay;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    aget-object v0, v8, v19

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method start()V
    .locals 1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->running:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->attached:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->running:Z

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method stop()V
    .locals 1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->running:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/TouchOverlay;->running:Z

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method
