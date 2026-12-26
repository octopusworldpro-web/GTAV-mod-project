.class final Lcom/openiv/gtavloader/NSVioletCircuit;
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

    iput-object v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->pt:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->rc:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->path:Landroid/graphics/Path;

    return-void
.end method

.method private bar(Landroid/graphics/Canvas;)V
    .locals 10

    iget v8, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->rpmPercent:I

    move-object v0, p0

    move-object v1, p1

    const-string v2, "RPM"

    const v3, 0x42d20000    # 105.0f

    const v4, 0x41200000    # 10.0f

    const v5, 0x40d00000    # 6.5f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    const/16 v9, 0xa

    if-lt v8, v9, :cond_0

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c00000    # 96.0f

    const v3, 0x42540000    # 53.0f

    const v4, 0x42e40000    # 114.0f

    const v5, 0x42600000    # 56.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c00000    # 96.0f

    const v3, 0x42540000    # 53.0f

    const v4, 0x42e40000    # 114.0f

    const v5, 0x42600000    # 56.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_0
    const/16 v9, 0x14

    if-lt v8, v9, :cond_1

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c08000    # 96.25f

    const v3, 0x42440000    # 49.0f

    const v4, 0x42e48000    # 114.25f

    const v5, 0x42500000    # 52.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_1

    :cond_1
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c08000    # 96.25f

    const v3, 0x42440000    # 49.0f

    const v4, 0x42e48000    # 114.25f

    const v5, 0x42500000    # 52.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_1
    const/16 v9, 0x1e

    if-lt v8, v9, :cond_2

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c10000    # 96.5f

    const v3, 0x42340000    # 45.0f

    const v4, 0x42e50000    # 114.5f

    const v5, 0x42400000    # 48.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_2

    :cond_2
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c10000    # 96.5f

    const v3, 0x42340000    # 45.0f

    const v4, 0x42e50000    # 114.5f

    const v5, 0x42400000    # 48.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_2
    const/16 v9, 0x28

    if-lt v8, v9, :cond_3

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c18000    # 96.75f

    const v3, 0x42240000    # 41.0f

    const v4, 0x42e58000    # 114.75f

    const v5, 0x42300000    # 44.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_3

    :cond_3
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c18000    # 96.75f

    const v3, 0x42240000    # 41.0f

    const v4, 0x42e58000    # 114.75f

    const v5, 0x42300000    # 44.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_3
    const/16 v9, 0x32

    if-lt v8, v9, :cond_4

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c20000    # 97.0f

    const v3, 0x42140000    # 37.0f

    const v4, 0x42e60000    # 115.0f

    const v5, 0x42200000    # 40.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_4

    :cond_4
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c20000    # 97.0f

    const v3, 0x42140000    # 37.0f

    const v4, 0x42e60000    # 115.0f

    const v5, 0x42200000    # 40.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_4
    const/16 v9, 0x3c

    if-lt v8, v9, :cond_5

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c28000    # 97.25f

    const v3, 0x42040000    # 33.0f

    const v4, 0x42e68000    # 115.25f

    const v5, 0x42100000    # 36.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_5

    :cond_5
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c28000    # 97.25f

    const v3, 0x42040000    # 33.0f

    const v4, 0x42e68000    # 115.25f

    const v5, 0x42100000    # 36.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_5
    const/16 v9, 0x46

    if-lt v8, v9, :cond_6

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c30000    # 97.5f

    const v3, 0x41e80000    # 29.0f

    const v4, 0x42e70000    # 115.5f

    const v5, 0x42000000    # 32.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_6

    :cond_6
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c30000    # 97.5f

    const v3, 0x41e80000    # 29.0f

    const v4, 0x42e70000    # 115.5f

    const v5, 0x42000000    # 32.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_6
    const/16 v9, 0x50

    if-lt v8, v9, :cond_7

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c38000    # 97.75f

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42e78000    # 115.75f

    const v5, 0x41e00000    # 28.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_7

    :cond_7
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c38000    # 97.75f

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42e78000    # 115.75f

    const v5, 0x41e00000    # 28.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_7
    const/16 v9, 0x5a

    if-lt v8, v9, :cond_8

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c40000    # 98.0f

    const v3, 0x41a80000    # 21.0f

    const v4, 0x42e80000    # 116.0f

    const v5, 0x41c00000    # 24.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_8

    :cond_8
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c40000    # 98.0f

    const v3, 0x41a80000    # 21.0f

    const v4, 0x42e80000    # 116.0f

    const v5, 0x41c00000    # 24.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_8
    const/16 v9, 0x64

    if-lt v8, v9, :cond_9

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c48000    # 98.25f

    const v3, 0x41880000    # 17.0f

    const v4, 0x42e88000    # 116.25f

    const v5, 0x41a00000    # 20.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    goto :goto_9

    :cond_9
    move-object v0, p0

    move-object v1, p1

    const v2, 0x42c48000    # 98.25f

    const v3, 0x41880000    # 17.0f

    const v4, 0x42e88000    # 116.25f

    const v5, 0x41a00000    # 20.0f

    const v6, -0x66bfae94

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    :goto_9
    if-ltz v8, :cond_a

    const-string v8, "--"

    goto :goto_a

    :cond_a
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_a
    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    const v3, 0x42d40000    # 106.0f

    const v4, 0x42740000    # 61.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method private digits(Landroid/graphics/Canvas;)V
    .locals 10

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41dd52e5

    const v3, 0x426d568d

    const v4, 0x41f3f384

    const v5, 0x4262063e

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41c26b65

    const v3, 0x425d9670

    const v4, 0x41cf5d21

    const v5, 0x4258e2a8

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41acc637

    const v3, 0x424bed3f

    const v4, 0x41bb07c7

    const v5, 0x42484b79

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x419cebcc

    const v3, 0x4238ca4d

    const v4, 0x41bb5ada

    const v5, 0x4233d892

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41934012

    const v3, 0x4224a63c

    const v4, 0x41a30da5

    const v5, 0x422365db

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41900000    # 18.0f

    const v3, 0x42100000    # 36.0f

    const v4, 0x41a00000    # 20.0f

    const v5, 0x42100000    # 36.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41934012

    const v3, 0x41f6b388

    const v4, 0x41b2db37

    const v5, 0x41fbb50b

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x419cebcc

    const v3, 0x41ce6b65

    const v4, 0x41ac2353

    const v5, 0x41d35d21

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41acc637

    const v3, 0x41a82582

    const v4, 0x41bb07c7

    const v5, 0x41af690d

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41c26b65

    const v3, 0x4184d31f

    const v4, 0x41dc4edd

    const v5, 0x4197a242

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41dd52e5

    const v3, 0x414aa5ca

    const v4, 0x41e8a334

    const v5, 0x41614669

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41fcd31f

    const v3, 0x4114d6ca

    const v4, 0x42031d58

    const v5, 0x412eba42

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x421012c1

    const v3, 0x40d318dc

    const v4, 0x4217564c

    const v5, 0x412292ae

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x422335b3

    const v3, 0x4093af30

    const v4, 0x4225ae91

    const v5, 0x40d08d4c

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x423759c4

    const v3, 0x405a0092

    const v4, 0x42389a25

    const v5, 0x40ac3692

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x424c0000    # 51.0f

    const v3, 0x40400000    # 3.0f

    const v4, 0x424c0000    # 51.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4260a63c

    const v3, 0x405a0092

    const v4, 0x425f65db

    const v5, 0x40ac3692

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4274ca4d

    const v3, 0x4093af30

    const v4, 0x4272516f

    const v5, 0x40d08d4c

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4283f6a0

    const v3, 0x40d318dc

    const v4, 0x428054da

    const v5, 0x412292ae

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x428ccb38

    const v3, 0x4114d6ca

    const v4, 0x428a7154

    const v5, 0x412eba42

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4294ab47

    const v3, 0x414aa5ca

    const v4, 0x4291d733

    const v5, 0x41614669

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429b6527

    const v3, 0x4184d31f

    const v4, 0x4294ec49

    const v5, 0x4197a242

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a0ce72

    const v3, 0x41a82582

    const v4, 0x429d3e0e

    const v5, 0x41af690d

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a4c50d

    const v3, 0x41ce6b65

    const v4, 0x42a0f72b

    const v5, 0x41d35d21

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a72ffb

    const v3, 0x41f6b388

    const v4, 0x429f4932

    const v5, 0x41fbb50b

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a80000    # 84.0f

    const v3, 0x42100000    # 36.0f

    const v4, 0x42a40000    # 82.0f

    const v5, 0x42100000    # 36.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a72ffb

    const v3, 0x4224a63c

    const v4, 0x42a33c97

    const v5, 0x422365db

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a4c50d

    const v3, 0x4238ca4d

    const v4, 0x429d294a

    const v5, 0x4233d892

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a0ce72

    const v3, 0x424bed3f

    const v4, 0x429d3e0e

    const v5, 0x42484b79

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429b6527

    const v3, 0x425d9670

    const v4, 0x429828b8

    const v5, 0x4258e2a8

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4294ab47

    const v3, 0x426d568d

    const v4, 0x428f031f

    const v5, 0x4262063e

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "0"

    const v3, 0x42081e25

    const v4, 0x425be1db

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "30"

    const v3, 0x41e165ac

    const v4, 0x4235aa67

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "60"

    const v3, 0x41da5d25

    const v4, 0x4208fb77

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "90"

    const v3, 0x41fcab32

    const v4, 0x41bf252e

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "120"

    const v3, 0x42206abb

    const v4, 0x4184ed3f

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "150"

    const v3, 0x424c0000    # 51.0f

    const v4, 0x41600000    # 14.0f

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "180"

    const v3, 0x42779545

    const v4, 0x4184ed3f

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "210"

    const v3, 0x428cd533

    const v4, 0x41bf252e

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "240"

    const v3, 0x429568b7

    const v4, 0x4208fb77

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "270"

    const v3, 0x4293a695

    const v4, 0x4235aa67

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "300"

    const v3, 0x4287f0ee

    const v4, 0x425be1db

    const v5, 0x40a00000    # 5.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41d20296

    const v3, 0x4272feb5

    const v4, 0x41aa8bea

    const v5, 0x425a304e

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x419e84a7

    const v3, 0x424f8f05

    const v4, 0x41885134

    const v5, 0x4231de7b

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41837280

    const v3, 0x4225e69c

    const v4, 0x4180ae9c

    const v5, 0x42063bee

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41837280

    const v3, 0x41f432c7

    const v4, 0x41946376

    const v5, 0x41b71c33

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x419e84a7

    const v3, 0x41a0e1f6

    const v4, 0x41c181ef

    const v5, 0x415809f8

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41d20296

    const v3, 0x4134052c

    const v4, 0x4201cfb2

    const v5, 0x40ca2fa6

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x420c70fb

    const v3, 0x409a129c

    const v4, 0x422a2185

    const v5, 0x4002899e

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42361964

    const v3, 0x3fb727ff

    const v4, 0x4255c412

    const v5, 0x3f8ae9be

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4261e69c

    const v3, 0x3fb727ff

    const v4, 0x428038f3

    const v5, 0x40631bb1

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x4285c782

    const v3, 0x409a129c

    const v4, 0x4292fec1

    const v5, 0x411303de

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42977f5b

    const v3, 0x4134052c

    const v4, 0x42a15d06

    const v5, 0x418b9f63

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a45ed6

    const v3, 0x41a0e1f6

    const v4, 0x42a9ebb3

    const v5, 0x41dc430a

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42ab2360

    const v3, 0x41f432c7

    const v4, 0x42abd459

    const v5, 0x4219c412

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42ab2360

    const v3, 0x4225e69c

    const v4, 0x42a6e722

    const v5, 0x424471e6

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42a45ed6

    const v3, 0x424f8f05

    const v4, 0x429b9f84

    const v5, 0x4269fd82

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    iget v8, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->cur:F

    const v9, 0x43960000    # 300.0f

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v8, v9

    const v9, 0x43070000    # 135.0f

    add-float/2addr v8, v9

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const v2, 0x424c0000    # 51.0f

    const v3, 0x42100000    # 36.0f

    invoke-virtual {p1, v8, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x424c0000    # 51.0f

    const v3, 0x42100000    # 36.0f

    const v4, 0x429c0000    # 78.0f

    const v5, 0x42100000    # 36.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42440000    # 49.0f

    const v3, 0x42080000    # 34.0f

    const v4, 0x42540000    # 53.0f

    const v5, 0x42180000    # 38.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    iget v8, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->cur:F

    float-to-int v8, v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    move-object v0, p0

    move-object v1, p1

    move-object v2, v8

    const v3, 0x424c0000    # 51.0f

    const v4, 0x42500000    # 52.0f

    const v5, 0x41800000    # 16.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "KM/H"

    const v3, 0x424c0000    # 51.0f

    const v4, 0x426c0000    # 59.0f

    const v5, 0x40c00000    # 6.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    return-void
.end method

.method private gearDisplay(Landroid/graphics/Canvas;)V
    .locals 10

    iget v8, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->gear:I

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

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, v9

    const v3, 0x43110000    # 145.0f

    const v4, 0x42200000    # 40.0f

    const v5, 0x41e00000    # 28.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41a00000    # 20.0f

    const v3, 0x427c0000    # 63.0f

    const v4, 0x43160000    # 150.0f

    const v5, 0x427c0000    # 63.0f

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    const/16 v9, 0x0

    if-ne v8, v9, :cond_2

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x41f80000    # 31.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x41f80000    # 31.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "N"

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_1

    :cond_2
    move-object v0, p0

    move-object v1, p1

    const-string v2, "N"

    const v3, 0x41c80000    # 25.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_1
    const/16 v9, 0x1

    if-ne v8, v9, :cond_3

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42080000    # 34.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42380000    # 46.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42080000    # 34.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42380000    # 46.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "1"

    const v3, 0x42200000    # 40.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_2

    :cond_3
    move-object v0, p0

    move-object v1, p1

    const-string v2, "1"

    const v3, 0x42200000    # 40.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_2
    const/16 v9, 0x2

    if-ne v8, v9, :cond_4

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42440000    # 49.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42740000    # 61.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42440000    # 49.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42740000    # 61.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "2"

    const v3, 0x425c0000    # 55.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_3

    :cond_4
    move-object v0, p0

    move-object v1, p1

    const-string v2, "2"

    const v3, 0x425c0000    # 55.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_3
    const/16 v9, 0x3

    if-ne v8, v9, :cond_5

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42800000    # 64.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42980000    # 76.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42800000    # 64.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42980000    # 76.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "3"

    const v3, 0x428c0000    # 70.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_4

    :cond_5
    move-object v0, p0

    move-object v1, p1

    const-string v2, "3"

    const v3, 0x428c0000    # 70.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_4
    const/16 v9, 0x4

    if-ne v8, v9, :cond_6

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429e0000    # 79.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42b60000    # 91.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x429e0000    # 79.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42b60000    # 91.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "4"

    const v3, 0x42aa0000    # 85.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_5

    :cond_6
    move-object v0, p0

    move-object v1, p1

    const-string v2, "4"

    const v3, 0x42aa0000    # 85.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_5
    const/16 v9, 0x5

    if-ne v8, v9, :cond_7

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42bc0000    # 94.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42d40000    # 106.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42bc0000    # 94.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42d40000    # 106.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "5"

    const v3, 0x42c80000    # 100.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_6

    :cond_7
    move-object v0, p0

    move-object v1, p1

    const-string v2, "5"

    const v3, 0x42c80000    # 100.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_6
    const/16 v9, 0x6

    if-ne v8, v9, :cond_8

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42da0000    # 109.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x42f20000    # 121.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42da0000    # 109.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x42f20000    # 121.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "6"

    const v3, 0x42e60000    # 115.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_7

    :cond_8
    move-object v0, p0

    move-object v1, p1

    const-string v2, "6"

    const v3, 0x42e60000    # 115.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_7
    const/16 v9, 0x7

    if-ne v8, v9, :cond_9

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f80000    # 124.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x43080000    # 136.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42f80000    # 124.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x43080000    # 136.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "7"

    const v3, 0x43020000    # 130.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_8

    :cond_9
    move-object v0, p0

    move-object v1, p1

    const-string v2, "7"

    const v3, 0x43020000    # 130.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_8
    const/16 v9, 0x8

    if-ne v8, v9, :cond_a

    move-object v0, p0

    move-object v1, p1

    const v2, 0x430b0000    # 139.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x43170000    # 151.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x30c1efca

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->rect(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x430b0000    # 139.0f

    const v3, 0x42980000    # 76.0f

    const v4, 0x43170000    # 151.0f

    const v5, 0x42980000    # 76.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const-string v2, "8"

    const v3, 0x43110000    # 145.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41200000    # 10.0f

    const v6, -0xb0201

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_9

    :cond_a
    move-object v0, p0

    move-object v1, p1

    const-string v2, "8"

    const v3, 0x43110000    # 145.0f

    const v4, 0x42940000    # 74.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x132c01

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    :goto_9
    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFFI)V
    .locals 7

    iget-object v5, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->pt:Landroid/graphics/Paint;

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

    iget-object v8, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->path:Landroid/graphics/Path;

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

    iget-object v9, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->pt:Landroid/graphics/Paint;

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

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41900000    # 18.0f

    const v3, 0x40400000    # 3.0f

    const v4, 0x42d60000    # 107.0f

    const v5, 0x40400000    # 3.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42d60000    # 107.0f

    const v3, 0x40400000    # 3.0f

    const v4, 0x42e40000    # 114.0f

    const v5, 0x40c00000    # 6.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e40000    # 114.0f

    const v3, 0x40c00000    # 6.0f

    const v4, 0x431f0000    # 159.0f

    const v5, 0x40c00000    # 6.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x431f0000    # 159.0f

    const v3, 0x40c00000    # 6.0f

    const v4, 0x43280000    # 168.0f

    const v5, 0x41700000    # 15.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43280000    # 168.0f

    const v3, 0x41700000    # 15.0f

    const v4, 0x43280000    # 168.0f

    const v5, 0x426c0000    # 59.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43280000    # 168.0f

    const v3, 0x426c0000    # 59.0f

    const v4, 0x43190000    # 153.0f

    const v5, 0x42960000    # 75.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x43190000    # 153.0f

    const v3, 0x42960000    # 75.0f

    const v4, 0x42ec0000    # 118.0f

    const v5, 0x42960000    # 75.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42ec0000    # 118.0f

    const v3, 0x42960000    # 75.0f

    const v4, 0x42e00000    # 112.0f

    const v5, 0x429e0000    # 79.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e00000    # 112.0f

    const v3, 0x429e0000    # 79.0f

    const v4, 0x41980000    # 19.0f

    const v5, 0x429e0000    # 79.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41980000    # 19.0f

    const v3, 0x429e0000    # 79.0f

    const v4, 0x40000000    # 2.0f

    const v5, 0x42820000    # 65.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x40000000    # 2.0f

    const v3, 0x42820000    # 65.0f

    const v4, 0x40000000    # 2.0f

    const v5, 0x41980000    # 19.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41a80000    # 21.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x41c00000    # 24.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41d00000    # 26.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x41e80000    # 29.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41f80000    # 31.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x42080000    # 34.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42100000    # 36.0f

    const v3, 0x40e00000    # 7.0f

    const v4, 0x421c0000    # 39.0f

    const v5, 0x40e00000    # 7.0f

    const v6, -0x7fab11

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x42e80000    # 116.0f

    const v3, 0x41100000    # 9.0f

    const v4, 0x43190000    # 153.0f

    const v5, 0x41100000    # 9.0f

    const v6, -0x4be25

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    move-object v0, p0

    move-object v1, p1

    const v2, 0x41100000    # 9.0f

    const v3, 0x42740000    # 61.0f

    const v4, 0x41880000    # 17.0f

    const v5, 0x428a0000    # 69.0f

    const v6, -0x488501

    invoke-direct/range {v0 .. v6}, Lcom/openiv/gtavloader/NSVioletCircuit;->line(Landroid/graphics/Canvas;FFFFI)V

    return-void
.end method

.method private rect(Landroid/graphics/Canvas;FFFFI)V
    .locals 7

    iget-object v5, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->pt:Landroid/graphics/Paint;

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

    iget-object v4, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->pt:Landroid/graphics/Paint;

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

    iput v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->cur:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->valid:Z

    ushr-int/lit8 v0, p2, 0xa

    and-int/lit8 v0, v0, 0xf

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->gear:I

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
    iput v1, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->rpmPercent:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d79db23    # 0.061f

    mul-float/2addr v1, v2

    const v2, 0x3f666666    # 0.9f

    add-float/2addr v1, v2

    iput v1, p0, Lcom/openiv/gtavloader/NSVioletCircuit;->rpm:F

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const v0, 0x0

    const v1, 0x41700000    # 15.0f

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const v0, 0x3f34b4b5

    const v1, 0x3f34b4b5

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    if-eqz p3, :cond_1

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSVioletCircuit;->panel(Landroid/graphics/Canvas;)V

    :cond_1
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSVioletCircuit;->digits(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSVioletCircuit;->bar(Landroid/graphics/Canvas;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSVioletCircuit;->gearDisplay(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
