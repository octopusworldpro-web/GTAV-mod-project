package com.thegwchr.fuzzy;

import java.io.ByteArrayInputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import me.zhanghai.android.libarchive.ArchiveEntry;

/* loaded from: classes7.dex */
public final class NSNestedZip extends ZipInputStream {
    private static final long LIMIT = 17179869184L;
    private static final int MAX_DEPTH = 4;
    private static final int MAX_ENTRIES = 50000;
    private boolean active;
    private long bytes;
    private boolean closed;
    private final byte[] drain;
    private int entries;
    private final ArrayList<String> prefixes;
    private final ArrayList<ZipInputStream> streams;

    public NSNestedZip(InputStream inputStream) {
        super(new ByteArrayInputStream(new byte[0]));
        this.streams = new ArrayList<>();
        this.prefixes = new ArrayList<>();
        this.drain = new byte[ArchiveEntry.AE_IFCHR];
        this.streams.add(new ZipInputStream(inputStream));
        this.prefixes.add("");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void count(int i) throws IOException {
        if (i > 0) {
            long j = this.bytes + i;
            this.bytes = j;
            if (j > LIMIT) {
                throw new IOException("ZIP import exceeds 16 GiB safety limit");
            }
        }
    }

    private ZipInputStream current() {
        return this.streams.get(this.streams.size() - 1);
    }

    private static String checked(String str) throws IOException {
        String replace = str.replace('\\', '/');
        if (!replace.startsWith("/") && !replace.contains(":")) {
            if (replace.indexOf(0) < 0) {
                for (String str2 : replace.split("/")) {
                    if (str2.equals("..")) {
                        throw new IOException("Invalid ZIP path");
                    }
                }
                return replace;
            }
        }
        throw new IOException("Invalid ZIP path");
    }

    @Override // java.util.zip.ZipInputStream
    public ZipEntry getNextEntry() throws IOException {
        if (this.closed) {
            throw new IOException("ZIP closed");
        }
        if (this.active) {
            closeEntry();
        }
        while (!this.streams.isEmpty()) {
            ZipInputStream current = current();
            ZipEntry nextEntry = current.getNextEntry();
            if (nextEntry == null) {
                if (this.streams.size() == 1) {
                    return null;
                }
                current.close();
                this.streams.remove(this.streams.size() - 1);
                this.prefixes.remove(this.prefixes.size() - 1);
                ZipInputStream current2 = current();
                while (true) {
                    int read = current2.read(this.drain);
                    if (read == -1) {
                        break;
                    }
                    count(read);
                }
                current2.closeEntry();
            } else {
                int i = this.entries + 1;
                this.entries = i;
                if (i > MAX_ENTRIES) {
                    throw new IOException("Too many ZIP entries");
                }
                String checked = checked(nextEntry.getName());
                String lowerCase = checked.toLowerCase(Locale.ROOT);
                if (!nextEntry.isDirectory() && (lowerCase.endsWith(".zip") || lowerCase.endsWith(".oiv"))) {
                    if (this.streams.size() < 4) {
                        String substring = checked.substring(checked.lastIndexOf(47) + 1, checked.length() - 4);
                        if (!substring.matches("[a-zA-Z0-9_.+-]+") || substring.startsWith(".")) {
                            substring = "nested_" + this.entries;
                        }
                        String str = this.prefixes.get(this.prefixes.size() - 1) + substring + "/";
                        this.streams.add(new ZipInputStream(new FilterInputStream(current) { // from class: com.thegwchr.fuzzy.NSNestedZip.1
                            @Override // java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
                            public void close() {
                            }

                            @Override // java.io.FilterInputStream, java.io.InputStream
                            public int read() throws IOException {
                                int read2 = this.in.read();
                                if (read2 >= 0) {
                                    NSNestedZip.this.count(1);
                                }
                                return read2;
                            }

                            @Override // java.io.FilterInputStream, java.io.InputStream
                            public int read(byte[] bArr, int i2, int i3) throws IOException {
                                int read2 = this.in.read(bArr, i2, i3);
                                NSNestedZip.this.count(read2);
                                return read2;
                            }
                        }));
                        this.prefixes.add(str);
                    } else {
                        throw new IOException("Nested ZIP depth limit reached");
                    }
                } else {
                    this.active = true;
                    return new ZipEntry(this.prefixes.get(this.prefixes.size() - 1) + checked);
                }
            }
        }
        return null;
    }

    @Override // java.util.zip.ZipInputStream, java.util.zip.InflaterInputStream, java.io.FilterInputStream, java.io.InputStream
    public int read(byte[] bArr, int i, int i2) throws IOException {
        if (this.closed) {
            throw new IOException("ZIP closed");
        }
        if (i2 == 0) {
            return 0;
        }
        if (!this.active) {
            return -1;
        }
        int read = current().read(bArr, i, i2);
        count(read);
        return read;
    }

    @Override // java.io.FilterInputStream, java.io.InputStream
    public int read(byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.util.zip.InflaterInputStream, java.io.FilterInputStream, java.io.InputStream
    public int read() throws IOException {
        if (read(this.drain, 0, 1) < 0) {
            return -1;
        }
        return this.drain[0] & 255;
    }

    @Override // java.util.zip.ZipInputStream
    public void closeEntry() throws IOException {
        if (this.active) {
            while (read(this.drain) != -1) {
            }
            current().closeEntry();
            this.active = false;
        }
    }

    @Override // java.util.zip.ZipInputStream, java.util.zip.InflaterInputStream, java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.closed) {
            return;
        }
        this.closed = true;
        IOException iOException = null;
        for (int size = this.streams.size() - 1; size >= 0; size--) {
            try {
                this.streams.get(size).close();
            } catch (IOException e) {
                if (iOException == null) {
                    iOException = e;
                }
            }
        }
        this.streams.clear();
        try {
            super.close();
        } catch (IOException e2) {
            if (iOException == null) {
                iOException = e2;
            }
        }
        if (iOException != null) {
            throw iOException;
        }
    }
}
