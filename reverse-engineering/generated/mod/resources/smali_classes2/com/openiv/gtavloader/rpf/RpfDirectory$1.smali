.class Lcom/openiv/gtavloader/rpf/RpfDirectory$1;
.super Ljava/lang/Object;
.source "RpfDirectory.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/openiv/gtavloader/rpf/RpfDirectory;->sortChildren()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/openiv/gtavloader/rpf/RpfEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfDirectory;


# direct methods
.method constructor <init>(Lcom/openiv/gtavloader/rpf/RpfDirectory;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfDirectory$1;->this$0:Lcom/openiv/gtavloader/rpf/RpfDirectory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/openiv/gtavloader/rpf/RpfEntry;Lcom/openiv/gtavloader/rpf/RpfEntry;)I
    .locals 0

    .line 57
    invoke-virtual {p1}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 54
    check-cast p1, Lcom/openiv/gtavloader/rpf/RpfEntry;

    check-cast p2, Lcom/openiv/gtavloader/rpf/RpfEntry;

    invoke-virtual {p0, p1, p2}, Lcom/openiv/gtavloader/rpf/RpfDirectory$1;->compare(Lcom/openiv/gtavloader/rpf/RpfEntry;Lcom/openiv/gtavloader/rpf/RpfEntry;)I

    move-result p1

    return p1
.end method
