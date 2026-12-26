.class Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;
.super Landroid/widget/BaseAdapter;
.source "RpfEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/openiv/gtavloader/rpf/RpfEditorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EntryAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;


# direct methods
.method private constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 979
    iput-object p1, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 980
    return-void
.end method

.method synthetic constructor <init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;Lcom/openiv/gtavloader/rpf/RpfEditorActivity-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;-><init>(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 984
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-static {v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->-$$Nest$fgetdisplayedEntries(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .line 989
    iget-object v0, p0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-static {v0}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->-$$Nest$fgetdisplayedEntries(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "i"    # I

    .line 994
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 16
    .param p1, "i"    # I
    .param p2, "view"    # Landroid/view/View;
    .param p3, "viewGroup"    # Landroid/view/ViewGroup;

    .line 1000
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x3eb

    const v3, -0xb0901

    const/high16 v4, 0x41600000    # 14.0f

    const/16 v5, 0x3ea

    const/16 v6, 0x3e9

    if-nez p2, :cond_0

    .line 1001
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1002
    .local v7, "linearLayout2":Landroid/widget/LinearLayout;
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1003
    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1004
    iget-object v9, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v9, v10}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v9

    iget-object v11, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual {v11, v12}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v11

    iget-object v13, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-virtual {v13, v10}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v10

    iget-object v13, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-virtual {v13, v12}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v13

    invoke-virtual {v7, v9, v11, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1005
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1006
    .local v9, "textView":Landroid/widget/TextView;
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setId(I)V

    .line 1007
    const/high16 v10, 0x41900000    # 18.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1008
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    const/high16 v13, 0x41f00000    # 30.0f

    invoke-virtual {v11, v13}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->dp(F)I

    move-result v11

    const/4 v13, -0x2

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1009
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1010
    .local v10, "linearLayout3":Landroid/widget/LinearLayout;
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1011
    new-instance v11, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v11, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1012
    .local v11, "textView2":Landroid/widget/TextView;
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setId(I)V

    .line 1013
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1014
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1015
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1016
    new-instance v14, Landroid/widget/TextView;

    iget-object v15, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-direct {v14, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1017
    .local v14, "textView3":Landroid/widget/TextView;
    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setId(I)V

    .line 1018
    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1019
    const v12, -0x7f0b0901

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1020
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1021
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v8, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1022
    nop

    .line 1023
    .end local v9    # "textView":Landroid/widget/TextView;
    .end local v10    # "linearLayout3":Landroid/widget/LinearLayout;
    .end local v11    # "textView2":Landroid/widget/TextView;
    .end local v14    # "textView3":Landroid/widget/TextView;
    .local v7, "linearLayout":Landroid/widget/LinearLayout;
    goto :goto_0

    .line 1024
    .end local v7    # "linearLayout":Landroid/widget/LinearLayout;
    :cond_0
    move-object/from16 v7, p2

    check-cast v7, Landroid/widget/LinearLayout;

    .line 1026
    .restart local v7    # "linearLayout":Landroid/widget/LinearLayout;
    :goto_0
    iget-object v8, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    invoke-static {v8}, Lcom/openiv/gtavloader/rpf/RpfEditorActivity;->-$$Nest$fgetdisplayedEntries(Lcom/openiv/gtavloader/rpf/RpfEditorActivity;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/openiv/gtavloader/rpf/RpfEntry;

    .line 1027
    .local v8, "rpfEntry":Lcom/openiv/gtavloader/rpf/RpfEntry;
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 1028
    .local v6, "textView4":Landroid/widget/TextView;
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 1029
    .local v5, "textView5":Landroid/widget/TextView;
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1030
    .local v2, "textView6":Landroid/widget/TextView;
    invoke-virtual {v8}, Lcom/openiv/gtavloader/rpf/RpfEntry;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1031
    move-object v3, v8

    check-cast v3, Lcom/openiv/gtavloader/rpf/RpfDirectory;

    .line 1032
    .local v3, "rpfDirectory":Lcom/openiv/gtavloader/rpf/RpfDirectory;
    const-string v9, "\ud83d\udcc1"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1033
    invoke-virtual {v8}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1034
    const v9, -0x440dc

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1035
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Folder ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " items)"

    const-string v11, " items)"

    invoke-static {v10, v11}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Folder ("

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/openiv/gtavloader/rpf/RpfDirectory;->getChildren()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1036
    .end local v3    # "rpfDirectory":Lcom/openiv/gtavloader/rpf/RpfDirectory;
    goto/16 :goto_3

    .line 1037
    :cond_1
    move-object v9, v8

    check-cast v9, Lcom/openiv/gtavloader/rpf/RpfFileEntry;

    .line 1038
    .local v9, "rpfFileEntry":Lcom/openiv/gtavloader/rpf/RpfFileEntry;
    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isNestedRpf()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1039
    const-string v3, "\ud83d\udce6"

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1040
    const v3, -0xcb2c67

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 1041
    :cond_2
    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isTextOrXml()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 1042
    const-string v3, "\ud83d\udcdd"

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1043
    const v3, -0x791054

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 1044
    :cond_3
    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isResource()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 1045
    const-string v3, "\ud83c\udfa8"

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1046
    const v3, -0xa11e01

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 1048
    :cond_4
    const-string v10, "\ud83d\udcc4"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1049
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1051
    :goto_1
    invoke-virtual {v8}, Lcom/openiv/gtavloader/rpf/RpfEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1052
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->getFormattedSize()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isCompressed()Z

    move-result v10

    const-string v11, ""

    if-eqz v10, :cond_5

    const-string v10, " (Deflate compressed)"

    const-string v12, " (Deflate Compressed)"

    invoke-static {v10, v12}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_5
    move-object v10, v11

    :goto_2
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v9}, Lcom/openiv/gtavloader/rpf/RpfFileEntry;->isEncrypted()Z

    move-result v10

    if-eqz v10, :cond_6

    const-string v11, " \u2022 \ud83d\udd12 Encrypted"

    :cond_6
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1054
    .end local v9    # "rpfFileEntry":Lcom/openiv/gtavloader/rpf/RpfFileEntry;
    :goto_3
    rem-int/lit8 v3, v1, 0x2

    if-nez v3, :cond_7

    iget-object v3, v0, Lcom/openiv/gtavloader/rpf/RpfEditorActivity$EntryAdapter;->this$0:Lcom/openiv/gtavloader/rpf/RpfEditorActivity;

    const/4 v9, -0x1

    const v10, 0x3d75c28f    # 0.06f

    invoke-static {v3, v4, v9, v10}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v3

    goto :goto_4

    :cond_7
    const/4 v3, 0x0

    :goto_4
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1055
    return-object v7
.end method
