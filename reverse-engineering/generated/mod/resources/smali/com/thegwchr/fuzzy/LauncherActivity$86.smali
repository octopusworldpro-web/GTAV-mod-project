.class Lcom/thegwchr/fuzzy/LauncherActivity$86;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GwscClient$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriends()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Lorg/json/JSONObject;Ljava/lang/String;I)V
    .locals 8

    const/16 v0, 0x191

    if-ne p3, v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;

    move-result-object p3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7200(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;

    move-result-object p3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7200(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {p3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/ViewGroup;->removeAllViews()V

    const p3, -0x474748

    const/high16 v0, 0x41500000    # 13.0f

    const/4 v1, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p0, p2, v0, p3, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7600(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7100(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;)V

    const-string p2, "incoming"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    const-string v2, "friends"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "outgoing"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move v3, v1

    move v4, v3

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "online"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int/lit8 v4, v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7700(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_UPPER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v2, :cond_4

    move v4, v1

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_1
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_5

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->REQUESTS_UPPER:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7800(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move v3, v1

    :goto_2
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v5, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7900(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_6

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_UPPER:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7800(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move p2, v1

    :goto_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p3

    if-ge p2, p3, :cond_7

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {v2, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7900(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_6
    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->NO_FRIENDS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2, v0, p3, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7600(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p3, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8000(Lcom/thegwchr/fuzzy/LauncherActivity;F)I

    move-result p3

    invoke-virtual {p2, v1, p3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_8

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SENT_UPPER:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7800(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_4
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v1, p2, :cond_8

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-static {p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$86;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {p3, v0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$7900(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    return-void
.end method
