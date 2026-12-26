package com.thegwchr.fuzzy;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* loaded from: classes6.dex */
public final class NSDlcStore {
    private static final long LIMIT = 2097152;
    private final Path file;
    private final Path game;
    private boolean loaded;
    private byte[] original;
    private final byte[] stock;
    private final Path user;
    private static final String PACK_NAME = "[^/\\\\\\s<>&\\\"'\\p{Cntrl}]+";
    private static final Pattern VALID_NAME = Pattern.compile(PACK_NAME);
    private static final Pattern PACK = Pattern.compile("(?i)^dlcpacks:/([^/\\\\\\s<>&\\\"'\\p{Cntrl}]+)/$");
    private final LinkedHashMap<String, String> installed = new LinkedHashMap<>();
    private final LinkedHashMap<String, String> choices = new LinkedHashMap<>();
    private final Set<String> protectedPaths = new HashSet();
    private final Set<String> protectedNames = new HashSet();
    private final LinkedHashSet<String> enabled = new LinkedHashSet<>();

    public Set nsAppliedKeys() {
        HashSet hashSet = new HashSet();
        try {
            byte[] bArr = this.original;
            if (bArr == null) {
                bArr = this.stock;
            }
            Iterator<String> it = parse(bArr).iterator();
            while (it.hasNext()) {
                Matcher matcher = PACK.matcher(it.next());
                if (matcher.matches()) {
                    hashSet.add(key(matcher.group(1)));
                }
            }
        } catch (Exception e) {
        }
        return hashSet;
    }

    public long nsDate(String str) {
        try {
            String str2 = this.installed.get(str);
            if (str2 == null) {
                return 0L;
            }
            Path resolve = this.game.resolve("mods/update/android/dlcpacks").resolve(str2);
            return Math.max(resolve.toFile().lastModified(), resolve.resolve("dlc.rpf").toFile().lastModified());
        } catch (Exception e) {
            return 0L;
        }
    }

    public long nsSize(String str) {
        try {
            String str2 = this.installed.get(str);
            if (str2 == null) {
                return -1L;
            }
            Path resolve = this.game.resolve("mods/update/android/dlcpacks").resolve(str2).resolve("dlc.rpf");
            if (Files.isRegularFile(resolve, LinkOption.NOFOLLOW_LINKS)) {
                return Files.size(resolve);
            }
            return -1L;
        } catch (Exception e) {
            return -1L;
        }
    }

    public NSDlcStore(Path path, Path path2, byte[] bArr) throws Exception {
        this.game = path;
        this.user = path2;
        this.file = path2.resolve("ns_dlclist.xml");
        this.stock = (byte[]) bArr.clone();
        for (String str : parse(bArr)) {
            this.protectedPaths.add(key(str));
            String replace = str.replace('\\', '/');
            int length = replace.length() - 1;
            if (length >= 0 && replace.charAt(length) == '/') {
                replace = replace.substring(0, length);
            }
            this.protectedNames.add(key(replace.substring(replace.lastIndexOf(47) + 1)));
        }
        if (this.protectedPaths.isEmpty()) {
            throw new IOException("Stock DLC list is empty");
        }
    }

    private static String key(String str) {
        return str.toLowerCase(Locale.ROOT);
    }

    private static byte[] read(Path path) throws IOException {
        if (Files.size(path) > LIMIT) {
            throw new IOException("DLC XML too large");
        }
        byte[] readAllBytes = Files.readAllBytes(path);
        if (readAllBytes.length <= LIMIT) {
            return readAllBytes;
        }
        throw new IOException("DLC XML too large");
    }

    private static List<String> parse(byte[] bArr) throws Exception {
        if (bArr.length > LIMIT) {
            throw new IOException("DLC XML too large");
        }
        DocumentBuilderFactory newInstance = DocumentBuilderFactory.newInstance();
        String str = new String(bArr, StandardCharsets.UTF_8);
        if (str.indexOf(0) >= 0 || str.toUpperCase(Locale.ROOT).contains("<!DOCTYPE") || str.toUpperCase(Locale.ROOT).contains("<!ENTITY")) {
            throw new IOException("Unsupported XML declaration");
        }
        String[] strArr = {"http://apache.org/xml/features/disallow-doctype-decl", "http://xml.org/sax/features/external-general-entities", "http://xml.org/sax/features/external-parameter-entities"};
        for (int i = 0; i < 3; i++) {
            String str2 = strArr[i];
            try {
                newInstance.setFeature(str2, str2.endsWith("disallow-doctype-decl"));
            } catch (ParserConfigurationException e) {
            }
        }
        newInstance.setExpandEntityReferences(false);
        DocumentBuilder newDocumentBuilder = newInstance.newDocumentBuilder();
        newDocumentBuilder.setEntityResolver(new NSDlcStore$$ExternalSyntheticLambda1());
        Element documentElement = newDocumentBuilder.parse(new ByteArrayInputStream(bArr)).getDocumentElement();
        if (!documentElement.getTagName().equalsIgnoreCase("SMandatoryPacksData")) {
            throw new IOException("Invalid DLC root");
        }
        Element element = null;
        for (Node firstChild = documentElement.getFirstChild(); firstChild != null; firstChild = firstChild.getNextSibling()) {
            if (firstChild instanceof Element) {
                if (element != null || !firstChild.getNodeName().equalsIgnoreCase("Paths")) {
                    throw new IOException("Unsupported DLC format");
                }
                element = (Element) firstChild;
            }
        }
        if (element == null) {
            throw new IOException("Missing Paths");
        }
        ArrayList arrayList = new ArrayList();
        for (Node firstChild2 = element.getFirstChild(); firstChild2 != null; firstChild2 = firstChild2.getNextSibling()) {
            if (firstChild2 instanceof Element) {
                if (!firstChild2.getNodeName().equalsIgnoreCase("Item")) {
                    throw new IOException("Unsupported DLC entry");
                }
                String trim = firstChild2.getTextContent().trim();
                if (trim.isEmpty()) {
                    throw new IOException("Empty DLC entry");
                }
                arrayList.add(trim);
            }
        }
        return arrayList;
    }

    static /* synthetic */ InputSource lambda$parse$0(String str, String str2) throws SAXException, IOException {
        throw new SAXException("External entity rejected");
    }

    public synchronized void scan() throws Exception {
        Path resolve = this.game.resolve("mods/update/android/dlcpacks");
        if (!Files.isDirectory(resolve, new LinkOption[0]) || !Files.isReadable(resolve)) {
            throw new IOException("Cannot read DLC folder: " + resolve);
        }
        byte[] read = Files.exists(this.file, new LinkOption[0]) ? read(this.file) : null;
        List<String> parse = parse(read == null ? this.stock : read);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        DirectoryStream<Path> newDirectoryStream = Files.newDirectoryStream(resolve);
        try {
            for (Path path : newDirectoryStream) {
                String obj = path.getFileName().toString();
                String key = key(obj);
                if (!obj.equals(".") && !obj.equals("..") && VALID_NAME.matcher(obj).matches() && !this.protectedNames.contains(key) && Files.isDirectory(path, LinkOption.NOFOLLOW_LINKS) && Files.isRegularFile(path.resolve("dlc.rpf"), LinkOption.NOFOLLOW_LINKS)) {
                    linkedHashMap.put(key, obj);
                }
            }
            if (newDirectoryStream != null) {
                newDirectoryStream.close();
            }
            ArrayList arrayList = new ArrayList(linkedHashMap.keySet());
            Collections.sort(arrayList);
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                linkedHashMap2.put(str, (String) linkedHashMap.get(str));
            }
            Iterator<String> it2 = parse.iterator();
            while (it2.hasNext()) {
                Matcher matcher = PACK.matcher(it2.next());
                if (matcher.matches() && !this.protectedNames.contains(key(matcher.group(1)))) {
                    String key2 = key(matcher.group(1));
                    linkedHashMap2.putIfAbsent(key2, matcher.group(1));
                    linkedHashSet.add(key2);
                }
            }
            if (!this.loaded) {
                this.enabled.clear();
                this.enabled.addAll(linkedHashSet);
                this.original = read;
            } else if (!Arrays.equals(this.original, read)) {
                throw new IOException("DLC list changed; close and reopen Mod Manager");
            }
            this.installed.clear();
            Iterator it3 = arrayList.iterator();
            while (it3.hasNext()) {
                String str2 = (String) it3.next();
                this.installed.put(str2, (String) linkedHashMap.get(str2));
            }
            this.choices.clear();
            this.choices.putAll(linkedHashMap2);
            this.enabled.retainAll(this.choices.keySet());
            this.loaded = true;
        } finally {
        }
    }

    public synchronized Set<String> protectedNames() {
        return new HashSet(this.protectedNames);
    }

    public synchronized Map<String, String> choices() {
        return new LinkedHashMap(this.choices);
    }

    public synchronized boolean isEnabled(String str) {
        return this.enabled.contains(str);
    }

    public synchronized boolean isInstalled(String str) {
        return this.installed.containsKey(str);
    }

    public synchronized void setEnabled(String str, boolean z) {
        if (!this.choices.containsKey(str)) {
            throw new IllegalArgumentException("Unknown DLC");
        }
        if (z) {
            if (!this.installed.containsKey(str) && !this.enabled.contains(str)) {
                throw new IllegalArgumentException("DLC file missing");
            }
            this.enabled.add(str);
        } else {
            this.enabled.remove(str);
        }
    }

    public synchronized void delete(String str) throws Exception {
        if (!this.choices.containsKey(str) || this.protectedNames.contains(str)) {
            throw new IOException("Protected or unknown DLC");
        }
        String str2 = this.installed.get(str);
        LinkedHashSet linkedHashSet = new LinkedHashSet(this.enabled);
        this.enabled.clear();
        byte[] bArr = this.original;
        if (bArr == null) {
            bArr = this.stock;
        }
        Iterator<String> it = parse(bArr).iterator();
        while (it.hasNext()) {
            Matcher matcher = PACK.matcher(it.next());
            if (matcher.matches() && !this.protectedNames.contains(key(matcher.group(1))) && !str.equals(key(matcher.group(1)))) {
                this.enabled.add(key(matcher.group(1)));
            }
        }
        try {
            apply();
            this.enabled.clear();
            this.enabled.addAll(linkedHashSet);
            this.enabled.remove(str);
            if (str2 != null) {
                Path resolve = this.game.resolve("mods/update/android/dlcpacks").resolve(str2);
                if (Files.isSymbolicLink(resolve)) {
                    throw new IOException("Invalid DLC folder");
                }
                Stream<Path> walk = Files.walk(resolve, new FileVisitOption[0]);
                try {
                    Stream<Path> sorted = walk.sorted(Comparator.reverseOrder());
                    Objects.requireNonNull(sorted);
                    Iterator it2 = new NSDlcStore$$ExternalSyntheticLambda0(sorted).iterator();
                    while (it2.hasNext()) {
                        Files.deleteIfExists((Path) it2.next());
                    }
                    if (walk != null) {
                        walk.close();
                    }
                } finally {
                }
            }
            scan();
        } catch (Throwable th) {
            this.enabled.clear();
            this.enabled.addAll(linkedHashSet);
            throw th;
        }
    }

    public synchronized void registerAll() {
        this.enabled.addAll(this.installed.keySet());
    }

    public synchronized void disableAll() {
        this.enabled.clear();
    }

    private static String esc(String str) {
        return str.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
    }

    public synchronized void apply() throws Exception {
        Path path;
        if (!this.loaded) {
            throw new IOException("Scan first");
        }
        Path path2 = null;
        byte[] read = Files.exists(this.file, new LinkOption[0]) ? read(this.file) : null;
        if (!Arrays.equals(read, this.original)) {
            throw new IOException("DLC list changed; reopen Mod Manager");
        }
        List<String> parse = parse(read == null ? this.stock : read);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (String str : parse) {
            Matcher matcher = PACK.matcher(str);
            if (matcher.matches() && !this.protectedNames.contains(key(matcher.group(1))) && !this.protectedPaths.contains(key(str))) {
                if (this.enabled.contains(key(matcher.group(1)))) {
                    linkedHashMap.putIfAbsent(key(str), str);
                }
            } else {
                linkedHashMap.putIfAbsent(key(str), str);
            }
        }
        for (String str2 : parse(this.stock)) {
            linkedHashMap.putIfAbsent(key(str2), str2);
        }
        Iterator<String> it = this.enabled.iterator();
        while (it.hasNext()) {
            String str3 = this.choices.get(it.next());
            if (str3 != null) {
                String str4 = "dlcpacks:/" + str3 + "/";
                linkedHashMap.putIfAbsent(key(str4), str4);
            }
        }
        StringBuilder sb = new StringBuilder("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<SMandatoryPacksData>\n  <Paths>\n");
        Iterator it2 = linkedHashMap.values().iterator();
        while (it2.hasNext()) {
            sb.append("    <Item>").append(esc((String) it2.next())).append("</Item>\n");
        }
        sb.append("  </Paths>\n</SMandatoryPacksData>\n");
        byte[] bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
        if (new ArrayList(linkedHashMap.values()).equals(parse(this.stock))) {
            bytes = (byte[]) this.stock.clone();
        }
        parse(bytes);
        Files.createDirectories(this.user, new FileAttribute[0]);
        Path createTempFile = Files.createTempFile(this.user, ".ns-dlc-", ".tmp", new FileAttribute[0]);
        try {
            Files.write(createTempFile, bytes, new OpenOption[0]);
            if (read == null) {
                path = null;
            } else {
                path = Files.createTempFile(this.user, ".ns-dlc-backup-", ".tmp", new FileAttribute[0]);
                try {
                    Files.write(path, read, new OpenOption[0]);
                    Files.move(path, this.user.resolve("ns_dlclist.xml.bak"), StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
                } catch (Throwable th) {
                    th = th;
                    path2 = path;
                    Files.deleteIfExists(createTempFile);
                    if (path2 != null) {
                        Files.deleteIfExists(path2);
                    }
                    throw th;
                }
            }
            if (!Arrays.equals(read, Files.exists(this.file, new LinkOption[0]) ? read(this.file) : null)) {
                throw new IOException("DLC list changed while applying");
            }
            Path path3 = this.file;
            Files.move(createTempFile, path3, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
            NSFileAccess.path(path3);
            this.original = bytes;
            Path resolve = this.user.resolve(".ns_sandbox_dlc_initialized");
            if (!Files.exists(resolve, new LinkOption[0])) {
                Files.createFile(resolve, new FileAttribute[0]);
            }
            Files.deleteIfExists(createTempFile);
            if (path != null) {
                Files.deleteIfExists(path);
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
