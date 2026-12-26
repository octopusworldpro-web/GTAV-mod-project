.class Lcom/thegwchr/fuzzy/Achievements$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/Achievements;->sync(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;JLcom/thegwchr/fuzzy/Achievements$Synced;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$account:J

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

.field final synthetic val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

.field final synthetic val$mine:Landroid/util/SparseArray;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/Achievements$Synced;Landroid/util/SparseArray;JLandroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$mine:Landroid/util/SparseArray;

    iput-wide p3, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$account:J

    iput-object p5, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$context:Landroid/content/Context;

    iput-object p6, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 7

    const/4 p2, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    if-eqz p1, :cond_7

    iget-object p0, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$mine:Landroid/util/SparseArray;

    invoke-interface {p1, p0, p2}, Lcom/thegwchr/fuzzy/Achievements$Synced;->done(Landroid/util/SparseArray;Z)V

    return-void

    :cond_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/Achievements;->parse(Lorg/json/JSONObject;)Landroid/util/SparseArray;

    move-result-object p1

    new-instance p3, Landroid/util/SparseArray;

    invoke-direct {p3}, Landroid/util/SparseArray;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move v1, p2

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    iget v3, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {p3, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$mine:Landroid/util/SparseArray;

    iget v4, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    if-eqz v3, :cond_1

    iget-wide v3, v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    iget-wide v5, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_2

    :cond_1
    const-string v3, "a "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$account:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    :goto_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$mine:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge p2, v2, :cond_5

    iget-object v2, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$mine:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    iget v3, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;

    if-eqz v3, :cond_4

    iget-wide v3, v3, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    iget-wide v5, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    cmp-long v3, v3, v5

    if-gtz v3, :cond_4

    goto :goto_2

    :cond_4
    iget v3, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {p3, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    iget v5, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->id:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "at"

    iget-wide v5, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->at:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "offline"

    iget-boolean v2, v2, Lcom/thegwchr/fuzzy/Achievements$Unlock;->offline:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_6

    iget-object p1, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/Achievements;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_8

    iget-object p0, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    if-eqz p0, :cond_7

    const/4 p1, 0x1

    invoke-interface {p0, p3, p1}, Lcom/thegwchr/fuzzy/Achievements$Synced;->done(Landroid/util/SparseArray;Z)V

    :cond_7
    return-void

    :cond_8
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string p2, "achievements"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v0, Lcom/thegwchr/fuzzy/Achievements$1$1;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/Achievements$1;->val$done:Lcom/thegwchr/fuzzy/Achievements$Synced;

    invoke-direct {v0, p0, v1, p3}, Lcom/thegwchr/fuzzy/Achievements$1$1;-><init>(Lcom/thegwchr/fuzzy/Achievements$1;Lcom/thegwchr/fuzzy/Achievements$Synced;Landroid/util/SparseArray;)V

    const-string p0, "POST"

    const-string p3, "/achievements"

    invoke-virtual {p2, p0, p3, p1, v0}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method
