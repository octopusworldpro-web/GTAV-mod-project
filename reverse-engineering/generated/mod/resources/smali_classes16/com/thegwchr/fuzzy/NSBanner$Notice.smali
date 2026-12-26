.class final Lcom/thegwchr/fuzzy/NSBanner$Notice;
.super Ljava/lang/Object;
.source "NSBanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/NSBanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Notice"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field color:I

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 6

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, "Notification"

    iput-object v0, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    const v0, -0x474748

    iput v0, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    .line 28
    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->body:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 29
    invoke-static {}, Lcom/thegwchr/fuzzy/NSBanner;->access$000()Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 30
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const v3, -0x10427d

    const v4, -0x6c2e5f

    if-eqz v2, :cond_3

    .line 31
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 32
    const-string v5, "0+"

    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    .line 33
    xor-int/2addr v0, v1

    if-eqz v2, :cond_0

    const-string v1, "Import result"

    goto :goto_0

    :cond_0
    const-string v1, "Import completed"

    :goto_0
    iput-object v1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    .line 34
    if-nez v2, :cond_2

    if-nez v0, :cond_2

    invoke-static {}, Lcom/thegwchr/fuzzy/NSBanner;->access$100()Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :cond_2
    :goto_1
    iput v3, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    .line 36
    goto/16 :goto_4

    :cond_3
    const-string p1, "dlc list saved successfully"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 37
    const-string p1, "DLC Applied"

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    iput v4, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    goto/16 :goto_4

    .line 38
    :cond_4
    const-string p1, "apply failed:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const v1, -0xc7172

    if-eqz p1, :cond_5

    .line 39
    const-string p1, "Apply failed"

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    iput v1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    goto/16 :goto_4

    .line 40
    :cond_5
    const-string p1, "failed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "error"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "cannot"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "could not"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "unable"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "gagal"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "exception"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto/16 :goto_3

    .line 42
    :cond_6
    const-string p1, "skipped"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "incompatible"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "warning"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "not supported"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    .line 44
    :cond_7
    const-string p1, "saved"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "success"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "applied"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "exported"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "imported"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "completed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "berhasil"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "deleted"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 45
    :cond_8
    const-string p1, "Completed"

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    iput v4, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    goto :goto_4

    .line 43
    :cond_9
    :goto_2
    const-string p1, "Notice"

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    iput v3, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    goto :goto_4

    .line 41
    :cond_a
    :goto_3
    const-string p1, "Action failed"

    iput-object p1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->title:Ljava/lang/String;

    iput v1, p0, Lcom/thegwchr/fuzzy/NSBanner$Notice;->color:I

    .line 47
    :cond_b
    :goto_4
    return-void
.end method
