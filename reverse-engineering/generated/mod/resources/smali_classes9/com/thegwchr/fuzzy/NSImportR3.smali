.class public final Lcom/thegwchr/fuzzy/NSImportR3;
.super Ljava/lang/Object;
.source "NSImportR3.java"


# static fields
.field static final FEMALE:Ljava/lang/String; = "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"

.field static final MALE:Ljava/lang/String; = "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\n      <Pedtype>CIVMALE</Pedtype>\n      <MovementClipSet>move_m@generic</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\n      <RelationshipGroup>CIVMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Male</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Ljava/io/InputStream;I)Ljava/io/InputStream;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    new-instance v0, Ljava/io/PushbackInputStream;

    const/16 v1, 0x8

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 9
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    .line 10
    :goto_0
    if-ge v4, v1, :cond_0

    rsub-int/lit8 v5, v4, 0x8

    invoke-virtual {v0, v2, v4, v5}, Ljava/io/PushbackInputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_0

    add-int/2addr v4, v5

    goto :goto_0

    .line 11
    :cond_0
    if-lez v4, :cond_1

    invoke-virtual {v0, v2, v3, v4}, Ljava/io/PushbackInputStream;->unread([BII)V

    .line 12
    :cond_1
    const/16 v5, 0x52

    const/4 v6, 0x5

    const/4 v7, 0x7

    const/4 v8, 0x1

    const/4 v9, 0x4

    const/4 v10, 0x2

    const/4 v11, 0x3

    if-lt v4, v7, :cond_3

    aget-byte v12, v2, v3

    if-ne v12, v5, :cond_3

    aget-byte v12, v2, v8

    const/16 v13, 0x61

    if-ne v12, v13, :cond_3

    aget-byte v12, v2, v10

    const/16 v13, 0x72

    if-ne v12, v13, :cond_3

    aget-byte v12, v2, v11

    const/16 v13, 0x21

    if-ne v12, v13, :cond_3

    aget-byte v12, v2, v9

    const/16 v13, 0x1a

    if-ne v12, v13, :cond_3

    aget-byte v12, v2, v6

    if-eq v12, v7, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RAR is not supported yet. Extract the archive and ZIP its model files, then import again."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13
    :cond_3
    :goto_1
    const/16 v12, 0x37

    const/4 v13, 0x6

    if-lt v4, v13, :cond_5

    aget-byte v14, v2, v3

    if-ne v14, v12, :cond_5

    aget-byte v14, v2, v8

    const/16 v15, 0x7a

    if-ne v14, v15, :cond_5

    aget-byte v14, v2, v10

    and-int/lit16 v14, v14, 0xff

    const/16 v15, 0xbc

    if-ne v14, v15, :cond_5

    aget-byte v14, v2, v11

    and-int/lit16 v14, v14, 0xff

    const/16 v15, 0xaf

    if-ne v14, v15, :cond_5

    aget-byte v14, v2, v9

    const/16 v15, 0x27

    if-ne v14, v15, :cond_5

    aget-byte v14, v2, v6

    const/16 v15, 0x1c

    if-eq v14, v15, :cond_4

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "7Z is not supported yet. Extract and ZIP the files first."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 14
    :cond_5
    :goto_2
    const/16 v14, 0x50

    if-lt v4, v9, :cond_9

    aget-byte v15, v2, v3

    if-ne v15, v14, :cond_9

    aget-byte v15, v2, v8

    const/16 v5, 0x4b

    if-ne v15, v5, :cond_9

    aget-byte v5, v2, v10

    if-ne v5, v11, :cond_6

    aget-byte v5, v2, v11

    if-eq v5, v9, :cond_8

    :cond_6
    aget-byte v5, v2, v10

    if-ne v5, v6, :cond_7

    aget-byte v5, v2, v11

    if-eq v5, v13, :cond_8

    :cond_7
    aget-byte v5, v2, v10

    if-ne v5, v7, :cond_9

    aget-byte v5, v2, v11

    if-ne v5, v1, :cond_9

    :cond_8
    return-object v0

    .line 15
    :cond_9
    if-lt v4, v9, :cond_a

    aget-byte v1, v2, v3

    if-ne v1, v12, :cond_a

    aget-byte v1, v2, v8

    const/16 v3, 0x46

    if-ne v1, v3, :cond_a

    aget-byte v1, v2, v10

    if-ne v1, v14, :cond_a

    aget-byte v1, v2, v11

    const/16 v2, 0x52

    if-ne v1, v2, :cond_a

    return-object v0

    .line 16
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unsupported file. Select a valid DLC RPF or ZIP archive."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static metadata(Ljava/util/Map;Ljava/nio/file/Path;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/nio/file/Path;",
            ">;",
            "Ljava/nio/file/Path;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    const/4 v0, 0x1

    if-eq p2, v0, :cond_8

    const-string v1, "peds.meta"

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 20
    :cond_0
    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    .line 21
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x4

    const-string v6, ".ydd"

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 22
    :cond_2
    invoke-virtual {v2}, Ljava/util/TreeSet;->size()I

    move-result v3

    if-ne v3, v0, :cond_7

    .line 23
    invoke-virtual {v2}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 24
    const-string v3, "[a-z0-9_]{1,48}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 25
    new-array v3, v5, [Ljava/lang/String;

    aput-object v6, v3, v7

    const-string v4, ".yft"

    aput-object v4, v3, v0

    const/4 v4, 0x2

    const-string v6, ".ymt"

    aput-object v6, v3, v4

    const-string v4, ".ytd"

    const/4 v6, 0x3

    aput-object v4, v3, v6

    move v4, v7

    :goto_1
    if-ge v4, v5, :cond_4

    aget-object v8, v3, v4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Missing PED resource: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_4
    if-ne p2, v6, :cond_5

    const-string p2, "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\n      <Pedtype>CIVMALE</Pedtype>\n      <MovementClipSet>move_m@generic</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\n      <RelationshipGroup>CIVMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Male</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"

    goto :goto_2

    :cond_5
    const-string p2, "<?xml version=\'1.0\' encoding=\'utf-8\'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>"

    :goto_2
    const-string v3, "__MODEL__"

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 27
    const-string v2, "generated_peds.meta"

    invoke-interface {p1, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    .line 28
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    sget-object v2, Ljava/nio/file/StandardOpenOption;->CREATE_NEW:Ljava/nio/file/StandardOpenOption;

    aput-object v2, v0, v7

    invoke-static {p1, p2, v0}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 29
    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    return-void

    .line 24
    :cond_6
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid PED model name: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 22
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Auto PED META needs exactly one model. For multiple models, include peds.meta."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 19
    :cond_8
    :goto_3
    return-void
.end method
