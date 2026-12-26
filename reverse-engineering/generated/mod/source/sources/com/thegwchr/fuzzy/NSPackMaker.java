package com.thegwchr.fuzzy;

import com.thegwchr.fuzzy.NSPackMaker;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import me.zhanghai.android.libarchive.Archive;
import org.w3c.dom.NodeList;

/* loaded from: classes8.dex */
public final class NSPackMaker {
    static final long LIMIT = 2147483648L;
    public static volatile int category = 0;
    static final Map<String, String> VEH = new LinkedHashMap();

    static List<String> models(Path path, String str) throws Exception {
        NodeList elementsByTagName = NSXmlCompat.parse(path).getElementsByTagName(str);
        TreeSet treeSet = new TreeSet();
        for (int i = 0; i < elementsByTagName.getLength(); i++) {
            String lowerCase = elementsByTagName.item(i).getTextContent().trim().toLowerCase(Locale.ROOT);
            if (!lowerCase.matches("[a-z0-9_]+")) {
                throw new IOException("Invalid model name in metadata");
            }
            treeSet.add(lowerCase);
        }
        if (treeSet.isEmpty()) {
            throw new IOException("Metadata contains no model names");
        }
        return new ArrayList(treeSet);
    }

    static {
        VEH.put("vehicles.meta", "VEHICLE_METADATA_FILE");
        VEH.put("handling.meta", "HANDLING_FILE");
        VEH.put("carcols.meta", "CARCOLS_FILE");
        VEH.put("carvariations.meta", "VEHICLE_VARIATION_FILE");
        VEH.put("vehiclelayouts.meta", "VEHICLE_LAYOUTS_FILE");
    }

    static class N {
        List<N> children = new ArrayList();
        Path file;
        int gfx;
        int index;
        String name;
        int nameOffset;
        boolean resource;
        long sector;
        long size;
        int sys;

        N(String str, Path path, boolean z) {
            this.name = str;
            this.file = path;
            this.resource = z;
        }

        N add(N n) {
            this.children.add(n);
            return n;
        }
    }

    static N bin(String str, Path path) {
        return new N(str, path, false);
    }

    static N dir(String str) {
        return new N(str, null, false);
    }

    static N res(String str, Path path) {
        return new N(str, path, true);
    }

    static void le(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        for (int i2 = 0; i2 < i; i2++) {
            randomAccessFile.write(((int) (j >>> (i2 * 8))) & 255);
        }
    }

    static long get(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static long ceil(long j) {
        return (j + 511) / 512;
    }

    static void checkResource(N n) throws IOException {
        byte[] bArr = new byte[16];
        DataInputStream dataInputStream = new DataInputStream(Files.newInputStream(n.file, new OpenOption[0]));
        try {
            dataInputStream.readFully(bArr);
            dataInputStream.close();
            boolean z = get(bArr, 0) == 927159122;
            byte b = bArr[7];
            byte b2 = bArr[14];
            byte b3 = bArr[5];
            byte b4 = bArr[2];
            if (!z) {
                throw new IOException("Unsupported resource format: " + n.name + " (RSC7 required)");
            }
            n.sys = (int) get(bArr, 8);
            n.gfx = (int) get(bArr, 12);
            if (n.size < 17) {
                throw new IOException("Empty resource: " + n.name);
            }
        } catch (Throwable th) {
            try {
                dataInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static void writeRpf(Path path, N n) throws IOException {
        char c;
        char c2;
        ArrayList arrayList = new ArrayList();
        arrayList.add(n);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        for (int i = 0; i < arrayList.size(); i++) {
            N n2 = (N) arrayList.get(i);
            n2.nameOffset = byteArrayOutputStream.size();
            byteArrayOutputStream.write(n2.name.getBytes(StandardCharsets.UTF_8));
            byteArrayOutputStream.write(0);
            if (n2.file == null) {
                n2.children.sort(Comparator.comparing(new Function() { // from class: com.thegwchr.fuzzy.NSPackMaker$$ExternalSyntheticLambda0
                    @Override // java.util.function.Function
                    public final Object apply(Object obj) {
                        String str;
                        str = ((NSPackMaker.N) obj).name;
                        return str;
                    }
                }));
                n2.index = arrayList.size();
                arrayList.addAll(n2.children);
            } else {
                n2.size = Files.size(n2.file);
                if (n2.size <= 0 || n2.size > LIMIT) {
                    throw new IOException("Invalid file size: " + n2.name);
                }
                if (n2.resource) {
                    checkResource(n2);
                }
            }
        }
        if (byteArrayOutputStream.size() > 65535) {
            throw new IOException("Too many filenames");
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
            while (true) {
                c = 2;
                if (!it2.hasNext()) {
                    break;
                }
                N n4 = (N) it2.next();
                if (n4.file == null) {
                    le(randomAccessFile, n4.nameOffset, 4);
                    le(randomAccessFile, 2147483392L, 4);
                    le(randomAccessFile, n4.index, 4);
                    le(randomAccessFile, n4.children.size(), 4);
                } else {
                    le(randomAccessFile, n4.nameOffset, 2);
                    le(randomAccessFile, n4.resource ? Math.min(n4.size, 16777215L) : 0L, 3);
                    le(randomAccessFile, n4.sector | (n4.resource ? 8388608 : 0), 3);
                    le(randomAccessFile, n4.resource ? n4.sys : n4.size, 4);
                    le(randomAccessFile, n4.resource ? n4.gfx : 0L, 4);
                }
            }
            randomAccessFile.write(byteArrayOutputStream.toByteArray());
            byte[] bArr = new byte[Archive.FORMAT_CPIO];
            Iterator it3 = arrayList.iterator();
            while (it3.hasNext()) {
                N n5 = (N) it3.next();
                if (n5.file != null) {
                    randomAccessFile.seek(n5.sector * 512);
                    InputStream newInputStream = Files.newInputStream(n5.file, new OpenOption[0]);
                    try {
                        if (!n5.resource || n5.size < 16777215) {
                            c2 = 2;
                        } else {
                            byte[] bArr2 = new byte[16];
                            new DataInputStream(newInputStream).readFully(bArr2);
                            bArr2[7] = (byte) n5.size;
                            bArr2[14] = (byte) (n5.size >>> 8);
                            bArr2[5] = (byte) (n5.size >>> 16);
                            c2 = 2;
                            bArr2[2] = (byte) (n5.size >>> 24);
                            randomAccessFile.write(bArr2);
                        }
                        while (true) {
                            int read = newInputStream.read(bArr);
                            if (read == -1) {
                                break;
                            } else {
                                randomAccessFile.write(bArr, 0, read);
                            }
                        }
                        if (newInputStream != null) {
                            newInputStream.close();
                        }
                    } finally {
                    }
                } else {
                    c2 = c;
                }
                c = c2;
            }
            randomAccessFile.setLength(ceil * 512);
            randomAccessFile.close();
        } finally {
        }
    }

    static Path text(Path path, String str, String str2) throws IOException {
        Path resolve = path.resolve(str);
        Files.write(resolve, str2.getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
        return resolve;
    }

    /* JADX WARN: Code restructure failed: missing block: B:43:0x00e6, code lost:
    
        throw new java.io.IOException("Conversion exceeds 2 GiB");
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x0116, code lost:
    
        throw new java.io.IOException("Duplicate or invalid filename: " + r1);
     */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0091  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0094 A[Catch: all -> 0x0447, TryCatch #1 {all -> 0x0447, blocks: (B:6:0x0018, B:7:0x001c, B:10:0x002e, B:15:0x0035, B:18:0x0059, B:20:0x005f, B:22:0x0065, B:28:0x0094, B:30:0x009c, B:32:0x00a4, B:34:0x00aa, B:47:0x00e9, B:48:0x00ec, B:61:0x00fd, B:60:0x00fa, B:64:0x00fe, B:65:0x0116, B:69:0x0070, B:71:0x0076, B:73:0x007c, B:75:0x0082, B:77:0x0088, B:80:0x0117, B:36:0x00c8, B:38:0x00cf, B:40:0x00da, B:42:0x00df, B:43:0x00e6, B:54:0x00f4), top: B:5:0x0018, inners: #0, #2 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static Path convert(InputStream inputStream, Path path, int i) throws Exception {
        boolean z;
        boolean z2 = i == 1;
        TreeMap treeMap = new TreeMap();
        NSNestedZip nSNestedZip = new NSNestedZip(inputStream);
        try {
            byte[] bArr = new byte[Archive.FORMAT_CPIO];
            long j = 0;
            loop0: while (true) {
                ZipEntry nextEntry = nSNestedZip.getNextEntry();
                if (nextEntry == null) {
                    nSNestedZip.close();
                    NSImportR3.metadata(treeMap, path, category);
                    String str = z2 ? "vehicles.meta" : "peds.meta";
                    if (!treeMap.containsKey(str)) {
                        throw new IOException("ZIP must include " + str + " and all model files; individual assets cannot form a ready DLC.");
                    }
                    List<String> models = models((Path) treeMap.get(str), z2 ? "modelName" : "Name");
                    for (String str2 : models) {
                        for (String str3 : z2 ? new String[]{".yft", ".ytd"} : new String[]{".ydd", ".yft", ".ymt", ".ytd"}) {
                            if (!treeMap.containsKey(str2 + str3)) {
                                throw new IOException("Missing model resource: " + str2 + str3);
                            }
                        }
                    }
                    String str4 = "ns_" + (z2 ? "veh_" : "ped_") + models.get(0);
                    if (str4.length() <= 62) {
                        String str5 = "dlc_" + str4;
                        String str6 = str4 + "_AUTOGEN";
                        N dir = dir("");
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        for (Map.Entry entry : treeMap.entrySet()) {
                            if (((String) entry.getKey()).endsWith(".meta")) {
                                linkedHashMap.put((String) entry.getKey(), z2 ? VEH.get(entry.getKey()) : "PED_METADATA_FILE");
                            } else {
                                dir.add(res((String) entry.getKey(), (Path) entry.getValue()));
                            }
                        }
                        String str7 = z2 ? "vehicles.rpf" : "peds.rpf";
                        Path resolve = path.resolve(str7);
                        writeRpf(resolve, dir);
                        String str8 = str5 + ":/";
                        String str9 = str8 + "%PLATFORM%/models/cdimages/" + str7;
                        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                        for (Map.Entry entry2 : linkedHashMap.entrySet()) {
                            linkedHashMap2.put(str8 + "common/data/" + ((String) entry2.getKey()), (String) entry2.getValue());
                            str8 = str8;
                        }
                        linkedHashMap2.put(str9, "RPF_FILE");
                        StringBuilder sb = new StringBuilder("<?xml version=\"1.0\" encoding=\"UTF-8\"?><CDataFileMgr__ContentsOfDataFileXml><disabledFiles/><includedXmlFiles/><includedDataFiles/><dataFiles>");
                        for (Iterator it = linkedHashMap2.entrySet().iterator(); it.hasNext(); it = it) {
                            Map.Entry entry3 = (Map.Entry) it.next();
                            sb.append("<Item><filename>").append((String) entry3.getKey()).append("</filename><fileType>").append((String) entry3.getValue()).append("</fileType><overlay value=\"false\"/><disabled value=\"true\"/><persistent value=\"").append(((String) entry3.getValue()).equals("RPF_FILE")).append("\"/></Item>");
                        }
                        sb.append("</dataFiles><contentChangeSets><Item><changeSetName>").append(str6).append("</changeSetName><filesToDisable/><filesToEnable>");
                        Iterator it2 = linkedHashMap2.keySet().iterator();
                        while (it2.hasNext()) {
                            sb.append("<Item>").append((String) it2.next()).append("</Item>");
                        }
                        sb.append("</filesToEnable><txdToLoad/><txdToUnload/><residentResources/><unregisterResources/></Item></contentChangeSets><patchFiles/></CDataFileMgr__ContentsOfDataFileXml>");
                        String str10 = "<?xml version=\"1.0\" encoding=\"UTF-8\"?><SSetupData><deviceName>" + str5 + "</deviceName><datFile>content.xml</datFile><timeStamp>19/6/2016 09:55:00</timeStamp><nameHash>" + str4 + "</nameHash><contentChangeSetGroups><Item><NameHash>GROUP_STARTUP</NameHash><ContentChangeSets><Item>" + str6 + "</Item></ContentChangeSets></Item></contentChangeSetGroups><type>EXTRACONTENT_COMPAT_PACK</type><order value=\"9\"/></SSetupData>";
                        N dir2 = dir("");
                        dir2.add(dir("android")).add(dir("models")).add(dir("cdimages")).add(bin(str7, resolve));
                        N add = dir2.add(dir("common")).add(dir("data"));
                        for (String str11 : linkedHashMap.keySet()) {
                            add.add(bin(str11, (Path) treeMap.get(str11)));
                        }
                        dir2.add(bin("content.xml", text(path, "content.xml", sb.toString())));
                        dir2.add(bin("setup2.xml", text(path, "setup2.xml", str10)));
                        Path resolve2 = path.resolve("dlc.rpf");
                        writeRpf(resolve2, dir2);
                        return resolve2;
                    }
                    throw new IOException("Model name too long");
                }
                if (!nextEntry.isDirectory()) {
                    String replace = nextEntry.getName().replace('\\', '/');
                    String lowerCase = replace.substring(replace.lastIndexOf(47) + 1).toLowerCase(Locale.ROOT);
                    if (lowerCase.equals("dlc.rpf")) {
                        throw new IOException("This is a ready DLC. Select DLC PACK / AUTO.");
                    }
                    if (!z2 ? !(lowerCase.endsWith(".ydd") || lowerCase.endsWith(".ymt") || lowerCase.endsWith(".ytd") || lowerCase.endsWith(".yft") || lowerCase.equals("peds.meta")) : !(lowerCase.endsWith(".yft") || lowerCase.endsWith(".ytd") || VEH.containsKey(lowerCase))) {
                        z = false;
                        if (!z) {
                            if (!lowerCase.matches("[a-z0-9_.+-]+") || lowerCase.startsWith(".") || treeMap.containsKey(lowerCase)) {
                                break;
                            }
                            Path resolve3 = path.resolve("in_" + lowerCase);
                            OutputStream newOutputStream = Files.newOutputStream(resolve3, new OpenOption[0]);
                            while (true) {
                                try {
                                    int read = nSNestedZip.read(bArr);
                                    if (read != -1) {
                                        j += read;
                                        if (j > LIMIT) {
                                            break loop0;
                                        }
                                        newOutputStream.write(bArr, 0, read);
                                    } else {
                                        if (newOutputStream != null) {
                                            newOutputStream.close();
                                        }
                                        treeMap.put(lowerCase, resolve3);
                                    }
                                } finally {
                                }
                            }
                        }
                    }
                    z = true;
                    if (!z) {
                    }
                }
            }
        } finally {
        }
    }

    public static String install(InputStream inputStream, Path path, int i, Set<String> set) throws Exception {
        Stream<Path> walk;
        int i2 = category;
        BufferedInputStream bufferedInputStream = new BufferedInputStream(NSImportR3.check(inputStream, i2));
        bufferedInputStream.mark(4);
        int read = bufferedInputStream.read();
        bufferedInputStream.reset();
        if (read == 55 || i2 == 0) {
            return NSZipImport.install(bufferedInputStream, path, i, set);
        }
        Files.createDirectories(path, new FileAttribute[0]);
        Path createTempDirectory = Files.createTempDirectory(path, ".ns-convert-", new FileAttribute[0]);
        try {
            InputStream newInputStream = Files.newInputStream(i2 == 4 ? NSAutoPed.convert(bufferedInputStream, createTempDirectory) : convert(bufferedInputStream, createTempDirectory, i2), new OpenOption[0]);
            try {
                String describe = NSAutoPed.describe(NSZipImport.install(newInputStream, path, i, set), createTempDirectory);
                if (newInputStream != null) {
                    newInputStream.close();
                }
                walk = Files.walk(createTempDirectory, new FileVisitOption[0]);
                try {
                    walk.sorted(Comparator.reverseOrder()).forEach(new Consumer() { // from class: com.thegwchr.fuzzy.NSPackMaker$$ExternalSyntheticLambda1
                        @Override // java.util.function.Consumer
                        public final void accept(Object obj) {
                            Files.deleteIfExists((Path) obj);
                        }
                    });
                    if (walk != null) {
                        walk.close();
                    }
                    return describe;
                } finally {
                }
            } finally {
            }
        } catch (Throwable th) {
            walk = Files.walk(createTempDirectory, new FileVisitOption[0]);
            try {
                walk.sorted(Comparator.reverseOrder()).forEach(new Consumer() { // from class: com.thegwchr.fuzzy.NSPackMaker$$ExternalSyntheticLambda1
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        Files.deleteIfExists((Path) obj);
                    }
                });
                if (walk != null) {
                    walk.close();
                }
                throw th;
            } finally {
            }
        }
    }
}
