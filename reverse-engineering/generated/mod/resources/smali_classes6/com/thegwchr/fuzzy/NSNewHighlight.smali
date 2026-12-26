.class public final Lcom/thegwchr/fuzzy/NSNewHighlight;
.super Ljava/lang/Object;


# direct methods
.method public static color(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 5

    const-string v0, "  [NEW]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v2, v1, -0x5

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    const v4, -0x881a75

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v4, 0x21

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v0

    :cond_0
    return-object p0
.end method
