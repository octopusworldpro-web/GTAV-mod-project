.class Lcom/thegwchr/fuzzy/UpdateActivity$10$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/thegwchr/fuzzy/GameImport$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/UpdateActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/UpdateActivity$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public file(Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->IMPORTING:[Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/Tr;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$100(Lcom/thegwchr/fuzzy/UpdateActivity;Ljava/lang/String;)V

    return-void
.end method

.method public report(JJ)V
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10$1;->this$1:Lcom/thegwchr/fuzzy/UpdateActivity$10;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/UpdateActivity$10;->this$0:Lcom/thegwchr/fuzzy/UpdateActivity;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/UpdateActivity;->access$1300(Lcom/thegwchr/fuzzy/UpdateActivity;JJ)V

    return-void
.end method
