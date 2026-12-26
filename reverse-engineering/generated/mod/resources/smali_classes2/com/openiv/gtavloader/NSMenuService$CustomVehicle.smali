.class public Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;
.super Ljava/lang/Object;
.source "NSMenuService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/openiv/gtavloader/NSMenuService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomVehicle"
.end annotation


# instance fields
.field public model:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    .line 117
    iput-object p2, p0, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    .line 118
    return-void
.end method
