.class Lcom/thegwchr/fuzzy/mods/Rpf7$1;
.super Ljava/lang/Object;
.source "Rpf7.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thegwchr/fuzzy/mods/Rpf7;->rebuild(Ljava/io/File;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thegwchr/fuzzy/mods/Rpf7;

.field final synthetic val$newName:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/mods/Rpf7;Ljava/util/Map;)V
    .locals 0
    .param p1, "this$0"    # Lcom/thegwchr/fuzzy/mods/Rpf7;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$1;->this$0:Lcom/thegwchr/fuzzy/mods/Rpf7;

    iput-object p2, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$1;->val$newName:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)I
    .locals 3
    .param p1, "a"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;
    .param p2, "b"    # Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    .line 299
    iget-object v0, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$1;->val$newName:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/mods/Rpf7$1;->val$newName:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 297
    check-cast p1, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    check-cast p2, Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/mods/Rpf7$1;->compare(Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;Lcom/thegwchr/fuzzy/mods/Rpf7$Entry;)I

    move-result p1

    return p1
.end method
