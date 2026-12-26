.class final Lcom/openiv/gtavloader/NSCyberMatrix;
.super Ljava/lang/Object;


# instance fields
.field private cur:F

.field private gear:I

.field private mph:Z

.field private path:Landroid/graphics/Path;

.field private pt:Landroid/graphics/Paint;

.field private rc:Landroid/graphics/RectF;

.field private rpm:F

.field private rpmPercent:I

.field private valid:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string v1, "sans-serif-condensed"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iput-object v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->pt:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->rc:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->path:Landroid/graphics/Path;

    return-void
.end method

.method private bar(Landroid/graphics/Canvas;)V
    .locals 10

    iget v8, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->rpmPercent:I

    move-object v0, p0

    move-object v1, p1

    const-string v2, "RPM"

    const v3, 0x41880000    # 17.0f

    const v4, 0x42580000    # 54.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/16 v9, 0x5

    if-lt v8, v9, :cond_0

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42040000    # 33.0f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42166666    # 37.6f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42040000    # 33.0f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42166666    # 37.6f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_0
    const/16 v9, 0xa

    if-lt v8, v9, :cond_1

    move-object v0, p0

    move-object v1, p1

    const v2, 0x421a999a    # 38.65f

    const v3, 0x42380000    # 46.0f

    const v4, 0x422d0000    # 43.25f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_1

    :cond_1
    move-object v0, p0

    move-object v1, p1

    const v2, 0x421a999a    # 38.65f

    const v3, 0x42380000    # 46.0f

    const v4, 0x422d0000    # 43.25f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_1
    const/16 v9, 0xf

    if-lt v8, v9, :cond_2

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42313333    # 44.3f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4243999a    # 48.9f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_2

    :cond_2
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42313333    # 44.3f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4243999a    # 48.9f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_2
    const/16 v9, 0x14

    if-lt v8, v9, :cond_3

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4247cccd    # 49.95f

    const v3, 0x42380000    # 46.0f

    const v4, 0x425a3333    # 54.55f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_3

    :cond_3
    move-object v0, p0

    move-object v1, p1

    const v2, 0x4247cccd    # 49.95f

    const v3, 0x42380000    # 46.0f

    const v4, 0x425a3333    # 54.55f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_3
    const/16 v9, 0x19

    if-lt v8, v9, :cond_4

    move-object v0, p0

    move-object v1, p1

    const v2, 0x425e6666    # 55.6f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4270cccd    # 60.2f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_4

    :cond_4
    move-object v0, p0

    move-object v1, p1

    const v2, 0x425e6666    # 55.6f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4270cccd    # 60.2f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_4
    const/16 v9, 0x1e

    if-lt v8, v9, :cond_5

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42750000    # 61.25f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4283b333    # 65.85f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_5

    :cond_5
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42750000    # 61.25f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4283b333    # 65.85f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_5
    const/16 v9, 0x23

    if-lt v8, v9, :cond_6

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4285cccd    # 66.9f

    const v3, 0x42380000    # 46.0f

    const v4, 0x428f0000    # 71.5f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_6

    :cond_6
    move-object v0, p0

    move-object v1, p1

    const v2, 0x4285cccd    # 66.9f

    const v3, 0x42380000    # 46.0f

    const v4, 0x428f0000    # 71.5f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_6
    const/16 v9, 0x28

    if-lt v8, v9, :cond_7

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4291199a    # 72.55f

    const v3, 0x42380000    # 46.0f

    const v4, 0x429a4ccd    # 77.15f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_7

    :cond_7
    move-object v0, p0

    move-object v1, p1

    const v2, 0x4291199a    # 72.55f

    const v3, 0x42380000    # 46.0f

    const v4, 0x429a4ccd    # 77.15f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_7
    const/16 v9, 0x2d

    if-lt v8, v9, :cond_8

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429c6666    # 78.2f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42a5999a    # 82.8f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_8

    :cond_8
    move-object v0, p0

    move-object v1, p1

    const v2, 0x429c6666    # 78.2f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42a5999a    # 82.8f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_8
    const/16 v9, 0x32

    if-lt v8, v9, :cond_9

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a7b333    # 83.85f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42b0e666    # 88.45f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_9

    :cond_9
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a7b333    # 83.85f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42b0e666    # 88.45f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_9
    const/16 v9, 0x37

    if-lt v8, v9, :cond_a

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42b30000    # 89.5f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42bc3333    # 94.1f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_a

    :cond_a
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42b30000    # 89.5f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42bc3333    # 94.1f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_a
    const/16 v9, 0x3c

    if-lt v8, v9, :cond_b

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42be4ccd    # 95.15f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42c78000    # 99.75f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_b

    :cond_b
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42be4ccd    # 95.15f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42c78000    # 99.75f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_b
    const/16 v9, 0x41

    if-lt v8, v9, :cond_c

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c9999a    # 100.8f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42d2cccd    # 105.4f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_c

    :cond_c
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c9999a    # 100.8f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42d2cccd    # 105.4f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_c
    const/16 v9, 0x46

    if-lt v8, v9, :cond_d

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42d4e666    # 106.45f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42de199a    # 111.05f

    const v5, 0x42580000    # 54.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_d

    :cond_d
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42d4e666    # 106.45f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42de199a    # 111.05f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_d
    const/16 v9, 0x4b

    if-lt v8, v9, :cond_e

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e03333    # 112.1f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42e96666    # 116.7f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_e

    :cond_e
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e03333    # 112.1f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42e96666    # 116.7f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_e
    const/16 v9, 0x50

    if-lt v8, v9, :cond_f

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42eb8000    # 117.75f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42f4b333    # 122.35f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_f

    :cond_f
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42eb8000    # 117.75f

    const v3, 0x42380000    # 46.0f

    const v4, 0x42f4b333    # 122.35f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_f
    const/16 v9, 0x55

    if-lt v8, v9, :cond_10

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f6cccd    # 123.4f

    const v3, 0x42380000    # 46.0f

    const v4, 0x43000000    # 128.0f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_10

    :cond_10
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f6cccd    # 123.4f

    const v3, 0x42380000    # 46.0f

    const v4, 0x43000000    # 128.0f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_10
    const/16 v9, 0x5a

    if-lt v8, v9, :cond_11

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43010ccd    # 129.05f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4305a666    # 133.65f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_11

    :cond_11
    move-object v0, p0

    move-object v1, p1

    const v2, 0x43010ccd    # 129.05f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4305a666    # 133.65f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_11
    const/16 v9, 0x5f

    if-lt v8, v9, :cond_12

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4306b333    # 134.7f

    const v3, 0x42380000    # 46.0f

    const v4, 0x430b4ccd    # 139.3f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_12

    :cond_12
    move-object v0, p0

    move-object v1, p1

    const v2, 0x4306b333    # 134.7f

    const v3, 0x42380000    # 46.0f

    const v4, 0x430b4ccd    # 139.3f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_12
    const/16 v9, 0x64

    if-lt v8, v9, :cond_13

    move-object v0, p0

    move-object v1, p1

    const v2, 0x430c599a    # 140.35f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4310f333    # 144.95f

    const v5, 0x42580000    # 54.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_13

    :cond_13
    move-object v0, p0

    move-object v1, p1

    const v2, 0x430c599a    # 140.35f

    const v3, 0x42380000    # 46.0f

    const v4, 0x4310f333    # 144.95f

    const v5, 0x42580000    # 54.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_13
    if-ltz v8, :cond_14

    const-string v8, "--"

    goto :goto_14

    :cond_14
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_14
    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    const v3, 0x431b0000    # 155.0f

    const v4, 0x42580000    # 54.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "0"

    const v3, 0x42040000    # 33.0f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xab927d

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "20"

    const v3, 0x425d999a    # 55.4f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xab927d

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "40"

    const v3, 0x429b999a    # 77.8f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xab927d

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "60"

    const v3, 0x42c86666    # 100.2f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xab927d

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "80"

    const v3, 0x42f53333    # 122.6f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "100"

    const v3, 0x43110000    # 145.0f

    const v4, 0x42700000    # 60.0f

    const v5, 0x40a66666    # 5.2f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method private digits(Landroid/graphics/Canvas;)V
    .locals 10

    iget v8, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->cur:F

    float-to-int v8, v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    const v3, 0x42780000    # 62.0f

    const v4, 0x421c0000    # 39.0f

    const v5, 0x421c0000    # 39.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "KM/H"

    const v3, 0x42d40000    # 106.0f

    const v4, 0x42140000    # 37.0f

    const v5, 0x41000000    # 8.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41700000    # 15.0f

    const v3, 0x422c0000    # 43.0f

    const v4, 0x42e20000    # 113.0f

    const v5, 0x422c0000    # 43.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f20000    # 121.0f

    const v3, 0x41500000    # 13.0f

    const v4, 0x42f20000    # 121.0f

    const v5, 0x42280000    # 42.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    return-void
.end method

.method private gearDisplay(Landroid/graphics/Canvas;)V
    .locals 10

    iget v8, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->gear:I

    if-ltz v8, :cond_0

    const-string v9, "-"

    goto :goto_0

    :cond_0
    if-nez v8, :cond_1

    const-string v9, "N"

    goto :goto_0

    :cond_1
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    :goto_0
    move-object v0, p0

    move-object v1, p1

    const-string v2, "GEAR"

    const v3, 0x43110000    # 145.0f

    const v4, 0x41880000    # 17.0f

    const v5, 0x41000000    # 8.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, v9

    const v3, 0x43110000    # 145.0f

    const v4, 0x42200000    # 40.0f

    const v5, 0x41e00000    # 28.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41a00000    # 20.0f

    const v3, 0x427c0000    # 63.0f

    const v4, 0x43160000    # 150.0f

    const v5, 0x427c0000    # 63.0f

    const v6, -0xda5397

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    const/16 v9, 0x0

    if-ne v8, v9, :cond_2

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x41f80000    # 31.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x41f80000    # 31.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "N"

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_1

    :cond_2
    move-object v0, p0

    move-object v1, p1

    const-string v2, "N"

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_1
    const/16 v9, 0x1

    if-ne v8, v9, :cond_3

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42080000    # 34.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42380000    # 46.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42080000    # 34.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42380000    # 46.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "1"

    const v3, 0x42200000    # 40.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_2

    :cond_3
    move-object v0, p0

    move-object v1, p1

    const-string v2, "1"

    const v3, 0x42200000    # 40.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_2
    const/16 v9, 0x2

    if-ne v8, v9, :cond_4

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42440000    # 49.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42740000    # 61.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42440000    # 49.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42740000    # 61.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "2"

    const v3, 0x425c0000    # 55.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_3

    :cond_4
    move-object v0, p0

    move-object v1, p1

    const-string v2, "2"

    const v3, 0x425c0000    # 55.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_3
    const/16 v9, 0x3

    if-ne v8, v9, :cond_5

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42800000    # 64.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42980000    # 76.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42800000    # 64.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42980000    # 76.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "3"

    const v3, 0x428c0000    # 70.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_4

    :cond_5
    move-object v0, p0

    move-object v1, p1

    const-string v2, "3"

    const v3, 0x428c0000    # 70.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_4
    const/16 v9, 0x4

    if-ne v8, v9, :cond_6

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429e0000    # 79.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42b60000    # 91.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429e0000    # 79.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42b60000    # 91.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "4"

    const v3, 0x42aa0000    # 85.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_5

    :cond_6
    move-object v0, p0

    move-object v1, p1

    const-string v2, "4"

    const v3, 0x42aa0000    # 85.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_5
    const/16 v9, 0x5

    if-ne v8, v9, :cond_7

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42bc0000    # 94.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42d40000    # 106.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42bc0000    # 94.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42d40000    # 106.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "5"

    const v3, 0x42c80000    # 100.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_6

    :cond_7
    move-object v0, p0

    move-object v1, p1

    const-string v2, "5"

    const v3, 0x42c80000    # 100.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_6
    const/16 v9, 0x6

    if-ne v8, v9, :cond_8

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42da0000    # 109.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42f20000    # 121.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42da0000    # 109.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42f20000    # 121.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "6"

    const v3, 0x42e60000    # 115.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_7

    :cond_8
    move-object v0, p0

    move-object v1, p1

    const-string v2, "6"

    const v3, 0x42e60000    # 115.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_7
    const/16 v9, 0x7

    if-ne v8, v9, :cond_9

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f80000    # 124.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x43080000    # 136.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f80000    # 124.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x43080000    # 136.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "7"

    const v3, 0x43020000    # 130.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_8

    :cond_9
    move-object v0, p0

    move-object v1, p1

    const-string v2, "7"

    const v3, 0x43020000    # 130.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_8
    const/16 v9, 0x8

    if-ne v8, v9, :cond_a

    move-object v0, p0

    move-object v1, p1

    const v2, 0x430b0000    # 139.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x43170000    # 151.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30ffc5d7

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x430b0000    # 139.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x43170000    # 151.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "8"

    const v3, 0x43110000    # 145.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_9

    :cond_a
    move-object v0, p0

    move-object v1, p1

    const-string v2, "8"

    const v3, 0x43110000    # 145.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x390026

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_9
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFFI)V
    .locals 7

    iget-object v5, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->pt:Landroid/graphics/Paint;

    invoke-virtual {v5, p6}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x3f99999a    # 1.2f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private panel(Landroid/graphics/Canvas;)V
    .locals 10

    iget-object v8, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->path:Landroid/graphics/Path;

    invoke-virtual {v8}, Landroid/graphics/Path;->rewind()V

    const v2, 0x40000000    # 2.0f

    const v3, 0x41980000    # 19.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const v2, 0x41900000    # 18.0f

    const v3, 0x40400000    # 3.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x42d60000    # 107.0f

    const v3, 0x40400000    # 3.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x42e40000    # 114.0f

    const v3, 0x40c00000    # 6.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x431f0000    # 159.0f

    const v3, 0x40c00000    # 6.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x43280000    # 168.0f

    const v3, 0x41700000    # 15.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x43280000    # 168.0f

    const v3, 0x426c0000    # 59.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x43190000    # 153.0f

    const v3, 0x42960000    # 75.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x42ec0000    # 118.0f

    const v3, 0x42960000    # 75.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x42e00000    # 112.0f

    const v3, 0x429e0000    # 79.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x41980000    # 19.0f

    const v3, 0x429e0000    # 79.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x40000000    # 2.0f

    const v3, 0x42820000    # 65.0f

    invoke-virtual {v8, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    iget-object v9, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->pt:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, -0x24f7f2e5

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x40000000    # 2.0f

    const v3, 0x41980000    # 19.0f

    const v4, 0x41900000    # 18.0f

    const v5, 0x40400000    # 3.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41900000    # 18.0f

    const v3, 0x40400000    # 3.0f

    const v4, 0x42d60000    # 107.0f

    const v5, 0x40400000    # 3.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42d60000    # 107.0f

    const v3, 0x40400000    # 3.0f

    const v4, 0x42e40000    # 114.0f

    const v5, 0x40c00000    # 6.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e40000    # 114.0f

    const v3, 0x40c00000    # 6.0f

    const v4, 0x431f0000    # 159.0f

    const v5, 0x40c00000    # 6.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x431f0000    # 159.0f

    const v3, 0x40c00000    # 6.0f

    const v4, 0x43280000    # 168.0f

    const v5, 0x41700000    # 15.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43280000    # 168.0f

    const v3, 0x41700000    # 15.0f

    const v4, 0x43280000    # 168.0f

    const v5, 0x426c0000    # 59.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43280000    # 168.0f

    const v3, 0x426c0000    # 59.0f

    const v4, 0x43190000    # 153.0f

    const v5, 0x42960000    # 75.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43190000    # 153.0f

    const v3, 0x42960000    # 75.0f

    const v4, 0x42ec0000    # 118.0f

    const v5, 0x42960000    # 75.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42ec0000    # 118.0f

    const v3, 0x42960000    # 75.0f

    const v4, 0x42e00000    # 112.0f

    const v5, 0x429e0000    # 79.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e00000    # 112.0f

    const v3, 0x429e0000    # 79.0f

    const v4, 0x41980000    # 19.0f

    const v5, 0x429e0000    # 79.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x429e0000    # 79.0f

    const v4, 0x40000000    # 2.0f

    const v5, 0x42820000    # 65.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x40000000    # 2.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x40000000    # 2.0f

    const v5, 0x41980000    # 19.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41a80000    # 21.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x41c00000    # 24.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41d00000    # 26.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x41e80000    # 29.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41f80000    # 31.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x42080000    # 34.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42100000    # 36.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x421c0000    # 39.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0xda5397

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e80000    # 116.0f

    const v3, 0x41100000    # 9.0f

    const v4, 0x43190000    # 153.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0xff1759

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41100000    # 9.0f

    const v3, 0x42740000    # 61.0f

    const v4, 0x41880000    # 17.0f

    const v5, 0x428a0000    # 69.0f

    const v6, -0xbd00bb

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSCyberMatrix;->line(Landroid/graphics/Canvas;FFFFI)V

    return-void
.end method

.method private rect(Landroid/graphics/Canvas;FFFFI)V
    .locals 7

    iget-object v5, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->pt:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v5, p6}, Landroid/graphics/Paint;->setColor(I)V

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .locals 5

    iget-object v4, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->pt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v4, p6}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v4, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    invoke-virtual/range {v0 .. v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public render(Landroid/graphics/Canvas;IZ)V
    .locals 8

    and-int/lit16 v0, p2, 0x3ff

    int-to-float v0, v0

    iput v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->cur:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->valid:Z

    ushr-int/lit8 v0, p2, 0xa

    and-int/lit8 v0, v0, 0xf

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->gear:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    ushr-int/lit8 v1, p2, 0xe

    and-int/lit8 v1, v1, 0x7f

    const/16 v2, 0x64

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    iput v1, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->rpmPercent:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d79db23    # 0.061f

    mul-float/2addr v1, v2

    const v2, 0x3f666666    # 0.9f

    add-float/2addr v1, v2

    iput v1, p0, Lcom/openiv/gtavloader/NSCyberMatrix;->rpm:F

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const v0, 0x0

    const v1, 0x41700000    # 15.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const v0, 0x3f34b4b5

    const v1, 0x3f34b4b5

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    if-eqz p3, :cond_1

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSCyberMatrix;->panel(Landroid/graphics/Canvas;)V

    :cond_1
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSCyberMatrix;->digits(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSCyberMatrix;->bar(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSCyberMatrix;->gearDisplay(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
