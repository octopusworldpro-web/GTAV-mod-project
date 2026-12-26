package com.thegwchr.fuzzy;

import com.thegwchr.fuzzy.NSAutoPed;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.Function;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import me.zhanghai.android.libarchive.Archive;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;

/* loaded from: classes9.dex */
public final class NSAutoPed {
    static final String[] EXT = {".ydd", ".yft", ".ymt", ".ytd"};
    static final long LIMIT = 2147483648L;

    static Document parse(Path path) throws Exception {
        return NSXmlCompat.parse(path);
    }

    static final class Scan {
        int count;
        final Path dir;
        int serial;
        long total;
        StringBuilder notes = new StringBuilder();
        final Map<String, Path> files = new TreeMap();

        Scan(Path path) {
            this.dir = path;
        }

        long copy(InputStream inputStream, OutputStream outputStream, long j, boolean z) throws IOException {
            byte[] bArr = new byte[Archive.FORMAT_CPIO];
            long j2 = 0;
            while (true) {
                int read = inputStream.read(bArr);
                if (read == -1) {
                    return j2;
                }
                long j3 = read;
                this.total += j3;
                if (this.total > NSAutoPed.LIMIT) {
                    throw new IOException("Expanded archive exceeds 2 GiB");
                }
                long j4 = j2 + j3;
                if (j4 <= j) {
                    outputStream.write(bArr, 0, read);
                    j2 = j4;
                } else if (!z) {
                    throw new IOException("Archive entry too large");
                }
            }
        }

        void zip(InputStream inputStream, int i) throws IOException {
            String lowerCase;
            if (i > 3) {
                throw new IOException("Too many nested ZIP levels");
            }
            ZipInputStream zipInputStream = new ZipInputStream(new BufferedInputStream(inputStream));
            while (true) {
                try {
                    ZipEntry nextEntry = zipInputStream.getNextEntry();
                    if (nextEntry == null) {
                        zipInputStream.close();
                        return;
                    }
                    int i2 = this.count + 1;
                    this.count = i2;
                    if (i2 > 4096) {
                        throw new IOException("Too many archive entries");
                    }
                    if (!nextEntry.isDirectory()) {
                        String replace = nextEntry.getName().replace('\\', '/');
                        lowerCase = replace.substring(replace.lastIndexOf(47) + 1).toLowerCase(Locale.ROOT);
                        if (lowerCase.endsWith(".zip")) {
                            Path createTempFile = Files.createTempFile(this.dir, "nested-", ".zip", new FileAttribute[0]);
                            try {
                                OutputStream newOutputStream = Files.newOutputStream(createTempFile, new OpenOption[0]);
                                try {
                                    copy(zipInputStream, newOutputStream, NSAutoPed.LIMIT, false);
                                    if (newOutputStream != null) {
                                        newOutputStream.close();
                                    }
                                    InputStream newInputStream = Files.newInputStream(createTempFile, new OpenOption[0]);
                                    try {
                                        zip(newInputStream, i + 1);
                                        if (newInputStream != null) {
                                            newInputStream.close();
                                        }
                                    } catch (Throwable th) {
                                        if (newInputStream == null) {
                                            throw th;
                                        }
                                        try {
                                            newInputStream.close();
                                            throw th;
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                            throw th;
                                        }
                                    }
                                } catch (Throwable th3) {
                                    if (newOutputStream == null) {
                                        throw th3;
                                    }
                                    try {
                                        newOutputStream.close();
                                        throw th3;
                                    } catch (Throwable th4) {
                                        th3.addSuppressed(th4);
                                        throw th3;
                                    }
                                }
                            } finally {
                                Files.deleteIfExists(createTempFile);
                            }
                        } else {
                            if (lowerCase.equals("dlc.rpf")) {
                                throw new IOException("Ready DLC found. Choose DLC PACK / AUTO.");
                            }
                            boolean equals = lowerCase.equals("peds.meta");
                            for (String str : NSAutoPed.EXT) {
                                equals |= lowerCase.endsWith(str);
                            }
                            if (equals) {
                                if (!lowerCase.matches("[a-z0-9_]+\\.(ydd|yft|ymt|ytd|meta)") || this.files.containsKey(lowerCase)) {
                                    break;
                                }
                                Path path = this.dir;
                                StringBuilder append = new StringBuilder().append("asset-");
                                int i3 = this.serial;
                                this.serial = i3 + 1;
                                Path resolve = path.resolve(append.append(i3).toString());
                                OutputStream newOutputStream2 = Files.newOutputStream(resolve, new OpenOption[0]);
                                try {
                                    copy(zipInputStream, newOutputStream2, lowerCase.equals("peds.meta") ? 8388608L : NSAutoPed.LIMIT, false);
                                    if (newOutputStream2 != null) {
                                        newOutputStream2.close();
                                    }
                                    this.files.put(lowerCase, resolve);
                                } finally {
                                }
                            } else if (!lowerCase.endsWith(".txt") || this.notes.length() >= 65536) {
                                copy(zipInputStream, new OutputStream() { // from class: com.thegwchr.fuzzy.NSAutoPed.Scan.1
                                    @Override // java.io.OutputStream
                                    public void write(int i4) {
                                    }

                                    @Override // java.io.OutputStream
                                    public void write(byte[] bArr, int i4, int i5) {
                                    }
                                }, NSAutoPed.LIMIT, true);
                            } else {
                                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                copy(zipInputStream, byteArrayOutputStream, 65536L, true);
                                this.notes.append(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8)).append('\n');
                            }
                        }
                    }
                } catch (Throwable th5) {
                    try {
                        zipInputStream.close();
                    } catch (Throwable th6) {
                        th5.addSuppressed(th6);
                    }
                    throw th5;
                }
            }
            throw new IOException("Duplicate or invalid PED resource: " + lowerCase);
        }
    }

    static int profile(String str, String str2) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.matches(".*(^|_)(female|woman|girl)(_|$).*") || lowerCase.startsWith("mp_f_")) {
            return 2;
        }
        if (lowerCase.matches(".*(^|_)(male|man|boy)(_|$).*") || lowerCase.startsWith("mp_m_")) {
            return 3;
        }
        String lowerCase2 = str2.toLowerCase(Locale.ROOT);
        boolean matches = lowerCase2.matches("(?s).*\\b(female|woman|girl)\\b.*");
        boolean matches2 = lowerCase2.matches("(?s).*\\b(male|man|boy)\\b.*");
        return ((!matches || matches2) && matches2 && !matches) ? 3 : 2;
    }

    static String text(Path path) throws IOException {
        return new String(Files.readAllBytes(path), StandardCharsets.UTF_8);
    }

    static Path textFile(Path path, String str, String str2) throws IOException {
        Path resolve = path.resolve(str);
        Files.write(resolve, str2.getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
        return resolve;
    }

    public static Path convert(InputStream inputStream, Path path) throws Exception {
        Scan scan = new Scan(path);
        scan.zip(inputStream, 0);
        Map<String, Path> map = scan.files;
        TreeSet treeSet = new TreeSet();
        for (String str : map.keySet()) {
            if (str.endsWith(".ydd")) {
                treeSet.add(str.substring(0, str.length() - 4));
            }
        }
        if (treeSet.isEmpty()) {
            throw new IOException("No PED models found (YDD required)");
        }
        if (treeSet.size() > 64) {
            throw new IOException("Too many PED models in archive");
        }
        Iterator it = treeSet.iterator();
        while (it.hasNext()) {
            String str2 = (String) it.next();
            if (!str2.matches("[a-z0-9_]{1,48}")) {
                throw new IOException("Invalid model name: " + str2);
            }
            for (String str3 : EXT) {
                if (!map.containsKey(str2 + str3)) {
                    throw new IOException("Missing PED resource: " + str2 + str3);
                }
            }
        }
        String str4 = "peds.meta";
        Path path2 = map.get("peds.meta");
        if (path2 != null) {
            NodeList elementsByTagName = parse(path2).getElementsByTagName("Name");
            TreeSet treeSet2 = new TreeSet();
            for (int i = 0; i < elementsByTagName.getLength(); i++) {
                treeSet2.add(elementsByTagName.item(i).getTextContent().trim().toLowerCase(Locale.ROOT));
            }
            if (!treeSet2.equals(treeSet)) {
                throw new IOException("peds.meta model names do not match complete resources");
            }
        } else {
            StringBuilder sb = new StringBuilder();
            Iterator it2 = treeSet.iterator();
            while (true) {
                String str5 = "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>";
                if (!it2.hasNext()) {
                    break;
                }
                String str6 = (String) it2.next();
                if (profile(str6, scan.notes.toString()) == 3) {
                    str5 = "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\n      <Pedtype>CIVMALE</Pedtype>\n      <MovementClipSet>move_m@generic</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\n      <RelationshipGroup>CIVMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Male</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>";
                }
                sb.append(str5.substring(str5.indexOf("<Item>"), str5.indexOf("</Item>") + 7).replace("__MODEL__", str6));
            }
            path2 = textFile(path, "generated_peds.meta", "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>".substring(0, "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>".indexOf("<Item>")) + ((Object) sb) + "<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>".substring("<?xml version='1.0' encoding='utf-8'?>\n<CPedModelInfo__InitDataList>\n  <residentTxd>comp_peds_generic</residentTxd>\n  <residentAnims />\n  <InitDatas>\n    <Item>\n      <Name>__MODEL__</Name>\n      <ClipDictionaryName>move_f@generic</ClipDictionaryName>\n      <ExpressionSetName>expr_set_ambient_female</ExpressionSetName>\n      <Pedtype>CIVFEMALE</Pedtype>\n      <MovementClipSet>move_f@sexy@a</MovementClipSet>\n      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\n      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\n      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\n      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\n      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\n      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_F_GENERIC</DefaultGestureClipSet>\n      <FacialClipsetGroupName>facial_clipset_group_gen_female</FacialClipsetGroupName>\n      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_F_LO</DefaultVisemeClipSet>\n      <PoseMatcherName>Male</PoseMatcherName>\n      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\n      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\n      <CreatureMetadataName>ambientPed_upperWrinkles</CreatureMetadataName>\n      <DecisionMakerName>DEFAULT</DecisionMakerName>\n      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\n      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\n      <PedCapsuleName>STANDARD_FEMALE</PedCapsuleName>\n      <RelationshipGroup>CIVFEMALE</RelationshipGroup>\n      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\n      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\n      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\n      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\n      <Personality>Streamed_Female</Personality>\n      <CombatInfo>DEFAULT</CombatInfo>\n      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\n      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\n      <AbilityType>SAT_NONE</AbilityType>\n      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\n      <SuperlodType>SLOD_HUMAN</SuperlodType>\n      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\n      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\n      <IsStreamedGfx value=\"false\" />\n    </Item>\n  </InitDatas>\n  <multiTxdRelationships />\n</CPedModelInfo__InitDataList>".indexOf("</Item>") + 7));
            parse(path2);
        }
        String str7 = "ns_ped_" + ((String) treeSet.first());
        String str8 = "dlc_" + str7;
        String str9 = str7 + "_AUTOGEN";
        String str10 = str8 + ":/common/data/peds.meta";
        String str11 = str8 + ":/%PLATFORM%/models/cdimages/peds.rpf";
        N n = new N("");
        Iterator it3 = treeSet.iterator();
        while (it3.hasNext()) {
            String str12 = (String) it3.next();
            String[] strArr = EXT;
            int length = strArr.length;
            Iterator it4 = it3;
            int i2 = 0;
            while (i2 < length) {
                int i3 = length;
                String str13 = strArr[i2];
                n.add(new N(str12 + str13, map.get(str12 + str13), true));
                i2++;
                length = i3;
                strArr = strArr;
                treeSet = treeSet;
                str4 = str4;
            }
            it3 = it4;
        }
        TreeSet treeSet3 = treeSet;
        String str14 = str4;
        Path resolve = path.resolve("peds.rpf");
        write(resolve, n);
        String str15 = "<?xml version=\"1.0\" encoding=\"UTF-8\"?><CDataFileMgr__ContentsOfDataFileXml><disabledFiles/><includedXmlFiles/><includedDataFiles/><dataFiles>" + item(str10, "PED_METADATA_FILE", false) + item(str11, "RPF_FILE", true) + "</dataFiles><contentChangeSets><Item><changeSetName>" + str9 + "</changeSetName><filesToDisable/><filesToEnable><Item>" + str10 + "</Item><Item>" + str11 + "</Item></filesToEnable><txdToLoad/><txdToUnload/><residentResources/><unregisterResources/></Item></contentChangeSets><patchFiles/></CDataFileMgr__ContentsOfDataFileXml>";
        N n2 = new N("");
        n2.add(new N("android")).add(new N("models")).add(new N("cdimages")).add(new N("peds.rpf", resolve, false));
        n2.add(new N("common")).add(new N("data")).add(new N(str14, path2, false));
        n2.add(new N("content.xml", textFile(path, "content.xml", str15), false));
        n2.add(new N("setup2.xml", textFile(path, "setup2.xml", "<?xml version=\"1.0\" encoding=\"UTF-8\"?><SSetupData><deviceName>" + str8 + "</deviceName><datFile>content.xml</datFile><timeStamp>19/6/2016 09:55:00</timeStamp><nameHash>" + str7 + "</nameHash><contentChangeSetGroups><Item><NameHash>GROUP_STARTUP</NameHash><ContentChangeSets><Item>" + str9 + "</Item></ContentChangeSets></Item></contentChangeSetGroups><type>EXTRACONTENT_COMPAT_PACK</type><order value=\"9\"/></SSetupData>"), false));
        Path resolve2 = path.resolve("dlc.rpf");
        write(resolve2, n2);
        textFile(path, "spawn-names.txt", String.join(", ", treeSet3));
        return resolve2;
    }

    static class N {
        List<N> children;
        Path file;
        int gfx;
        int index;
        String name;
        int off;
        boolean res;
        long sector;
        long size;
        int sys;

        N(String str) {
            this.children = new ArrayList();
            this.name = str;
        }

        N(String str, Path path, boolean z) {
            this(str);
            this.file = path;
            this.res = z;
        }

        N add(N n) {
            this.children.add(n);
            return n;
        }
    }

    static String item(String str, String str2, boolean z) {
        return "<Item><filename>" + str + "</filename><fileType>" + str2 + "</fileType><overlay value=\"false\"/><disabled value=\"true\"/><persistent value=\"" + z + "\"/></Item>";
    }

    static long ceil(long j) {
        return (j + 511) / 512;
    }

    static long u32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static void le(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        for (int i2 = 0; i2 < i; i2++) {
            randomAccessFile.write(((int) (j >>> (i2 * 8))) & 255);
        }
    }

    static void write(Path path, N n) throws IOException {
        ArrayList arrayList = new ArrayList();
        arrayList.add(n);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        for (int i = 0; i < arrayList.size(); i++) {
            N n2 = (N) arrayList.get(i);
            n2.off = byteArrayOutputStream.size();
            byteArrayOutputStream.write(n2.name.getBytes(StandardCharsets.UTF_8));
            byteArrayOutputStream.write(0);
            if (n2.file == null) {
                n2.children.sort(Comparator.comparing(new Function() { // from class: com.thegwchr.fuzzy.NSAutoPed$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        String str;
                        str = ((NSAutoPed.N) obj).name;
                        return str;
                    }
                }));
                n2.index = arrayList.size();
                arrayList.addAll(n2.children);
            } else {
                n2.size = Files.size(n2.file);
                if (n2.size <= 0 || n2.size > LIMIT) {
                    throw new IOException("Invalid size: " + n2.name);
                }
                if (n2.res) {
                    byte[] bArr = new byte[16];
                    DataInputStream dataInputStream = new DataInputStream(Files.newInputStream(n2.file, new OpenOption[0]));
                    try {
                        dataInputStream.readFully(bArr);
                        dataInputStream.close();
                        if (u32(bArr, 0) != 927159122 || n2.size < 17) {
                            throw new IOException("Not RSC7: " + n2.name);
                        }
                        n2.sys = (int) u32(bArr, 8);
                        n2.gfx = (int) u32(bArr, 12);
                    } finally {
                    }
                } else {
                    continue;
                }
            }
        }
        if (byteArrayOutputStream.size() > 65520) {
            throw new IOException("RPF names too large");
        }
        while (byteArrayOutputStream.size() % 16 != 0) {
            byteArrayOutputStream.write(0);
        }
        long ceil = ceil((arrayList.size() * 16) + 16 + byteArrayOutputStream.size());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            N n3 = (N) it.next();
            if (n3.file != null) {
                n3.sector = ceil;
                ceil += ceil(n3.size);
                if (ceil >= 8388607) {
                    throw new IOException("RPF too large");
                }
            }
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(path.toFile(), "rw");
        try {
            randomAccessFile.setLength(0L);
            le(randomAccessFile, 1380992567L, 4);
            le(randomAccessFile, arrayList.size(), 4);
            le(randomAccessFile, byteArrayOutputStream.size(), 4);
            le(randomAccessFile, 1313165391L, 4);
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                N n4 = (N) it2.next();
                if (n4.file == null) {
                    le(randomAccessFile, n4.off, 4);
                    le(randomAccessFile, 2147483392L, 4);
                    le(randomAccessFile, n4.index, 4);
                    le(randomAccessFile, n4.children.size(), 4);
                } else {
                    le(randomAccessFile, n4.off, 2);
                    le(randomAccessFile, n4.res ? Math.min(n4.size, 16777215L) : 0L, 3);
                    le(randomAccessFile, n4.sector | (n4.res ? 8388608 : 0), 3);
                    le(randomAccessFile, n4.res ? n4.sys : n4.size, 4);
                    le(randomAccessFile, n4.res ? n4.gfx : 0L, 4);
                }
            }
            randomAccessFile.write(byteArrayOutputStream.toByteArray());
            byte[] bArr2 = new byte[Archive.FORMAT_CPIO];
            Iterator it3 = arrayList.iterator();
            while (it3.hasNext()) {
                N n5 = (N) it3.next();
                if (n5.file != null) {
                    randomAccessFile.seek(n5.sector * 512);
                    InputStream newInputStream = Files.newInputStream(n5.file, new OpenOption[0]);
                    try {
                        if (n5.res && n5.size >= 16777215) {
                            byte[] bArr3 = new byte[16];
                            new DataInputStream(newInputStream).readFully(bArr3);
                            bArr3[7] = (byte) n5.size;
                            bArr3[14] = (byte) (n5.size >>> 8);
                            bArr3[5] = (byte) (n5.size >>> 16);
                            bArr3[2] = (byte) (n5.size >>> 24);
                            randomAccessFile.write(bArr3);
                        }
                        while (true) {
                            int read = newInputStream.read(bArr2);
                            if (read == -1) {
                                break;
                            } else {
                                randomAccessFile.write(bArr2, 0, read);
                            }
                        }
                        if (newInputStream != null) {
                            newInputStream.close();
                        }
                    } finally {
                    }
                }
            }
            randomAccessFile.setLength(ceil * 512);
            randomAccessFile.close();
        } finally {
        }
    }

    public static String describe(String str, Path path) {
        try {
            Path resolve = path.resolve("spawn-names.txt");
            if (Files.isRegularFile(resolve, new LinkOption[0])) {
                return str + " | Spawn: " + text(resolve) + " (test in game)";
            }
        } catch (IOException e) {
        }
        return str;
    }

    public static void main(String[] strArr) throws Exception {
        Path path = Paths.get(strArr[1], new String[0]);
        Files.createDirectories(path, new FileAttribute[0]);
        InputStream newInputStream = Files.newInputStream(Paths.get(strArr[0], new String[0]), new OpenOption[0]);
        try {
            System.out.println(convert(NSImportR3.check(newInputStream, 4), path));
            if (newInputStream != null) {
                newInputStream.close();
            }
        } catch (Throwable th) {
            if (newInputStream != null) {
                try {
                    newInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }
}
