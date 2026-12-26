package com.openiv.gtavloader.rpf;

import java.nio.ByteBuffer;
import java.util.Locale;

/* loaded from: classes2.dex */
public class RpfFileEntry extends RpfEntry {
    private int encryptionType;
    private int fileOffset;
    private int fileSize;
    private int graphicsFlags;
    private byte[] inMemoryData;
    private boolean isEncrypted;
    private boolean isResource;
    private int systemFlags;
    private int uncompressedSize;

    public byte[] getInMemoryData() {
        return this.inMemoryData;
    }

    public void setInMemoryData(byte[] bArr) {
        this.inMemoryData = bArr;
        if (bArr != null) {
            this.uncompressedSize = bArr.length;
        }
    }

    public int getFileSize() {
        return this.fileSize;
    }

    public void setFileSize(int i) {
        this.fileSize = i;
    }

    public int getFileOffset() {
        return this.fileOffset;
    }

    public void setFileOffset(int i) {
        this.fileOffset = i;
    }

    public int getUncompressedSize() {
        return this.uncompressedSize;
    }

    public void setUncompressedSize(int i) {
        this.uncompressedSize = i;
    }

    public boolean isResource() {
        return this.isResource;
    }

    public void setResource(boolean z) {
        this.isResource = z;
    }

    public boolean isEncrypted() {
        return this.isEncrypted;
    }

    public void setEncrypted(boolean z) {
        this.isEncrypted = z;
    }

    public int getEncryptionType() {
        return this.encryptionType;
    }

    public void setEncryptionType(int i) {
        this.encryptionType = i;
    }

    public int getSystemFlags() {
        return this.systemFlags;
    }

    public void setSystemFlags(int i) {
        this.systemFlags = i;
    }

    public int getGraphicsFlags() {
        return this.graphicsFlags;
    }

    public void setGraphicsFlags(int i) {
        this.graphicsFlags = i;
    }

    public boolean isCompressed() {
        return this.fileSize > 0;
    }

    public boolean isNestedRpf() {
        return this.name.toLowerCase(Locale.US).endsWith(".rpf");
    }

    public boolean isTextOrXml() {
        if (isNestedRpf() || this.isResource) {
            return false;
        }
        String lowerCase = this.name.toLowerCase(Locale.US);
        return lowerCase.endsWith(".xml") || lowerCase.endsWith(".meta") || lowerCase.endsWith(".dat") || lowerCase.endsWith(".txt") || lowerCase.endsWith(".cfg") || lowerCase.endsWith(".ini") || lowerCase.endsWith(".json") || lowerCase.endsWith(".csv") || lowerCase.endsWith(".pso") || lowerCase.endsWith(".log");
    }

    public String getFormattedSize() {
        long j = this.uncompressedSize > 0 ? this.uncompressedSize : this.fileSize;
        if (j < 1024) {
            return j + " B";
        }
        if (j < 1048576) {
            Locale locale = Locale.US;
            double d = j;
            Double.isNaN(d);
            return String.format(locale, "%.1f KB", Double.valueOf(d / 1024.0d));
        }
        Locale locale2 = Locale.US;
        double d2 = j;
        Double.isNaN(d2);
        return String.format(locale2, "%.1f MB", Double.valueOf(d2 / 1048576.0d));
    }

    @Override // com.openiv.gtavloader.rpf.RpfEntry
    public boolean isDirectory() {
        return false;
    }

    @Override // com.openiv.gtavloader.rpf.RpfEntry
    public void write(ByteBuffer byteBuffer) {
        byteBuffer.putShort((short) (this.nameOffset & 65535));
        int i = this.fileSize;
        if (i > 16777215) {
            i = 16777215;
        }
        byteBuffer.put((byte) (i & 255));
        byteBuffer.put((byte) ((i >> 8) & 255));
        byteBuffer.put((byte) ((i >> 16) & 255));
        int i2 = this.fileOffset & RpfArchive.DIR_MAGIC_OFFSET;
        if (this.isResource) {
            i2 |= 8388608;
        }
        byteBuffer.put((byte) (i2 & 255));
        byteBuffer.put((byte) ((i2 >> 8) & 255));
        byteBuffer.put((byte) ((i2 >> 16) & 255));
        byteBuffer.putInt(this.isResource ? this.systemFlags : this.uncompressedSize);
        byteBuffer.putInt(this.isResource ? this.graphicsFlags : this.isEncrypted ? this.encryptionType != 0 ? this.encryptionType : 1 : 0);
    }
}
