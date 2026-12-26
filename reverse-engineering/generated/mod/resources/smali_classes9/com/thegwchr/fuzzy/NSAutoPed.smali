.class public final Lcom/thegwchr/fuzzy/NSAutoPed;
.super Ljava/lang/Object;
.source "NSAutoPed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/NSAutoPed$Scan;,
        Lcom/thegwchr/fuzzy/NSAutoPed$N;
    }
.end annotation


# static fields
.field static final EXT:[Ljava/lang/String;

.field static final LIMIT:J = 0x80000000L


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 11
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ".ydd"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ".yft"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, ".ymt"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, ".ytd"

    aput-object v2, v0, v1

    sput-object v0, Lcom/thegwchr/fuzzy/NSAutoPed;->EXT:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static ceil(J)J
    .locals 2

    .line 70
    const-wide/16 v0, 0x1ff

    add-long/2addr p0, v0

    const-wide/16 v0, 0x200

    div-long/2addr p0, v0

    return-wide p0
.end method

.method public static convert(Ljava/io/InputStream;Ljava/nio/file/Path;)Ljava/nio/file/Path;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    move-object/from16 v0, p1

    new-instance v1, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;-><init>(Ljava/nio/file/Path;)V

    const/4 v2, 0x0

    move-object/from16 v3, p0

    invoke-virtual {v1, v3, v2}, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->zip(Ljava/io/InputStream;I)V

    iget-object v3, v1, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->files:Ljava/util/Map;

    .line 53
    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, ".ydd"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x4

    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 54
    :cond_1
    invoke-virtual {v4}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_e

    .line 55
    invoke-virtual {v4}, Ljava/util/TreeSet;->size()I

    move-result v5

    const/16 v6, 0x40

    if-gt v5, v6, :cond_d

    .line 56
    invoke-virtual {v4}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "[a-z0-9_]{1,48}"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    sget-object v7, Lcom/thegwchr/fuzzy/NSAutoPed;->EXT:[Ljava/lang/String;

    array-length v8, v7

    move v9, v2

    :goto_1
    if-ge v9, v8, :cond_2

    aget-object v10, v7, v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing PED resource: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid model name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :cond_5
    const-string v5, "peds.meta"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/nio/file/Path;

    .line 58
    if-eqz v6, :cond_8

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSAutoPed;->parse(Ljava/nio/file/Path;)Lorg/w3c/dom/Document;

    move-result-object v1

    const-string v7, "Name"

    invoke-interface {v1, v7}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v1

    new-instance v7, Ljava/util/TreeSet;

    invoke-direct {v7}, Ljava/util/TreeSet;-><init>()V

    move v8, v2

    :goto_2
    invoke-interface {v1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v9

    if-ge v8, v9, :cond_6

    invoke-interface {v1, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto/16 :goto_4

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "peds.meta model names do not match complete resources"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 59
    :cond_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "</Item>"

    const-string v10, "<Item>"

    const-string v11, "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"

    if-eqz v8, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iget-object v12, v1, Lcom/thegwchr/fuzzy/NSAutoPed$Scan;->notes:Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->profile(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    const/4 v13, 0x3

    if-ne v12, v13, :cond_9

    const-string v11, "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\n      <Pedtype>CIVMALE</Pedtype>\n      <MovementClipSet>move_m@generic</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\n      <RelationshipGroup>CIVMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Male</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"

    :cond_9
    invoke-virtual {v11, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v11, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x7

    invoke-virtual {v11, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const-string v10, "__MODEL__"

    invoke-virtual {v9, v10, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v11, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v11, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x7

    invoke-virtual {v11, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "generated_peds.meta"

    invoke-static {v0, v6, v1}, Lcom/thegwchr/fuzzy/NSAutoPed;->textFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSAutoPed;->parse(Ljava/nio/file/Path;)Lorg/w3c/dom/Document;

    .line 60
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ns_ped_"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dlc_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_AUTOGEN"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ":/common/data/peds.meta"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":/%PLATFORM%/models/cdimages/peds.rpf"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 61
    new-instance v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v12, ""

    invoke-direct {v11, v12}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    sget-object v2, Lcom/thegwchr/fuzzy/NSAutoPed;->EXT:[Ljava/lang/String;

    array-length v15, v2

    move-object/from16 v16, v13

    const/4 v13, 0x0

    :goto_6
    if-ge v13, v15, :cond_b

    move/from16 v17, v15

    aget-object v15, v2, v13

    move-object/from16 v18, v2

    new-instance v2, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-object/from16 v19, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v20, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/file/Path;

    const/4 v15, 0x1

    invoke-direct {v2, v4, v5, v15}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    invoke-virtual {v11, v2}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    add-int/lit8 v13, v13, 0x1

    move/from16 v15, v17

    move-object/from16 v2, v18

    move-object/from16 v4, v19

    move-object/from16 v5, v20

    goto :goto_6

    :cond_b
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v13, v16

    const/4 v2, 0x0

    goto :goto_5

    .line 62
    :cond_c
    move-object/from16 v19, v4

    move-object/from16 v20, v5

    const-string v2, "peds.rpf"

    invoke-interface {v0, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3, v11}, Lcom/thegwchr/fuzzy/NSAutoPed;->write(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSAutoPed$N;)V

    .line 63
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<?xml version=\"1.0\" encoding=\"UTF-8\"?><CDataFileMgr__ContentsOfDataFileXml><disabledFiles/><includedXmlFiles/><includedDataFiles/><dataFiles>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "PED_METADATA_FILE"

    const/4 v11, 0x0

    invoke-static {v9, v5, v11}, Lcom/thegwchr/fuzzy/NSAutoPed;->item(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "RPF_FILE"

    const/4 v11, 0x1

    invoke-static {v10, v5, v11}, Lcom/thegwchr/fuzzy/NSAutoPed;->item(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</dataFiles><contentChangeSets><Item><changeSetName>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</changeSetName><filesToDisable/><filesToEnable><Item>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</Item><Item>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</Item></filesToEnable><txdToLoad/><txdToUnload/><residentResources/><unregisterResources/></Item></contentChangeSets><patchFiles/></CDataFileMgr__ContentsOfDataFileXml>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 64
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "<?xml version=\"1.0\" encoding=\"UTF-8\"?><SSetupData><deviceName>"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "</deviceName><datFile>content.xml</datFile><timeStamp>19/6/2016 09:55:00</timeStamp><nameHash>"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "</nameHash><contentChangeSetGroups><Item><NameHash>GROUP_STARTUP</NameHash><ContentChangeSets><Item>"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "</Item></ContentChangeSets></Item></contentChangeSetGroups><type>EXTRACONTENT_COMPAT_PACK</type><order value=\"9\"/></SSetupData>"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 65
    new-instance v5, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    invoke-direct {v5, v12}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    new-instance v7, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v8, "android"

    invoke-direct {v7, v8}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-result-object v7

    new-instance v8, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v9, "models"

    invoke-direct {v8, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-result-object v7

    new-instance v8, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v9, "cdimages"

    invoke-direct {v8, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-result-object v7

    new-instance v8, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const/4 v9, 0x0

    invoke-direct {v8, v2, v3, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    invoke-virtual {v7, v8}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    new-instance v2, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v3, "common"

    invoke-direct {v2, v3}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v7, "data"

    invoke-direct {v3, v7}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    move-object/from16 v7, v20

    invoke-direct {v3, v7, v6, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    new-instance v2, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v3, "content.xml"

    invoke-static {v0, v3, v4}, Lcom/thegwchr/fuzzy/NSAutoPed;->textFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-direct {v2, v3, v4, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    invoke-virtual {v5, v2}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    new-instance v2, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    const-string v3, "setup2.xml"

    invoke-static {v0, v3, v1}, Lcom/thegwchr/fuzzy/NSAutoPed;->textFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-direct {v2, v3, v1, v9}, Lcom/thegwchr/fuzzy/NSAutoPed$N;-><init>(Ljava/lang/String;Ljava/nio/file/Path;Z)V

    invoke-virtual {v5, v2}, Lcom/thegwchr/fuzzy/NSAutoPed$N;->add(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Lcom/thegwchr/fuzzy/NSAutoPed$N;

    .line 66
    const-string v1, "dlc.rpf"

    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/NSAutoPed;->write(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSAutoPed$N;)V

    const-string v2, ", "

    move-object/from16 v3, v19

    invoke-static {v2, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "spawn-names.txt"

    invoke-static {v0, v3, v2}, Lcom/thegwchr/fuzzy/NSAutoPed;->textFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;

    return-object v1

    .line 55
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many PED models in archive"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 54
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No PED models found (YDD required)"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static describe(Ljava/lang/String;Ljava/nio/file/Path;)Ljava/lang/String;
    .locals 2

    .line 80
    :try_start_0
    const-string v0, "spawn-names.txt"

    invoke-interface {p1, v0}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p1, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | Spawn: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSAutoPed;->text(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (test in game)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    :cond_0
    return-object p0
.end method

.method static item(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<Item><filename>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "</filename><fileType>"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "</fileType><overlay value=\"false\"/><disabled value=\"true\"/><persistent value=\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\"/></Item>"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$write$0(Lcom/thegwchr/fuzzy/NSAutoPed$N;)Ljava/lang/String;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/thegwchr/fuzzy/NSAutoPed$N;->name:Ljava/lang/String;

    return-object p0
.end method

.method static le(Ljava/io/RandomAccessFile;JI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    mul-int/lit8 v1, v0, 0x8

    ushr-long v1, p1, v1

    long-to-int v1, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p0, v1}, Ljava/io/RandomAccessFile;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    const/4 v0, 0x1

    aget-object v0, p0, v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    new-array v2, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->createDirectories(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    aget-object p0, p0, v1

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {p0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    new-array v1, v1, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v1}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v2, 0x4

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/NSImportR3;->check(Ljava/io/InputStream;I)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/NSAutoPed;->convert(Ljava/io/InputStream;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_1

    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0
.end method

.method static parse(Ljava/nio/file/Path;)Lorg/w3c/dom/Document;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSXmlCompat;->parse(Ljava/nio/file/Path;)Lorg/w3c/dom/Document;

    move-result-object p0

    return-object p0
.end method

.method static profile(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 38
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 39
    const-string v0, ".*(^|_)(female|woman|girl)(_|$).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_5

    const-string v0, "mp_f_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 40
    :cond_0
    const-string v0, ".*(^|_)(male|man|boy)(_|$).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_4

    const-string v0, "mp_m_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    .line 41
    :cond_1
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 42
    const-string p1, "(?s).*\\b(female|woman|girl)\\b.*"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "(?s).*\\b(male|man|boy)\\b.*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    .line 43
    if-eqz p1, :cond_2

    if-nez p0, :cond_2

    return v1

    :cond_2
    if-eqz p0, :cond_3

    if-nez p1, :cond_3

    return v2

    .line 44
    :cond_3
    return v1

    .line 40
    :cond_4
    :goto_0
    return v2

    .line 39
    :cond_5
    :goto_1
    return v1
.end method

.method static text(Ljava/nio/file/Path;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method static textFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;)Ljava/nio/file/Path;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-interface {p0, p1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/nio/file/OpenOption;

    invoke-static {p0, p1, p2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    return-object p0
.end method

.method static u32([BI)J
    .locals 7

    .line 71
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static write(Ljava/nio/file/Path;Lcom/thegwchr/fuzzy/NSAutoPed$N;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 75
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0x8

    const-wide/16 v6, 0x0

    const/16 v8, 0x10

    if-ge v3, v4, :cond_4

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    iput v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->off:I

    iget-object v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->name:Ljava/lang/String;

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->write([B)V

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget-object v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    if-nez v9, :cond_0

    iget-object v5, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->children:Ljava/util/List;

    new-instance v6, Lcom/thegwchr/fuzzy/NSAutoPed$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/thegwchr/fuzzy/NSAutoPed$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v6}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    iput v5, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->index:I

    iget-object v4, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->children:Ljava/util/List;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2

    :cond_0
    iget-object v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    invoke-static {v9}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v9

    iput-wide v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    iget-wide v9, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    cmp-long v6, v9, v6

    if-lez v6, :cond_3

    iget-wide v6, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    const-wide v9, 0x80000000L

    cmp-long v6, v6, v9

    if-gtz v6, :cond_3

    iget-boolean v6, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v6, :cond_2

    new-array v6, v8, [B

    new-instance v7, Ljava/io/DataInputStream;

    iget-object v8, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    new-array v9, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v8, v9}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_0
    invoke-virtual {v7, v6}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v7}, Ljava/io/DataInputStream;->close()V

    invoke-static {v6, v2}, Lcom/thegwchr/fuzzy/NSAutoPed;->u32([BI)J

    move-result-wide v7

    const-wide/32 v9, 0x37435352

    cmp-long v7, v7, v9

    if-nez v7, :cond_1

    iget-wide v7, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    const-wide/16 v9, 0x11

    cmp-long v7, v7, v9

    if-ltz v7, :cond_1

    invoke-static {v6, v5}, Lcom/thegwchr/fuzzy/NSAutoPed;->u32([BI)J

    move-result-wide v7

    long-to-int v5, v7

    iput v5, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->sys:I

    const/16 v5, 0xc

    invoke-static {v6, v5}, Lcom/thegwchr/fuzzy/NSAutoPed;->u32([BI)J

    move-result-wide v5

    long-to-int v5, v5

    iput v5, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->gfx:I

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not RSC7: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    invoke-virtual {v7}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_3
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lcom/thegwchr/fuzzy/NSAutoPed$N;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const v4, 0xfff0

    if-gt v3, v4, :cond_14

    :goto_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    rem-int/2addr v3, v8

    if-eqz v3, :cond_5

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_3

    .line 77
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v9, 0x10

    mul-long/2addr v3, v9

    add-long/2addr v3, v9

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    int-to-long v9, v9

    add-long/2addr v3, v9

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/NSAutoPed;->ceil(J)J

    move-result-wide v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_6
    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    iget-object v11, v10, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    if-eqz v11, :cond_6

    iput-wide v3, v10, Lcom/thegwchr/fuzzy/NSAutoPed$N;->sector:J

    iget-wide v10, v10, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    invoke-static {v10, v11}, Lcom/thegwchr/fuzzy/NSAutoPed;->ceil(J)J

    move-result-wide v10

    add-long/2addr v3, v10

    const-wide/32 v10, 0x7fffff

    cmp-long v10, v3, v10

    if-gez v10, :cond_7

    goto :goto_4

    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_8
    new-instance v9, Ljava/io/RandomAccessFile;

    invoke-interface/range {p0 .. p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v10

    const-string v11, "rw"

    invoke-direct {v9, v10, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_2
    invoke-virtual {v9, v6, v7}, Ljava/io/RandomAccessFile;->setLength(J)V

    const-wide/32 v10, 0x52504637

    const/4 v12, 0x4

    invoke-static {v9, v10, v11, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v10

    int-to-long v10, v10

    invoke-static {v9, v10, v11, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v10

    int-to-long v10, v10

    invoke-static {v9, v10, v11, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    const-wide/32 v10, 0x4e45504f

    invoke-static {v9, v10, v11, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-wide/32 v13, 0xffffff

    const/4 v15, 0x2

    if-eqz v11, :cond_e

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    iget-object v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    if-nez v6, :cond_9

    iget v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->off:I

    int-to-long v6, v6

    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    const-wide/32 v6, 0x7fffff00

    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->index:I

    int-to-long v6, v6

    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget-object v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->children:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-long v6, v6

    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    goto :goto_a

    :cond_9
    iget v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->off:I

    int-to-long v6, v6

    invoke-static {v9, v6, v7, v15}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v6, :cond_a

    iget-wide v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    goto :goto_6

    :cond_a
    const-wide/16 v6, 0x0

    :goto_6
    const/4 v13, 0x3

    invoke-static {v9, v6, v7, v13}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget-wide v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->sector:J

    iget-boolean v14, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v14, :cond_b

    const/high16 v14, 0x800000

    goto :goto_7

    :cond_b
    move v14, v2

    :goto_7
    int-to-long v14, v14

    or-long/2addr v6, v14

    invoke-static {v9, v6, v7, v13}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v6, :cond_c

    iget v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->sys:I

    int-to-long v6, v6

    goto :goto_8

    :cond_c
    iget-wide v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    :goto_8
    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    iget-boolean v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v6, :cond_d

    iget v6, v11, Lcom/thegwchr/fuzzy/NSAutoPed$N;->gfx:I

    int-to-long v6, v6

    goto :goto_9

    :cond_d
    const-wide/16 v6, 0x0

    :goto_9
    invoke-static {v9, v6, v7, v12}, Lcom/thegwchr/fuzzy/NSAutoPed;->le(Ljava/io/RandomAccessFile;JI)V

    :goto_a
    const-wide/16 v6, 0x0

    goto :goto_5

    :cond_e
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/io/RandomAccessFile;->write([B)V

    const/high16 v1, 0x10000

    new-array v1, v1, [B

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-wide/16 v10, 0x200

    if-eqz v6, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;

    iget-object v7, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    if-eqz v7, :cond_12

    iget-wide v13, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->sector:J

    mul-long/2addr v13, v10

    invoke-virtual {v9, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v7, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->file:Ljava/nio/file/Path;

    new-array v10, v2, [Ljava/nio/file/OpenOption;

    invoke-static {v7, v10}, Ljava/nio/file/Files;->newInputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    iget-boolean v10, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->res:Z

    if-eqz v10, :cond_f

    iget-wide v10, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    const-wide/32 v12, 0xffffff

    cmp-long v10, v10, v12

    if-ltz v10, :cond_f

    new-array v10, v8, [B

    new-instance v11, Ljava/io/DataInputStream;

    invoke-direct {v11, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v11, v10}, Ljava/io/DataInputStream;->readFully([B)V

    iget-wide v12, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    long-to-int v11, v12

    int-to-byte v11, v11

    const/4 v12, 0x7

    aput-byte v11, v10, v12

    iget-wide v11, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    ushr-long/2addr v11, v5

    long-to-int v11, v11

    int-to-byte v11, v11

    const/16 v12, 0xe

    aput-byte v11, v10, v12

    iget-wide v11, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    ushr-long/2addr v11, v8

    long-to-int v11, v11

    int-to-byte v11, v11

    const/4 v12, 0x5

    aput-byte v11, v10, v12

    iget-wide v11, v6, Lcom/thegwchr/fuzzy/NSAutoPed$N;->size:J

    const/16 v6, 0x18

    ushr-long/2addr v11, v6

    long-to-int v6, v11

    int-to-byte v6, v6

    aput-byte v6, v10, v15

    invoke-virtual {v9, v10}, Ljava/io/RandomAccessFile;->write([B)V

    :cond_f
    :goto_c
    invoke-virtual {v7, v1}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v10, -0x1

    if-eq v6, v10, :cond_10

    invoke-virtual {v9, v1, v2, v6}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_c

    :cond_10
    if-eqz v7, :cond_12

    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_e

    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v7, :cond_11

    :try_start_5
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_d

    :catchall_3
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_11
    :goto_d
    throw v1

    :cond_12
    :goto_e
    const-wide/32 v13, 0xffffff

    goto :goto_b

    :cond_13
    mul-long/2addr v3, v10

    invoke-virtual {v9, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V

    .line 79
    return-void

    .line 78
    :catchall_4
    move-exception v0

    move-object v1, v0

    :try_start_7
    invoke-virtual {v9}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_f

    :catchall_5
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v1

    .line 76
    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF names too large"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
