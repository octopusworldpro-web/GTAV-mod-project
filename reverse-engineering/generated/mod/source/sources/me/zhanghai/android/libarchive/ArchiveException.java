package me.zhanghai.android.libarchive;

import java.io.IOException;

/* compiled from: r8-map-id-10f95825f3de7afb58dba488a8231dac1064c338ff1540200ed170b668e1c32f */
/* loaded from: classes10.dex */
public class ArchiveException extends IOException {
    private final int mCode;

    public ArchiveException(int i, String str) {
        this(i, str, null);
    }

    public int getCode() {
        return this.mCode;
    }

    public ArchiveException(int i, String str, Throwable th) {
        super(str, th);
        this.mCode = i;
    }
}
