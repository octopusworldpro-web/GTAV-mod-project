package com.thegwchr.fuzzy;

import java.io.IOException;
import java.io.InputStream;
import java.io.PushbackInputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.Map;
import java.util.TreeSet;

/* loaded from: classes9.dex */
public final class NSImportR3 {
    static final String FEMALE = "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>";
    static final String MALE = "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\n      <Pedtype>CIVMALE</Pedtype>\n      <MovementClipSet>move_m@generic</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\n      <RelationshipGroup>CIVMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Male</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>";

    public static InputStream check(InputStream inputStream, int i) throws IOException {
        PushbackInputStream pushbackInputStream = new PushbackInputStream(inputStream, 8);
        byte[] bArr = new byte[8];
        int i2 = 0;
        while (i2 < 8) {
            int read = pushbackInputStream.read(bArr, i2, 8 - i2);
            if (read <= 0) {
                break;
            }
            i2 += read;
        }
        if (i2 > 0) {
            pushbackInputStream.unread(bArr, 0, i2);
        }
        if (i2 >= 7 && bArr[0] == 82 && bArr[1] == 97 && bArr[2] == 114 && bArr[3] == 33 && bArr[4] == 26 && bArr[5] == 7) {
            throw new IOException("RAR is not supported yet. Extract the archive and ZIP its model files, then import again.");
        }
        if (i2 >= 6 && bArr[0] == 55 && bArr[1] == 122 && (bArr[2] & 255) == 188 && (bArr[3] & 255) == 175 && bArr[4] == 39 && bArr[5] == 28) {
            throw new IOException("7Z is not supported yet. Extract and ZIP the files first.");
        }
        if (i2 >= 4 && bArr[0] == 80 && bArr[1] == 75 && ((bArr[2] == 3 && bArr[3] == 4) || ((bArr[2] == 5 && bArr[3] == 6) || (bArr[2] == 7 && bArr[3] == 8)))) {
            return pushbackInputStream;
        }
        if (i2 >= 4 && bArr[0] == 55 && bArr[1] == 70 && bArr[2] == 80 && bArr[3] == 82) {
            return pushbackInputStream;
        }
        throw new IOException("Unsupported file. Select a valid DLC RPF or ZIP archive.");
    }

    public static void metadata(Map<String, Path> map, Path path, int i) throws IOException {
        if (i == 1 || map.containsKey("peds.meta")) {
            return;
        }
        TreeSet treeSet = new TreeSet();
        for (String str : map.keySet()) {
            if (str.endsWith(".ydd")) {
                treeSet.add(str.substring(0, str.length() - 4));
            }
        }
        if (treeSet.size() != 1) {
            throw new IOException("Auto PED META needs exactly one model. For multiple models, include peds.meta.");
        }
        String str2 = (String) treeSet.first();
        if (!str2.matches("[a-z0-9_]{1,48}")) {
            throw new IOException("Invalid PED model name: " + str2);
        }
        String[] strArr = {".ydd", ".yft", ".ymt", ".ytd"};
        for (int i2 = 0; i2 < 4; i2++) {
            String str3 = strArr[i2];
            if (!map.containsKey(str2 + str3)) {
                throw new IOException("Missing PED resource: " + str2 + str3);
            }
        }
        String replace = (i == 3 ? MALE : FEMALE).replace("__MODEL__", str2);
        Path resolve = path.resolve("generated_peds.meta");
        Files.write(resolve, replace.getBytes(StandardCharsets.UTF_8), StandardOpenOption.CREATE_NEW);
        map.put("peds.meta", resolve);
    }
}
