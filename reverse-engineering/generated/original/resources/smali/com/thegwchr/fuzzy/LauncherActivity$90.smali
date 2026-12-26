.class Lcom/thegwchr/fuzzy/LauncherActivity$90;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/LauncherActivity;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

.field final synthetic val$nickname:Ljava/lang/String;

.field final synthetic val$rockstarId:I


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/LauncherActivity;ILjava/lang/String;)V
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

    iput p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->val$rockstarId:I

    iput-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->val$nickname:Ljava/lang/String;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->this$0:Lcom/thegwchr/fuzzy/LauncherActivity;

    iget v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->val$rockstarId:I

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity$90;->val$nickname:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->access$8200(Lcom/thegwchr/fuzzy/LauncherActivity;ILjava/lang/String;)V

    return-void
.end method
