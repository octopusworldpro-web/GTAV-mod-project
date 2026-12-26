package com.openiv.gtavloader.rpf;

import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* loaded from: classes2.dex */
public class RpfDirectory extends RpfEntry {
    private final List<RpfEntry> children = new ArrayList();
    private int entriesCount;
    private int entriesIndex;

    public int getEntriesIndex() {
        return this.entriesIndex;
    }

    public void setEntriesIndex(int i) {
        this.entriesIndex = i;
    }

    public int getEntriesCount() {
        return this.entriesCount;
    }

    public void setEntriesCount(int i) {
        this.entriesCount = i;
    }

    public List<RpfEntry> getChildren() {
        return this.children;
    }

    public void addChild(RpfEntry rpfEntry) {
        rpfEntry.setParent(this);
        this.children.add(rpfEntry);
    }

    public void removeChild(RpfEntry rpfEntry) {
        this.children.remove(rpfEntry);
        rpfEntry.setParent(null);
    }

    public RpfEntry findChild(String str) {
        for (RpfEntry rpfEntry : this.children) {
            if (rpfEntry.getName().equalsIgnoreCase(str)) {
                return rpfEntry;
            }
        }
        return null;
    }

    public void sortChildren() {
        Collections.sort(this.children, new Comparator<RpfEntry>() { // from class: com.openiv.gtavloader.rpf.RpfDirectory.1
            @Override // java.util.Comparator
            public int compare(RpfEntry rpfEntry, RpfEntry rpfEntry2) {
                return rpfEntry.getName().compareToIgnoreCase(rpfEntry2.getName());
            }
        });
    }

    @Override // com.openiv.gtavloader.rpf.RpfEntry
    public boolean isDirectory() {
        return true;
    }

    @Override // com.openiv.gtavloader.rpf.RpfEntry
    public void write(ByteBuffer byteBuffer) {
        byteBuffer.putShort((short) (this.nameOffset & 65535));
        byteBuffer.put((byte) 0);
        byteBuffer.put((byte) 0);
        byteBuffer.put((byte) 0);
        byteBuffer.put((byte) -1);
        byteBuffer.put((byte) -1);
        byteBuffer.put(Byte.MAX_VALUE);
        byteBuffer.putInt(this.entriesIndex);
        byteBuffer.putInt(this.entriesCount);
    }
}
