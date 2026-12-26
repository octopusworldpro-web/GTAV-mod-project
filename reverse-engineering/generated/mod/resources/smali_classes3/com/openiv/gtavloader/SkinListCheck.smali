.class Lcom/openiv/gtavloader/SkinListCheck;
.super Ljava/lang/Object;
.source "SkinListCheck.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static check(ZLjava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    return-void

    .line 43
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p0, 0x0

    new-array v0, p0, [Ljava/nio/file/attribute/FileAttribute;

    const-string v1, "skinlist-check-"

    .line 10
    invoke-static {v1, v0}, Ljava/nio/file/Files;->createTempDirectory(Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v0

    const-string v1, "files/game/custom_skins.txt"

    .line 11
    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    .line 12
    new-instance v2, Lcom/openiv/gtavloader/SkinListStore;

    invoke-direct {v2, v1}, Lcom/openiv/gtavloader/SkinListStore;-><init>(Ljava/nio/file/Path;)V

    .line 13
    invoke-virtual {v2}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v3

    .line 14
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    new-array v4, p0, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v4}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v4

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, p0

    :goto_0
    const-string v6, "empty install"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const-string v4, "Ch\u00f3 Chop:a_c_chop"

    const-string v6, "MP:mp_m_freemode_01"

    .line 15
    invoke-static {v4, v6}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/openiv/gtavloader/SkinListStore;->save(Ljava/util/List;Ljava/util/List;)Z

    move-result v3

    const-string v4, "add"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 16
    invoke-virtual {v2}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v3

    .line 17
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    move v4, p0

    :goto_1
    const-string v6, "persistent reload"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 18
    invoke-interface {v3, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v4

    .line 19
    iget-object v6, v4, Lcom/openiv/gtavloader/SkinListStore$Entry;->name:Ljava/lang/String;

    const-string v7, "Ch\u00f3 Chop"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v4, v4, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    const-string v6, "a_c_chop"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, p0

    :goto_2
    const-string v6, "UTF-8 and model code"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const-string v4, "Model\tMP_M_FREEMODE_01"

    .line 20
    invoke-static {v4}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v4

    iget-object v4, v4, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    const-string v6, "mp_m_freemode_01"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "tab"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const-string v4, "0xDEADBEEF"

    .line 21
    invoke-static {v4}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v4

    iget-object v4, v4, Lcom/openiv/gtavloader/SkinListStore$Entry;->model:Ljava/lang/String;

    const-string v6, "0xdeadbeef"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "raw model hash"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const-string v4, "# comment"

    .line 22
    invoke-static {v4}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v4

    if-nez v4, :cond_3

    move v4, v5

    goto :goto_3

    :cond_3
    move v4, p0

    :goto_3
    const-string v6, "comment"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const-string v4, "Name:a_c_chop other"

    .line 23
    invoke-static {v4}, Lcom/openiv/gtavloader/SkinListStore;->parse(Ljava/lang/String;)Lcom/openiv/gtavloader/SkinListStore$Entry;

    move-result-object v4

    if-nez v4, :cond_4

    move v4, v5

    goto :goto_4

    :cond_4
    move v4, p0

    :goto_4
    const-string v6, "invalid command token"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 24
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 25
    invoke-virtual {v4, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 26
    invoke-virtual {v2, v3, v4}, Lcom/openiv/gtavloader/SkinListStore;->save(Ljava/util/List;Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v2}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    move v3, v5

    goto :goto_5

    :cond_5
    move v3, p0

    :goto_5
    const-string v6, "remove"

    invoke-static {v3, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 27
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-array v6, p0, [Ljava/nio/file/OpenOption;

    const-string v7, "\ufeff# manual change\nplayer_zero\n"

    invoke-static {v1, v7, v3, v6}, Ljava/nio/file/Files;->writeString(Ljava/nio/file/Path;Ljava/lang/CharSequence;Ljava/nio/charset/Charset;[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    const-string v3, "Other:a_c_cat_01"

    .line 28
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/openiv/gtavloader/SkinListStore;->save(Ljava/util/List;Ljava/util/List;)Z

    move-result v3

    xor-int/2addr v3, v5

    const-string v4, "preserve external changes"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 29
    invoke-virtual {v2}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v3

    const-string v4, "# manual change"

    const-string v6, "player_zero"

    .line 30
    invoke-static {v4, v6}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "BOM and manual file"

    invoke-static {v4, v6}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    .line 31
    invoke-interface {v3, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/openiv/gtavloader/SkinListStore;->save(Ljava/util/List;Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Lcom/openiv/gtavloader/SkinListStore;->read()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v5, :cond_6

    move v2, v5

    goto :goto_6

    :cond_6
    move v2, p0

    :goto_6
    const-string v3, "delete last entry"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V

    const/4 v2, 0x0

    .line 32
    :try_start_0
    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 33
    :try_start_1
    invoke-interface {v3}, Ljava/util/stream/Stream;->count()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    cmp-long v4, v6, v8

    if-nez v4, :cond_7

    move p0, v5

    :cond_7
    const-string v4, "clean up temporary writes"

    invoke-static {p0, v4}, Lcom/openiv/gtavloader/SkinListCheck;->check(ZLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_8

    .line 34
    :try_start_2
    invoke-interface {v3}, Ljava/util/stream/Stream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 35
    :cond_8
    invoke-static {v1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 36
    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 37
    invoke-interface {v1}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 38
    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 39
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Skin list add, reload, remove, import formats and file conflict checks passed."

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    move-object v2, p0

    if-eqz v3, :cond_9

    .line 34
    :try_start_3
    invoke-interface {v3}, Ljava/util/stream/Stream;->close()V

    :cond_9
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    if-eqz v2, :cond_b

    if-eq v2, p0, :cond_a

    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    move-object p0, v2

    :cond_b
    throw p0
.end method
