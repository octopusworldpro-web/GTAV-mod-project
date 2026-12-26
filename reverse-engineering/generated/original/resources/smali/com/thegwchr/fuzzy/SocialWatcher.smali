.class final Lcom/thegwchr/fuzzy/SocialWatcher;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/SocialWatcher$Sink;
    }
.end annotation


# static fields
.field private static final POLL_MS:J = 0x4e20L

.field private static final SIGNED_OUT_POLL_MS:J = 0xea60L

.field static final TOAST_FRIEND_ACCEPTED:I = 0x2

.field static final TOAST_FRIEND_ONLINE:I = 0x0

.field static final TOAST_FRIEND_REQUEST:I = 0x1


# instance fields
.field private baseline:Z

.field private final context:Landroid/content/Context;

.field private final events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

.field private final handler:Landroid/os/Handler;

.field private final incoming:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final online:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final outgoing:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private running:Z

.field private final sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

.field private syncedLength:J

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/thegwchr/fuzzy/SocialWatcher$Sink;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->handler:Landroid/os/Handler;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->online:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->incoming:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->outgoing:Ljava/util/Set;

    new-instance v0, Lcom/thegwchr/fuzzy/SocialWatcher$1;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/SocialWatcher$1;-><init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->tick:Ljava/lang/Runnable;

    new-instance v0, Lcom/thegwchr/fuzzy/SocialWatcher$2;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/SocialWatcher$2;-><init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->syncedLength:J

    iput-object p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/SocialWatcher;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/SocialWatcher;->poll()V

    return-void
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/SocialWatcher;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->running:Z

    return p0
.end method

.method static synthetic access$200(Lcom/thegwchr/fuzzy/SocialWatcher;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->tick:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/SocialWatcher;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$500(Lcom/thegwchr/fuzzy/SocialWatcher;)Lcom/thegwchr/fuzzy/SocialWatcher$Sink;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    return-object p0
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/SocialWatcher;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->update(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$700(Lcom/thegwchr/fuzzy/SocialWatcher;Lcom/thegwchr/fuzzy/GwscClient;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/SocialWatcher;->syncAchievements(Lcom/thegwchr/fuzzy/GwscClient;)V

    return-void
.end method

.method static synthetic access$802(Lcom/thegwchr/fuzzy/SocialWatcher;J)J
    .locals 0

    iput-wide p1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->syncedLength:J

    return-wide p1
.end method

.method private poll()V
    .locals 4

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->running:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GwscClient;->fromLauncherPrefs(Landroid/content/Context;)Lcom/thegwchr/fuzzy/GwscClient;

    move-result-object v0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/GwscClient;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    const-string v2, "launcher"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "token"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Lcom/thegwchr/fuzzy/SocialWatcher$3;

    invoke-direct {v1, p0, v0}, Lcom/thegwchr/fuzzy/SocialWatcher$3;-><init>(Lcom/thegwchr/fuzzy/SocialWatcher;Lcom/thegwchr/fuzzy/GwscClient;)V

    const-string p0, "GET"

    const-string v2, "/friends"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->tick:Ljava/lang/Runnable;

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private syncAchievements(Lcom/thegwchr/fuzzy/GwscClient;)V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/Achievements;->recordFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->syncedLength:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    const-string v1, "launcher"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "rockstarId"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    int-to-long v2, v0

    new-instance v0, Lcom/thegwchr/fuzzy/SocialWatcher$4;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/SocialWatcher$4;-><init>(Lcom/thegwchr/fuzzy/SocialWatcher;)V

    invoke-static {v1, p1, v2, v3, v0}, Lcom/thegwchr/fuzzy/Achievements;->sync(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;JLcom/thegwchr/fuzzy/Achievements$Synced;)V

    return-void
.end method

.method private update(Lorg/json/JSONObject;)V
    .locals 12

    const-string v0, "friends"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "incoming"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "outgoing"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, "nickname"

    const-string v6, "Social Club"

    const-string v7, "rockstarId"

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_5

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v9, "online"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v8, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->online:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    iget-boolean v10, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->baseline:Z

    if-nez v10, :cond_1

    goto :goto_1

    :cond_1
    iget-object v10, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->outgoing:Ljava/util/Set;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->FRIEND_ACCEPTED:[Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x2

    invoke-interface {v7, v8, v6, v5}, Lcom/thegwchr/fuzzy/SocialWatcher$Sink;->toast(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-eqz v9, :cond_4

    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_4

    :cond_3
    iget-object v7, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->FRIEND_ONLINE:[Ljava/lang/String;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v3, v6, v5}, Lcom/thegwchr/fuzzy/SocialWatcher$Sink;->toast(ILjava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->online:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move v2, v3

    :goto_2
    const/4 v4, 0x1

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v2, v8, :cond_8

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-boolean v10, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->baseline:Z

    if-eqz v10, :cond_7

    iget-object v10, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->incoming:Ljava/util/Set;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v10, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    iget-object v9, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->sink:Lcom/thegwchr/fuzzy/SocialWatcher$Sink;

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->FRIEND_REQUEST:[Ljava/lang/String;

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v10, v8}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v4, v6, v8}, Lcom/thegwchr/fuzzy/SocialWatcher$Sink;->toast(ILjava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_8
    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->incoming:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->incoming:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->outgoing:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :goto_4
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v3, v0, :cond_a

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->outgoing:Ljava/util/Set;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_a
    iput-boolean v4, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->baseline:Z

    return-void
.end method


# virtual methods
.method start()V
    .locals 2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->running:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/GwscEvents;->add(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscEvents$Listener;)V

    return-void
.end method

.method stop()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->running:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/SocialWatcher;->events:Lcom/thegwchr/fuzzy/GwscEvents$Listener;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GwscEvents;->remove(Lcom/thegwchr/fuzzy/GwscEvents$Listener;)V

    return-void
.end method
