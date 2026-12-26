.class Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/GTAVNativeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$600(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    const-string v1, "batterymanager"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    const-string v3, "voltage"

    const/4 v4, -0x1

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "status"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    const/high16 v5, -0x80000000

    const/high16 v6, 0x447a0000    # 1000.0f

    const/high16 v7, -0x40800000    # -1.0f

    if-ne v0, v5, :cond_1

    move v0, v7

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/16 v8, 0x4e20

    if-lt v5, v8, :cond_2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    const v5, 0x49742400    # 1000000.0f

    div-float/2addr v0, v5

    goto :goto_0

    :cond_2
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v6

    :goto_0
    const/4 v5, 0x0

    cmpl-float v5, v0, v5

    if-ltz v5, :cond_3

    if-lez v3, :cond_3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    div-float v7, v0, v6

    :cond_3
    const-string v0, "temperature"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    if-eq v4, v2, :cond_4

    const/4 v1, 0x5

    if-ne v4, v1, :cond_5

    :cond_4
    const/4 v3, 0x1

    :cond_5
    invoke-static {v7, v0, v3}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$700(FFZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GTAVNativeActivity$6;->this$0:Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$600(Lcom/thegwchr/fuzzy/GTAVNativeActivity;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->access$800()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    :goto_1
    return-void
.end method
