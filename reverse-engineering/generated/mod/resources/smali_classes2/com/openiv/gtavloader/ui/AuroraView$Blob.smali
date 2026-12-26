.class final Lcom/openiv/gtavloader/ui/AuroraView$Blob;
.super Ljava/lang/Object;
.source "AuroraView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/openiv/gtavloader/ui/AuroraView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Blob"
.end annotation


# instance fields
.field final ampX:F

.field final ampY:F

.field final color:I

.field final cx:F

.field final cy:F

.field final paint:Landroid/graphics/Paint;

.field final phase:F

.field final radius:F


# direct methods
.method constructor <init>(FFFIFFF)V
    .locals 2
    .param p1, "cx"    # F
    .param p2, "cy"    # F
    .param p3, "radius"    # F
    .param p4, "color"    # I
    .param p5, "phase"    # F
    .param p6, "ampX"    # F
    .param p7, "ampY"    # F

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->paint:Landroid/graphics/Paint;

    .line 21
    iput p1, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->cx:F

    .line 22
    iput p2, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->cy:F

    .line 23
    iput p3, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->radius:F

    .line 24
    iput p4, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->color:I

    .line 25
    iput p5, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->phase:F

    .line 26
    iput p6, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->ampX:F

    .line 27
    iput p7, p0, Lcom/openiv/gtavloader/ui/AuroraView$Blob;->ampY:F

    .line 28
    return-void
.end method
