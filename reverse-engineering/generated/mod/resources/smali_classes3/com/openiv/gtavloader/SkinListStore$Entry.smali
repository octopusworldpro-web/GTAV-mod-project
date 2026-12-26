.class final Lcom/openiv/gtavloader/SkinListStore$Entry;
.super Ljava/lang/Object;
.source "SkinListStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/openiv/gtavloader/SkinListStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final model:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    return-void
.end method
