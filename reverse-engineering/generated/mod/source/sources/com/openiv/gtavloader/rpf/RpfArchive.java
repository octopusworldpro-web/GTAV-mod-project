package com.openiv.gtavloader.rpf;

import com.openiv.gtavloader.L10n;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.zip.DataFormatException;
import java.util.zip.Deflater;
import java.util.zip.Inflater;
import me.zhanghai.android.libarchive.Archive;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes2.dex */
public class RpfArchive {
    public static final int DIR_MAGIC_OFFSET = 8388607;
    public static final int ENC_AES = 268435449;
    public static final int ENC_NG = 267386879;
    public static final int ENC_NONE = 0;
    public static final int ENC_OPEN = 1313165391;
    public static final int RPF7_MAGIC = 1380992567;
    public static final int RPF7_MAGIC_ALT = 927354962;
    private final List<RpfEntry> allEntries = new ArrayList();
    private File archiveFile;
    private int encryption;
    private int entryCount;
    private boolean isEncrypted;
    private int magic;
    private int namesLength;
    private RpfDirectory root;

    public File getFile() {
        return this.archiveFile;
    }

    public int getEntryCount() {
        return this.entryCount;
    }

    public int getNamesLength() {
        return this.namesLength;
    }

    public int getEncryption() {
        return this.encryption;
    }

    public boolean isEncrypted() {
        return this.isEncrypted;
    }

    public String getEncryptionName() {
        switch (this.encryption) {
            case 0:
                return L10n.tr("NONE (No encryption)", "NONE (Unencrypted)");
            case ENC_NG /* 267386879 */:
                return L10n.tr("NG (Rockstar Custom)", "NG (Rockstar Custom)");
            case ENC_AES /* 268435449 */:
                return L10n.tr("AES (Rockstar)", "AES (Rockstar)");
            case 1313165391:
                return L10n.tr("OPEN (OpenIV Mod)", "OPEN (OpenIV Mod)");
            default:
                return String.format(Locale.US, "0x%08X", Integer.valueOf(this.encryption));
        }
    }

    public RpfDirectory getRoot() {
        return this.root;
    }

    public List<RpfEntry> getAllEntries() {
        return this.allEntries;
    }

    /* JADX WARN: Removed duplicated region for block: B:25:0x0071 A[Catch: all -> 0x029f, TryCatch #1 {all -> 0x029f, blocks: (B:7:0x001e, B:9:0x0028, B:25:0x0071, B:27:0x008f, B:31:0x0097, B:33:0x009d, B:35:0x00a4, B:37:0x00a8, B:39:0x00ae, B:41:0x00c2, B:42:0x00e4, B:43:0x00f6, B:45:0x00fa, B:47:0x0139, B:49:0x0208, B:50:0x0154, B:53:0x0181, B:55:0x018d, B:57:0x0198, B:59:0x01a9, B:60:0x01d8, B:63:0x01df, B:64:0x0205, B:68:0x01f2, B:71:0x0202, B:75:0x020e, B:77:0x0219, B:79:0x0226, B:83:0x0237, B:84:0x023e, B:85:0x00cb, B:87:0x00cf, B:88:0x023f, B:89:0x0259, B:90:0x025a, B:91:0x0274, B:93:0x0275, B:94:0x0296, B:96:0x0297, B:97:0x029e), top: B:6:0x001e }] */
    /* JADX WARN: Removed duplicated region for block: B:93:0x0275 A[Catch: all -> 0x029f, TryCatch #1 {all -> 0x029f, blocks: (B:7:0x001e, B:9:0x0028, B:25:0x0071, B:27:0x008f, B:31:0x0097, B:33:0x009d, B:35:0x00a4, B:37:0x00a8, B:39:0x00ae, B:41:0x00c2, B:42:0x00e4, B:43:0x00f6, B:45:0x00fa, B:47:0x0139, B:49:0x0208, B:50:0x0154, B:53:0x0181, B:55:0x018d, B:57:0x0198, B:59:0x01a9, B:60:0x01d8, B:63:0x01df, B:64:0x0205, B:68:0x01f2, B:71:0x0202, B:75:0x020e, B:77:0x0219, B:79:0x0226, B:83:0x0237, B:84:0x023e, B:85:0x00cb, B:87:0x00cf, B:88:0x023f, B:89:0x0259, B:90:0x025a, B:91:0x0274, B:93:0x0275, B:94:0x0296, B:96:0x0297, B:97:0x029e), top: B:6:0x001e }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void open(File file) throws IOException {
        boolean z;
        boolean z2;
        long j;
        if (!file.exists() || !file.canRead()) {
            throw new IOException("File does not exist or is not readable: " + file.getAbsolutePath());
        }
        this.archiveFile = file;
        this.allEntries.clear();
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        try {
            if (randomAccessFile.length() < 16) {
                throw new IOException("File is too small for an RPF archive (< 16 bytes)");
            }
            byte[] bArr = new byte[16];
            randomAccessFile.readFully(bArr);
            ByteBuffer order = ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN);
            int i = order.getInt();
            byte b = bArr[0];
            byte b2 = bArr[1];
            byte b3 = bArr[2];
            byte b4 = bArr[3];
            if (i != 1380992567 && i != 927354962 && ((b != 55 || b2 != 70 || b3 != 80 || b4 != 82) && (b != 82 || b2 != 80 || b3 != 70 || b4 != 55))) {
                z = false;
                if (z) {
                    throw new IOException(String.format(Locale.US, "Invalid RPF signature: 0x%08X (expected RPF7 / 0x%08X)", Integer.valueOf(i), 1380992567));
                }
                this.magic = i;
                this.entryCount = order.getInt();
                this.namesLength = order.getInt();
                this.encryption = order.getInt();
                if (this.encryption != 268435449 && this.encryption != 267386879) {
                    z2 = false;
                    this.isEncrypted = z2;
                    if (this.entryCount > 0 || this.entryCount > 500000) {
                        throw new IOException("Invalid number of entries in RPF: " + this.entryCount);
                    }
                    if (this.namesLength <= 0 || this.namesLength > 52428800) {
                        throw new IOException("Invalid name table size: " + this.namesLength);
                    }
                    byte[] bArr2 = new byte[this.entryCount * 16];
                    randomAccessFile.readFully(bArr2);
                    byte[] bArr3 = new byte[this.namesLength];
                    randomAccessFile.readFully(bArr3);
                    if (this.encryption == 268435449) {
                        bArr2 = GtaCrypto.decryptAes(bArr2);
                        bArr3 = GtaCrypto.decryptAes(bArr3);
                    } else if (this.encryption == 267386879) {
                        int length = (int) randomAccessFile.length();
                        bArr2 = GtaCrypto.decryptNg(bArr2, file.getName(), length);
                        bArr3 = GtaCrypto.decryptNg(bArr3, file.getName(), length);
                    }
                    ByteBuffer order2 = ByteBuffer.wrap(bArr2).order(ByteOrder.LITTLE_ENDIAN);
                    List<RpfEntry> arrayList = new ArrayList<>(this.entryCount);
                    for (int i2 = 0; i2 < this.entryCount; i2++) {
                        int i3 = i2 * 16;
                        int i4 = (bArr2[i3] & 255) | ((bArr2[i3 + 1] & 255) << 8);
                        String readNullTerminatedString = readNullTerminatedString(bArr3, i4);
                        int i5 = (bArr2[i3 + 5] & 255) | ((bArr2[i3 + 6] & 255) << 8) | ((bArr2[i3 + 7] & 255) << 16);
                        int i6 = order2.getInt();
                        int i7 = order2.getInt();
                        if (i5 == 8388607) {
                            RpfDirectory rpfDirectory = new RpfDirectory();
                            rpfDirectory.setIndex(i2);
                            rpfDirectory.setNameOffset(i4);
                            rpfDirectory.setName(readNullTerminatedString);
                            rpfDirectory.setEntriesIndex(i6);
                            rpfDirectory.setEntriesCount(i7);
                            arrayList.add(rpfDirectory);
                            j = 16;
                        } else {
                            RpfFileEntry rpfFileEntry = new RpfFileEntry();
                            rpfFileEntry.setIndex(i2);
                            rpfFileEntry.setNameOffset(i4);
                            rpfFileEntry.setName(readNullTerminatedString);
                            int i8 = ((bArr2[i3 + 3] & 255) << 8) | (bArr2[i3 + 2] & 255) | ((bArr2[i3 + 4] & 255) << 16);
                            boolean z3 = (8388608 & i5) != 0;
                            rpfFileEntry.setResource(z3);
                            int i9 = 8388607 & i5;
                            rpfFileEntry.setFileOffset(i9);
                            if (z3) {
                                rpfFileEntry.setSystemFlags(i6);
                                rpfFileEntry.setGraphicsFlags(i7);
                                if (i8 != 16777215) {
                                    j = 16;
                                } else {
                                    long j2 = i9 * 512;
                                    j = 16;
                                    if (j2 + 16 <= randomAccessFile.length()) {
                                        long filePointer = randomAccessFile.getFilePointer();
                                        randomAccessFile.seek(j2);
                                        byte[] bArr4 = new byte[16];
                                        randomAccessFile.readFully(bArr4);
                                        randomAccessFile.seek(filePointer);
                                        i8 = ((bArr4[2] & 255) << 24) | (bArr4[7] & 255) | ((bArr4[14] & 255) << 8) | ((bArr4[5] & 255) << 16);
                                    }
                                }
                                rpfFileEntry.setFileSize(i8);
                                if (i8 <= 0) {
                                    i8 = 0;
                                }
                                rpfFileEntry.setUncompressedSize(i8);
                                rpfFileEntry.setEncrypted(readNullTerminatedString.toLowerCase(Locale.US).endsWith(".ysc"));
                            } else {
                                j = 16;
                                rpfFileEntry.setFileSize(i8);
                                rpfFileEntry.setUncompressedSize(i6);
                                rpfFileEntry.setEncryptionType(i7);
                                rpfFileEntry.setEncrypted(i7 != 0);
                            }
                            arrayList.add(rpfFileEntry);
                        }
                    }
                    this.allEntries.addAll(arrayList);
                    if (!arrayList.isEmpty() && arrayList.get(0).isDirectory()) {
                        this.root = (RpfDirectory) arrayList.get(0);
                        buildDirectoryTree(this.root, arrayList);
                        randomAccessFile.close();
                        return;
                    }
                    throw new IOException("The first RPF entry is not a root folder");
                }
                z2 = true;
                this.isEncrypted = z2;
                if (this.entryCount > 0) {
                }
                throw new IOException("Invalid number of entries in RPF: " + this.entryCount);
            }
            z = true;
            if (z) {
            }
        } finally {
        }
    }

    private void buildDirectoryTree(RpfDirectory rpfDirectory, List<RpfEntry> list) {
        int entriesIndex = rpfDirectory.getEntriesIndex();
        int entriesCount = rpfDirectory.getEntriesCount();
        for (int i = 0; i < entriesCount; i++) {
            int i2 = entriesIndex + i;
            if (i2 >= 0 && i2 < list.size()) {
                RpfEntry rpfEntry = list.get(i2);
                rpfDirectory.addChild(rpfEntry);
                if (rpfEntry.isDirectory()) {
                    buildDirectoryTree((RpfDirectory) rpfEntry, list);
                }
            }
        }
        rpfDirectory.sortChildren();
    }

    private static String readNullTerminatedString(byte[] bArr, int i) {
        if (i < 0 || i >= bArr.length) {
            return "";
        }
        int i2 = i;
        while (i2 < bArr.length && bArr[i2] != 0) {
            i2++;
        }
        return new String(bArr, i, i2 - i, StandardCharsets.UTF_8);
    }

    public byte[] extractFileBytes(RpfFileEntry rpfFileEntry) throws IOException {
        if (rpfFileEntry.getInMemoryData() != null) {
            return rpfFileEntry.getInMemoryData();
        }
        if (this.archiveFile == null || !this.archiveFile.exists()) {
            throw new IOException("RPF archive file not found");
        }
        long fileOffset = rpfFileEntry.getFileOffset() * 512;
        int fileSize = rpfFileEntry.getFileSize();
        int uncompressedSize = rpfFileEntry.getUncompressedSize();
        RandomAccessFile randomAccessFile = new RandomAccessFile(this.archiveFile, "r");
        try {
            if (fileOffset >= randomAccessFile.length()) {
                throw new IOException("File offset is outside the archive: " + fileOffset);
            }
            randomAccessFile.seek(fileOffset);
            if (rpfFileEntry.isResource()) {
                if (fileSize <= 0) {
                    fileSize = uncompressedSize;
                }
                if (fileSize <= 0) {
                    fileSize = 1024;
                }
                byte[] bArr = new byte[fileSize];
                randomAccessFile.readFully(bArr);
                if (rpfFileEntry.isEncrypted()) {
                    bArr = this.encryption == 268435449 ? GtaCrypto.decryptAes(bArr) : GtaCrypto.decryptNg(bArr, rpfFileEntry.getName(), fileSize);
                }
                randomAccessFile.close();
                return bArr;
            }
            int i = fileSize > 0 ? fileSize : uncompressedSize;
            if (i <= 0) {
                byte[] bArr2 = new byte[0];
                randomAccessFile.close();
                return bArr2;
            }
            byte[] bArr3 = new byte[i];
            randomAccessFile.readFully(bArr3);
            if (rpfFileEntry.isEncrypted()) {
                int encryptionType = rpfFileEntry.getEncryptionType();
                if (encryptionType != 268435449 && (encryptionType != 1 || this.encryption != 268435449)) {
                    bArr3 = GtaCrypto.decryptNg(bArr3, rpfFileEntry.getName(), uncompressedSize);
                }
                bArr3 = GtaCrypto.decryptAes(bArr3);
            }
            if (fileSize > 0 && fileSize < uncompressedSize) {
                byte[] decompressDeflate = decompressDeflate(bArr3, uncompressedSize);
                randomAccessFile.close();
                return decompressDeflate;
            }
            if (fileSize <= 0 || uncompressedSize != 0) {
                randomAccessFile.close();
                return bArr3;
            }
            byte[] decompressDeflate2 = decompressDeflate(bArr3, 0);
            randomAccessFile.close();
            return decompressDeflate2;
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
            } catch (Throwable th2) {
                Throwable.class.getDeclaredMethod("addSuppressed", Throwable.class).invoke(th, th2);
            }
            throw th;
        }
    }

    private byte[] decompressDeflate(byte[] bArr, int i) throws IOException {
        Inflater inflater = new Inflater(true);
        inflater.setInput(bArr);
        if (i <= 0) {
            i = bArr.length * 2;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(i);
        byte[] bArr2 = new byte[ArchiveEntry.AE_IFCHR];
        while (!inflater.finished()) {
            try {
                try {
                    int inflate = inflater.inflate(bArr2);
                    if (inflate > 0) {
                        byteArrayOutputStream.write(bArr2, 0, inflate);
                    } else if (inflater.needsInput()) {
                        break;
                    }
                } catch (DataFormatException e) {
                    inflater.end();
                    Inflater inflater2 = new Inflater(false);
                    try {
                        inflater2.setInput(bArr);
                        byteArrayOutputStream.reset();
                        while (!inflater2.finished()) {
                            try {
                                int inflate2 = inflater2.inflate(bArr2);
                                if (inflate2 > 0) {
                                    byteArrayOutputStream.write(bArr2, 0, inflate2);
                                } else if (inflater2.needsInput()) {
                                    break;
                                }
                            } catch (DataFormatException e2) {
                                throw new IOException("Deflate decompression error: " + e.getMessage(), e);
                            }
                        }
                        inflater2.end();
                    } catch (Throwable th) {
                        th = th;
                        inflater = inflater2;
                        inflater.end();
                        throw th;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                inflater.end();
                throw th;
            }
        }
        inflater.end();
        return byteArrayOutputStream.toByteArray();
    }

    public void extractFileToDisk(RpfFileEntry rpfFileEntry, File file) throws IOException {
        byte[] extractFileBytes = extractFileBytes(rpfFileEntry);
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.exists()) {
            parentFile.mkdirs();
        }
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(extractFileBytes);
            fileOutputStream.close();
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                Throwable.class.getDeclaredMethod("addSuppressed", Throwable.class).invoke(th, th2);
            }
            throw th;
        }
    }

    public void extractDirectoryToDisk(RpfDirectory rpfDirectory, File file) throws IOException {
        if (!file.exists()) {
            file.mkdirs();
        }
        for (RpfEntry rpfEntry : rpfDirectory.getChildren()) {
            File file2 = new File(file, rpfEntry.getName());
            if (rpfEntry.isDirectory()) {
                extractDirectoryToDisk((RpfDirectory) rpfEntry, file2);
            } else {
                extractFileToDisk((RpfFileEntry) rpfEntry, file2);
            }
        }
    }

    private int getCurrentAllocatedBytes(RpfFileEntry rpfFileEntry) {
        int fileOffset;
        if (rpfFileEntry.getFileOffset() <= 0) {
            return 0;
        }
        int fileOffset2 = rpfFileEntry.getFileOffset();
        int i = Integer.MAX_VALUE;
        for (RpfEntry rpfEntry : this.allEntries) {
            if (!rpfEntry.isDirectory() && (fileOffset = ((RpfFileEntry) rpfEntry).getFileOffset()) > fileOffset2 && fileOffset < i) {
                i = fileOffset;
            }
        }
        if (i != Integer.MAX_VALUE) {
            return (i - fileOffset2) * 512;
        }
        return Integer.MAX_VALUE;
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0055 A[Catch: all -> 0x00e8, TryCatch #0 {all -> 0x00e8, blocks: (B:29:0x002a, B:31:0x0030, B:11:0x0048, B:13:0x0055, B:14:0x005c, B:16:0x0070, B:19:0x0078, B:23:0x0098, B:24:0x00c2, B:26:0x00c8, B:10:0x0038), top: B:28:0x002a }] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00c8 A[Catch: all -> 0x00e8, LOOP:0: B:24:0x00c2->B:26:0x00c8, LOOP_END, TRY_LEAVE, TryCatch #0 {all -> 0x00e8, blocks: (B:29:0x002a, B:31:0x0030, B:11:0x0048, B:13:0x0055, B:14:0x005c, B:16:0x0070, B:19:0x0078, B:23:0x0098, B:24:0x00c2, B:26:0x00c8, B:10:0x0038), top: B:28:0x002a }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void replaceFile(RpfFileEntry rpfFileEntry, byte[] bArr, boolean z) throws IOException {
        int i;
        long fileOffset;
        int length;
        if (this.archiveFile == null || !this.archiveFile.exists()) {
            throw new IOException("RPF archive not found");
        }
        int length2 = bArr.length;
        if (z) {
            bArr = compressDeflate(bArr);
            i = bArr.length;
        } else {
            i = 0;
        }
        int length3 = bArr.length;
        int currentAllocatedBytes = getCurrentAllocatedBytes(rpfFileEntry);
        RandomAccessFile randomAccessFile = new RandomAccessFile(this.archiveFile, "rw");
        if (length3 <= currentAllocatedBytes) {
            try {
                if (rpfFileEntry.getFileOffset() > 0) {
                    fileOffset = rpfFileEntry.getFileOffset() * 512;
                    randomAccessFile.seek(fileOffset);
                    randomAccessFile.write(bArr);
                    length = (int) ((fileOffset + bArr.length) % 512);
                    if (length != 0) {
                        randomAccessFile.write(new byte[512 - length]);
                    }
                    rpfFileEntry.setFileSize(i);
                    rpfFileEntry.setUncompressedSize(length2);
                    rpfFileEntry.setEncrypted(false);
                    if (this.encryption != 268435449 && this.encryption != 267386879) {
                        randomAccessFile.seek((rpfFileEntry.getIndex() * 16) + 16);
                        ByteBuffer order = ByteBuffer.allocate(16).order(ByteOrder.LITTLE_ENDIAN);
                        rpfFileEntry.write(order);
                        randomAccessFile.write(order.array());
                        randomAccessFile.close();
                    }
                    this.encryption = 1313165391;
                    this.isEncrypted = false;
                    randomAccessFile.seek(12L);
                    ByteBuffer order2 = ByteBuffer.allocate(4).order(ByteOrder.LITTLE_ENDIAN);
                    order2.putInt(1313165391);
                    randomAccessFile.write(order2.array());
                    randomAccessFile.seek(16L);
                    for (RpfEntry rpfEntry : this.allEntries) {
                        ByteBuffer order3 = ByteBuffer.allocate(16).order(ByteOrder.LITTLE_ENDIAN);
                        rpfEntry.write(order3);
                        randomAccessFile.write(order3.array());
                    }
                    randomAccessFile.close();
                }
            } catch (Throwable th) {
                try {
                    randomAccessFile.close();
                } catch (Throwable th2) {
                    Throwable.class.getDeclaredMethod("addSuppressed", Throwable.class).invoke(th, th2);
                }
                throw th;
            }
        }
        fileOffset = (randomAccessFile.length() + 511) & (-512);
        rpfFileEntry.setFileOffset((int) (fileOffset / 512));
        randomAccessFile.seek(fileOffset);
        randomAccessFile.write(bArr);
        length = (int) ((fileOffset + bArr.length) % 512);
        if (length != 0) {
        }
        rpfFileEntry.setFileSize(i);
        rpfFileEntry.setUncompressedSize(length2);
        rpfFileEntry.setEncrypted(false);
        if (this.encryption != 268435449) {
            randomAccessFile.seek((rpfFileEntry.getIndex() * 16) + 16);
            ByteBuffer order4 = ByteBuffer.allocate(16).order(ByteOrder.LITTLE_ENDIAN);
            rpfFileEntry.write(order4);
            randomAccessFile.write(order4.array());
            randomAccessFile.close();
        }
        this.encryption = 1313165391;
        this.isEncrypted = false;
        randomAccessFile.seek(12L);
        ByteBuffer order22 = ByteBuffer.allocate(4).order(ByteOrder.LITTLE_ENDIAN);
        order22.putInt(1313165391);
        randomAccessFile.write(order22.array());
        randomAccessFile.seek(16L);
        while (r10.hasNext()) {
        }
        randomAccessFile.close();
    }

    public void renameEntry(RpfEntry rpfEntry, String str) throws IOException {
        RpfEntry findChild;
        if (rpfEntry == null || this.root == null) {
            return;
        }
        if (rpfEntry == this.root) {
            throw new IOException("Cannot rename the root folder");
        }
        String trim = str.trim();
        if (trim.isEmpty()) {
            throw new IOException("Name cannot be empty");
        }
        if (rpfEntry.getName().equalsIgnoreCase(trim)) {
            return;
        }
        if (rpfEntry.getParent() != null && (findChild = rpfEntry.getParent().findChild(trim)) != null && findChild != rpfEntry) {
            throw new IOException("An item named '" + trim + "' already exists in this folder");
        }
        rpfEntry.setName(trim);
        rebuildInPlace();
    }

    public void addFile(RpfDirectory rpfDirectory, String str, byte[] bArr) throws IOException {
        if (rpfDirectory == null) {
            rpfDirectory = this.root;
        }
        String trim = str.trim();
        if (trim.isEmpty()) {
            throw new IOException("File name cannot be empty");
        }
        RpfEntry findChild = rpfDirectory.findChild(trim);
        if (findChild != null) {
            if (findChild.isDirectory()) {
                throw new IOException("An item with this name already exists and is a folder");
            }
            rpfDirectory.removeChild(findChild);
            this.allEntries.remove(findChild);
        }
        RpfFileEntry rpfFileEntry = new RpfFileEntry();
        rpfFileEntry.setName(trim);
        rpfFileEntry.setUncompressedSize(bArr.length);
        rpfFileEntry.setInMemoryData(bArr);
        rpfFileEntry.setResource(false);
        rpfFileEntry.setEncrypted(false);
        rpfDirectory.addChild(rpfFileEntry);
        this.allEntries.add(rpfFileEntry);
        rebuildInPlace();
    }

    public void addDirectory(RpfDirectory rpfDirectory, String str) throws IOException {
        if (rpfDirectory == null) {
            rpfDirectory = this.root;
        }
        String trim = str.trim();
        if (trim.isEmpty()) {
            throw new IOException("Folder name cannot be empty");
        }
        if (rpfDirectory.findChild(trim) != null) {
            throw new IOException("An item named '" + trim + "' already exists");
        }
        RpfDirectory rpfDirectory2 = new RpfDirectory();
        rpfDirectory2.setName(trim);
        rpfDirectory.addChild(rpfDirectory2);
        this.allEntries.add(rpfDirectory2);
        rebuildInPlace();
    }

    public void deleteEntry(RpfEntry rpfEntry) throws IOException {
        if (rpfEntry == null || rpfEntry == this.root) {
            throw new IOException("Cannot delete the root folder");
        }
        if (rpfEntry.getParent() != null) {
            rpfEntry.getParent().removeChild(rpfEntry);
        }
        this.allEntries.remove(rpfEntry);
        rebuildInPlace();
    }

    private byte[] compressDeflate(byte[] bArr) {
        Deflater deflater = new Deflater(-1, true);
        deflater.setInput(bArr);
        deflater.finish();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
        byte[] bArr2 = new byte[ArchiveEntry.AE_IFCHR];
        while (!deflater.finished()) {
            byteArrayOutputStream.write(bArr2, 0, deflater.deflate(bArr2));
        }
        deflater.end();
        return byteArrayOutputStream.toByteArray();
    }

    public void rebuildInPlace() throws IOException {
        if (this.archiveFile == null || !this.archiveFile.exists()) {
            throw new IOException("RPF archive not found");
        }
        File parentFile = this.archiveFile.getParentFile();
        if (parentFile == null) {
            parentFile = new File(".");
        }
        File file = new File(parentFile, this.archiveFile.getName() + ".tmp");
        File file2 = new File(parentFile, this.archiveFile.getName() + ".bak");
        if (file.exists()) {
            file.delete();
        }
        if (file2.exists()) {
            file2.delete();
        }
        rebuildArchive(file);
        if (!this.archiveFile.renameTo(file2) && !this.archiveFile.delete()) {
            file.delete();
            throw new IOException("Failed to overwrite the original archive (file is busy)");
        }
        if (file.renameTo(this.archiveFile)) {
            file2.delete();
            open(this.archiveFile);
        } else {
            if (file2.exists()) {
                file2.renameTo(this.archiveFile);
            }
            throw new IOException("Failed to save the rebuilt archive");
        }
    }

    public void rebuildArchive(File file) throws IOException {
        boolean z;
        if (this.root == null) {
            throw new IOException("RPF structure is empty");
        }
        ArrayList<RpfEntry> arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        this.root.sortChildren();
        arrayList.add(this.root);
        arrayList2.add(this.root);
        int i = 1;
        for (int i2 = 0; i2 < arrayList2.size(); i2++) {
            RpfDirectory rpfDirectory = (RpfDirectory) arrayList2.get(i2);
            rpfDirectory.sortChildren();
            rpfDirectory.setEntriesIndex(i);
            rpfDirectory.setEntriesCount(rpfDirectory.getChildren().size());
            i += rpfDirectory.getChildren().size();
            for (RpfEntry rpfEntry : rpfDirectory.getChildren()) {
                arrayList.add(rpfEntry);
                if (rpfEntry.isDirectory()) {
                    arrayList2.add((RpfDirectory) rpfEntry);
                }
            }
        }
        HashMap hashMap = new HashMap();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byteArrayOutputStream.write(0);
        hashMap.put("", 0);
        for (int i3 = 0; i3 < arrayList.size(); i3++) {
            RpfEntry rpfEntry2 = (RpfEntry) arrayList.get(i3);
            rpfEntry2.setIndex(i3);
            String name = rpfEntry2.getName();
            Integer num = (Integer) hashMap.get(name);
            if (num == null) {
                num = Integer.valueOf(byteArrayOutputStream.size());
                byteArrayOutputStream.write(name.getBytes(StandardCharsets.UTF_8));
                byteArrayOutputStream.write(0);
                hashMap.put(name, num);
            }
            rpfEntry2.setNameOffset(num.intValue());
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        long size = ((arrayList.size() * 16) + 16 + byteArray.length + 511) & (-512);
        RandomAccessFile randomAccessFile = new RandomAccessFile(this.archiveFile, "r");
        try {
            RandomAccessFile randomAccessFile2 = new RandomAccessFile(file, "rw");
            try {
                randomAccessFile2.setLength(0L);
                ByteBuffer order = ByteBuffer.allocate(16).order(ByteOrder.LITTLE_ENDIAN);
                order.putInt(1380992567);
                order.putInt(arrayList.size());
                order.putInt(byteArray.length);
                order.putInt(1313165391);
                randomAccessFile2.write(order.array());
                randomAccessFile2.write(new byte[arrayList.size() * 16]);
                randomAccessFile2.write(byteArray);
                long filePointer = randomAccessFile2.getFilePointer();
                if (filePointer < size) {
                    randomAccessFile2.write(new byte[(int) (size - filePointer)]);
                }
                byte[] bArr = new byte[Archive.FORMAT_CPIO];
                for (RpfEntry rpfEntry3 : arrayList) {
                    if (!rpfEntry3.isDirectory()) {
                        RpfFileEntry rpfFileEntry = (RpfFileEntry) rpfEntry3;
                        long fileOffset = rpfFileEntry.getFileOffset() * 512;
                        rpfFileEntry.setFileOffset((int) (randomAccessFile2.getFilePointer() / 512));
                        if (rpfFileEntry.getInMemoryData() != null) {
                            byte[] inMemoryData = rpfFileEntry.getInMemoryData();
                            if (rpfFileEntry.isResource()) {
                                rpfFileEntry.setFileSize(inMemoryData.length);
                                randomAccessFile2.write(inMemoryData);
                            } else if (rpfFileEntry.isTextOrXml()) {
                                byte[] compressDeflate = compressDeflate(inMemoryData);
                                rpfFileEntry.setFileSize(compressDeflate.length);
                                rpfFileEntry.setUncompressedSize(inMemoryData.length);
                                rpfFileEntry.setEncrypted(false);
                                randomAccessFile2.write(compressDeflate);
                            } else {
                                if (!rpfFileEntry.isNestedRpf() && !rpfFileEntry.getName().toLowerCase(Locale.US).endsWith(".awc") && !rpfFileEntry.getName().toLowerCase(Locale.US).endsWith(".bik")) {
                                    z = false;
                                    if (!z && rpfFileEntry.getFileSize() != 0) {
                                        byte[] compressDeflate2 = compressDeflate(inMemoryData);
                                        rpfFileEntry.setFileSize(compressDeflate2.length);
                                        rpfFileEntry.setUncompressedSize(inMemoryData.length);
                                        rpfFileEntry.setEncrypted(false);
                                        randomAccessFile2.write(compressDeflate2);
                                    }
                                    rpfFileEntry.setFileSize(0);
                                    rpfFileEntry.setUncompressedSize(inMemoryData.length);
                                    rpfFileEntry.setEncrypted(false);
                                    randomAccessFile2.write(inMemoryData);
                                }
                                z = true;
                                if (!z) {
                                    byte[] compressDeflate22 = compressDeflate(inMemoryData);
                                    rpfFileEntry.setFileSize(compressDeflate22.length);
                                    rpfFileEntry.setUncompressedSize(inMemoryData.length);
                                    rpfFileEntry.setEncrypted(false);
                                    randomAccessFile2.write(compressDeflate22);
                                }
                                rpfFileEntry.setFileSize(0);
                                rpfFileEntry.setUncompressedSize(inMemoryData.length);
                                rpfFileEntry.setEncrypted(false);
                                randomAccessFile2.write(inMemoryData);
                            }
                        } else {
                            int fileSize = rpfFileEntry.getFileSize() > 0 ? rpfFileEntry.getFileSize() : rpfFileEntry.getUncompressedSize();
                            if (fileSize > 0) {
                                randomAccessFile.seek(fileOffset);
                                while (fileSize > 0) {
                                    int min = Math.min(fileSize, Archive.FORMAT_CPIO);
                                    randomAccessFile.readFully(bArr, 0, min);
                                    randomAccessFile2.write(bArr, 0, min);
                                    fileSize -= min;
                                }
                            }
                        }
                        int filePointer2 = (int) (randomAccessFile2.getFilePointer() % 512);
                        if (filePointer2 != 0) {
                            randomAccessFile2.write(new byte[512 - filePointer2]);
                        }
                    }
                }
                randomAccessFile2.seek(16L);
                ByteBuffer order2 = ByteBuffer.allocate(arrayList.size() * 16).order(ByteOrder.LITTLE_ENDIAN);
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    ((RpfEntry) it.next()).write(order2);
                }
                randomAccessFile2.write(order2.array());
                randomAccessFile2.close();
                randomAccessFile.close();
            } finally {
            }
        } finally {
        }
    }
}
