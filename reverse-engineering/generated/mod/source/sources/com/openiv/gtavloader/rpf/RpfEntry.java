package com.openiv.gtavloader.rpf;

import java.nio.ByteBuffer;

/* loaded from: classes2.dex */
public abstract class RpfEntry {
    protected int index;
    protected String name = "";
    protected int nameOffset;
    protected RpfDirectory parent;

    public abstract boolean isDirectory();

    public abstract void write(ByteBuffer byteBuffer);

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        if (str == null) {
            str = "";
        }
        this.name = str;
    }

    public int getNameOffset() {
        return this.nameOffset;
    }

    public void setNameOffset(int i) {
        this.nameOffset = i;
    }

    public int getIndex() {
        return this.index;
    }

    public void setIndex(int i) {
        this.index = i;
    }

    public RpfDirectory getParent() {
        return this.parent;
    }

    public void setParent(RpfDirectory rpfDirectory) {
        this.parent = rpfDirectory;
    }

    public String getPath() {
        if (this.parent == null || this.parent.name.isEmpty()) {
            return "/" + this.name;
        }
        return this.parent.getPath() + "/" + this.name;
    }
}
