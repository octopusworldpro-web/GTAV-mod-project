.class Lcom/thegwchr/fuzzy/TouchOverlay$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/TouchOverlay;->showEditor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

.field final synthetic val$dialog:[Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/TouchOverlay;[Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/thegwchr/fuzzy/TouchOverlay$3;->val$dialog:[Landroid/app/Dialog;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/TouchOverlay$3;->this$0:Lcom/thegwchr/fuzzy/TouchOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/TouchOverlay$3;->val$dialog:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
