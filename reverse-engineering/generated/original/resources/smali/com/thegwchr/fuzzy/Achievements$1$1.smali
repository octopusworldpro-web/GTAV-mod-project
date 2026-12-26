.class Lcom/thegwchr/fuzzy/Achievements$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/Achievements$1;->done(Lorg/json/JSONObject;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/Achievements$1;

.field final synthetic val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

.field final synthetic val$merged:Landroid/util/SparseArray;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/Achievements$1;Lcom/thegwchr/fuzzy/Achievements$Synced;Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/Achievements$1$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    iput-object p3, p0, Lcom/thegwchr/fuzzy/Achievements$1$1;->val$merged:Landroid/util/SparseArray;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/Achievements$1$1;->this$0:Lcom/thegwchr/fuzzy/Achievements$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 0

    iget-object p2, p0, Lcom/thegwchr/fuzzy/Achievements$1$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/Achievements;->parse(Lorg/json/JSONObject;)Landroid/util/SparseArray;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/thegwchr/fuzzy/Achievements$1$1;->val$merged:Landroid/util/SparseArray;

    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    invoke-interface {p2, p0, p1}, Lcom/thegwchr/fuzzy/Achievements$Synced;->done(Landroid/util/SparseArray;Z)V

    :cond_2
    return-void
.end method
