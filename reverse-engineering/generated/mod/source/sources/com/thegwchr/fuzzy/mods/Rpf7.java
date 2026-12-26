package com.thegwchr.fuzzy.mods;

import com.openiv.gtavloader.rpf.RpfArchive;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;
import me.zhanghai.android.libarchive.Archive;

/* loaded from: classes6.dex */
public final class Rpf7 implements Closeable {
    static final int BLOCK = 512;
    static final int DIR_IDENT = 2147483392;
    public static final int ENC_OPEN = 1313165391;
    public static final int MAGIC = 1380992567;
    public final long base;
    private int count;
    private int enc;
    public final List<Entry> entries;
    private final File file;
    public final String label;
    private byte[] names;
    private int namesLen;
    private final boolean ownsRaf;
    private final RandomAccessFile raf;
    private byte[] toc;

    public static final class Entry {
        public int childCount;
        public int childIndex;
        public final List<Entry> children = new ArrayList();
        public boolean dir;
        public int encFlag;
        public int gfxFlags;
        public int index;
        public String name;
        public long offsetBlocks;
        public Entry parent;
        public String path;
        public boolean resource;
        public long sizeField;
        public int sysFlags;
        public int uncompressed;
    }

    public static final class EncryptedException extends IOException {
        public final int encryption;

        EncryptedException(String where, int enc) {
            super(where + ": archive is encrypted (" + Rpf7.encName(enc) + "). Open it once in OpenIV and save it as OPEN.");
            this.encryption = enc;
        }
    }

    public static String encName(int enc) {
        switch (enc) {
            case 0:
                return "none";
            case RpfArchive.ENC_NG /* 267386879 */:
                return "NG";
            case RpfArchive.ENC_AES /* 268435449 */:
                return "AES";
            case 1313165391:
                return "OPEN";
            default:
                return String.format(Locale.US, "0x%08x", Integer.valueOf(enc));
        }
    }

    public Rpf7(File f, boolean writable) throws IOException {
        this.entries = new ArrayList();
        this.file = f;
        this.base = 0L;
        this.label = f.getName();
        this.ownsRaf = true;
        this.raf = new RandomAccessFile(f, writable ? "rw" : "r");
        try {
            load();
        } catch (IOException e) {
            this.raf.close();
            throw e;
        }
    }

    public Rpf7 nested(Entry e) throws IOException {
        if (e.dir || e.resource || e.sizeField != 0) {
            throw new IOException(e.path + ": not a stored RPF");
        }
        return new Rpf7(this, e);
    }

    private Rpf7(Rpf7 parent, Entry e) throws IOException {
        this.entries = new ArrayList();
        this.file = parent.file;
        this.raf = parent.raf;
        this.ownsRaf = false;
        this.base = parent.base + (e.offsetBlocks * 512);
        this.label = parent.label + "/" + e.path;
        load();
    }

    public static boolean isNestedRpf(Entry e) {
        return (e.dir || e.resource || e.sizeField != 0 || e.name == null || !e.name.toLowerCase(Locale.ROOT).endsWith(".rpf")) ? false : true;
    }

    public long slotPos(Entry e) {
        return this.base + 16 + (e.index * 16);
    }

    public RandomAccessFile handle() {
        return this.raf;
    }

    public File file() {
        return this.file;
    }

    private void load() throws IOException {
        byte[] h = new byte[16];
        this.raf.seek(this.base);
        this.raf.readFully(h);
        if (u32(h, 0) != 1380992567) {
            throw new IOException(this.label + ": not an RPF7 archive");
        }
        this.count = u32(h, 4);
        this.namesLen = u32(h, 8);
        this.enc = u32(h, 12);
        if (this.enc != 1313165391) {
            throw new EncryptedException(this.label, this.enc);
        }
        if (this.count > 0 && this.count <= 2000000 && this.namesLen >= 0 && this.namesLen <= 67108864) {
            this.toc = new byte[this.count * 16];
            this.names = new byte[this.namesLen];
            this.raf.readFully(this.toc);
            this.raf.readFully(this.names);
            for (int i = 0; i < this.count; i++) {
                Entry e = new Entry();
                e.index = i;
                int o = i * 16;
                int x = u32(this.toc, o + 4);
                if (x == DIR_IDENT) {
                    e.dir = true;
                    e.name = nameAt(u32(this.toc, o));
                    e.childIndex = u32(this.toc, o + 8);
                    e.childCount = u32(this.toc, o + 12);
                } else {
                    long b = u64(this.toc, o);
                    e.name = nameAt((int) (65535 & b));
                    e.sizeField = (b >>> 16) & 16777215;
                    long off = (b >>> 40) & 16777215;
                    e.resource = (Integer.MIN_VALUE & x) != 0;
                    if (e.resource) {
                        e.offsetBlocks = 8388607 & off;
                        e.sysFlags = u32(this.toc, o + 8);
                        e.gfxFlags = u32(this.toc, o + 12);
                    } else {
                        e.offsetBlocks = off;
                        e.uncompressed = u32(this.toc, o + 8);
                        e.encFlag = u32(this.toc, o + 12);
                    }
                }
                this.entries.add(e);
            }
            Entry root = this.entries.get(0);
            if (!root.dir) {
                throw new IOException(this.file.getName() + ": RPF root is not a folder");
            }
            root.path = "";
            link(root, 0);
            return;
        }
        throw new IOException(this.file.getName() + ": invalid RPF header");
    }

    private void link(Entry d, int depth) throws IOException {
        if (depth > 64) {
            throw new IOException("RPF: cyclic folder structure");
        }
        if (d.childIndex < 0 || d.childIndex + d.childCount > this.count) {
            throw new IOException("RPF: invalid child index");
        }
        for (int i = d.childIndex; i < d.childIndex + d.childCount; i++) {
            Entry c = this.entries.get(i);
            c.parent = d;
            c.path = d.path.isEmpty() ? c.name : d.path + "/" + c.name;
            d.children.add(c);
            if (c.dir) {
                link(c, depth + 1);
            }
        }
    }

    private String nameAt(int off) throws IOException {
        if (off < 0 || off >= this.names.length) {
            throw new IOException("RPF: name outside the name table");
        }
        int e = off;
        while (e < this.names.length && this.names[e] != 0) {
            e++;
        }
        return new String(this.names, off, e - off, StandardCharsets.US_ASCII);
    }

    public Entry find(String path) {
        String p = path.replace('\\', '/').toLowerCase(Locale.ROOT);
        while (p.startsWith("/")) {
            p = p.substring(1);
        }
        for (Entry e : this.entries) {
            if (e.path != null && e.path.toLowerCase(Locale.ROOT).equals(p)) {
                return e;
            }
        }
        return null;
    }

    public Entry child(Entry dir, String name) {
        for (Entry c : dir.children) {
            if (c.name.equalsIgnoreCase(name)) {
                return c;
            }
        }
        return null;
    }

    public Entry root() {
        return this.entries.get(0);
    }

    public long storedLength(Entry e) throws IOException {
        if (!e.resource) {
            return e.sizeField == 0 ? e.uncompressed & 4294967295L : e.sizeField;
        }
        if (e.sizeField == 16777215) {
            byte[] b = new byte[16];
            this.raf.seek(this.base + (e.offsetBlocks * 512));
            this.raf.readFully(b);
            return (b[7] & 255) | ((b[14] & 255) << 8) | ((b[5] & 255) << 16) | ((255 & b[2]) << 24);
        }
        return e.sizeField;
    }

    public byte[] readStored(Entry e) throws IOException {
        long n = storedLength(e);
        if (n > 536870912) {
            throw new IOException(e.path + ": too large");
        }
        byte[] b = new byte[(int) n];
        this.raf.seek(this.base + (e.offsetBlocks * 512));
        this.raf.readFully(b);
        return b;
    }

    public byte[] read(Entry e) throws IOException {
        if (e.dir) {
            throw new IOException(e.path + " is a folder");
        }
        byte[] s = readStored(e);
        if (e.resource) {
            return s;
        }
        if (e.encFlag != 0) {
            throw new IOException(e.path + ": encrypted file inside archive");
        }
        if (e.sizeField == 0) {
            return s;
        }
        Inflater inf = new Inflater(true);
        try {
            try {
                inf.setInput(s);
                byte[] out = new byte[Math.max(e.uncompressed, 0)];
                int n = 0;
                while (n < out.length && !inf.finished()) {
                    int k = inf.inflate(out, n, out.length - n);
                    if (k == 0 && (inf.needsInput() || inf.needsDictionary())) {
                        break;
                    }
                    n += k;
                }
                if (n != out.length) {
                    throw new IOException(e.path + ": incomplete decompression");
                }
                return out;
            } catch (DataFormatException e2) {
                throw new IOException(e.path + ": invalid compressed data");
            }
        } finally {
            inf.end();
        }
    }

    public void replace(Entry e, byte[] data) throws IOException {
        if (e.dir || e.resource) {
            throw new IOException(e.path + ": only binary files can be replaced");
        }
        if (this.base != 0) {
            throw new IOException(e.path + ": nested archives are patched by Replacer");
        }
        long end = this.raf.length();
        long blk = ((end + 512) - 1) / 512;
        if (blk <= 16777215) {
            byte[] padded = new byte[(int) ((((data.length + 512) - 1) / 512) * 512)];
            System.arraycopy(data, 0, padded, 0, data.length);
            this.raf.seek(512 * blk);
            this.raf.write(padded);
            e.offsetBlocks = blk;
            e.sizeField = 0L;
            e.uncompressed = data.length;
            e.encFlag = 0;
            int o = e.index * 16;
            long nameOff = u64(this.toc, o) & 65535;
            put64(this.toc, o, 0 | nameOff | (blk << 40));
            put32(this.toc, o + 8, data.length);
            put32(this.toc, o + 12, 0);
            this.raf.seek(o + 16);
            this.raf.write(this.toc, o, 16);
            this.raf.getFD().sync();
            return;
        }
        throw new IOException(this.file.getName() + ": archive too large to add another file");
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.ownsRaf) {
            this.raf.close();
        }
    }

    /* JADX WARN: Incorrect condition in loop: B:39:0x00d6 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void rebuild(File dst, Map<String, String> renames) throws IOException {
        Throwable th;
        Map<Entry, int[]> range;
        Map<String, Integer> nameOff;
        long headerLen;
        byte[] buf;
        List<Entry> order;
        File tmp;
        long len;
        Rpf7 rpf7 = this;
        List<Entry> order2 = new ArrayList<>();
        final Map<Entry, String> newName = new HashMap<>();
        for (Entry e : rpf7.entries) {
            String r = renames == null ? null : renames.get(e.path);
            newName.put(e, r != null ? r : e.name);
        }
        Entry root = root();
        order2.add(root);
        Map<Entry, int[]> range2 = new HashMap<>();
        for (int qi = 0; qi < order2.size(); qi++) {
            Entry d = order2.get(qi);
            if (d.dir) {
                List<Entry> kids = new ArrayList<>(d.children);
                Collections.sort(kids, new Comparator<Entry>() { // from class: com.thegwchr.fuzzy.mods.Rpf7.1
                    @Override // java.util.Comparator
                    public int compare(Entry a, Entry b) {
                        return ((String) newName.get(a)).toLowerCase(Locale.ROOT).compareTo(((String) newName.get(b)).toLowerCase(Locale.ROOT));
                    }
                });
                range2.put(d, new int[]{order2.size(), kids.size()});
                order2.addAll(kids);
            }
        }
        ByteArrayOutputStream nm = new ByteArrayOutputStream();
        Map<String, Integer> nameOff2 = new HashMap<>();
        int[] offs = new int[order2.size()];
        int i = 0;
        while (i < order2.size()) {
            String n = i == 0 ? "" : newName.get(order2.get(i));
            Integer at = nameOff2.get(n);
            if (at == null) {
                at = Integer.valueOf(nm.size());
                nameOff2.put(n, at);
                byte[] b = n.getBytes(StandardCharsets.US_ASCII);
                nm.write(b, 0, b.length);
                nm.write(0);
            }
            offs[i] = at.intValue();
            i++;
        }
        while (i % 16 != 0) {
            nm.write(0);
        }
        byte[] nb = nm.toByteArray();
        if (nb.length > 65535) {
            throw new IOException("RPF: too many names to rebuild");
        }
        long headerLen2 = (order2.size() * 16) + 16 + nb.length;
        long dataBlk = ((headerLen2 + 512) - 1) / 512;
        byte[] ntoc = new byte[order2.size() * 16];
        File tmp2 = new File(dst.getPath() + ".tmp");
        RandomAccessFile out = new RandomAccessFile(tmp2, "rw");
        try {
            out.setLength(0L);
            long blk = dataBlk;
            byte[] buf2 = new byte[Archive.FORMAT_CPIO];
            int i2 = 0;
            while (i2 < order2.size()) {
                try {
                    Entry e2 = order2.get(i2);
                    int o = i2 * 16;
                    ByteArrayOutputStream nm2 = nm;
                    try {
                        if (e2.dir) {
                            try {
                                int[] r2 = range2.get(e2);
                                range = range2;
                                try {
                                    put32(ntoc, o, offs[i2]);
                                    nameOff = nameOff2;
                                    try {
                                        put32(ntoc, o + 4, DIR_IDENT);
                                        headerLen = headerLen2;
                                        try {
                                            put32(ntoc, o + 8, r2[0]);
                                            put32(ntoc, o + 12, r2[1]);
                                            buf = buf2;
                                            order = order2;
                                            tmp = tmp2;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            try {
                                                out.close();
                                                throw th;
                                            } catch (Throwable th3) {
                                                th.addSuppressed(th3);
                                                throw th;
                                            }
                                        }
                                    } catch (Throwable th4) {
                                        th = th4;
                                    }
                                } catch (Throwable th5) {
                                    th = th5;
                                }
                            } catch (Throwable th6) {
                                th = th6;
                            }
                        } else {
                            range = range2;
                            nameOff = nameOff2;
                            headerLen = headerLen2;
                            try {
                                len = rpf7.storedLength(e2);
                                order = order2;
                                tmp = tmp2;
                            } catch (Throwable th7) {
                                th = th7;
                            }
                            try {
                                rpf7.raf.seek(rpf7.base + (e2.offsetBlocks * 512));
                                out.seek(blk * 512);
                                long left = len;
                                while (left > 0) {
                                    int k = (int) Math.min(buf2.length, left);
                                    rpf7.raf.readFully(buf2, 0, k);
                                    out.write(buf2, 0, k);
                                    left -= k;
                                }
                                long padTo = (((len + 512) - 1) / 512) * 512;
                                for (long p = len; p < padTo; p++) {
                                    out.write(0);
                                }
                                if (blk > 8388607) {
                                    throw new IOException("RPF: result too large");
                                }
                                long off = e2.resource ? blk | 8388608 : blk;
                                buf = buf2;
                                long left2 = e2.sizeField;
                                put64(ntoc, o, (offs[i2] & 65535) | ((left2 & 16777215) << 16) | (off << 40));
                                if (e2.resource) {
                                    put32(ntoc, o + 8, e2.sysFlags);
                                    put32(ntoc, o + 12, e2.gfxFlags);
                                } else {
                                    put32(ntoc, o + 8, e2.uncompressed);
                                    put32(ntoc, o + 12, e2.encFlag);
                                }
                                blk += Math.max(1L, padTo / 512);
                            } catch (Throwable th8) {
                                th = th8;
                                out.close();
                                throw th;
                            }
                        }
                        i2++;
                        rpf7 = this;
                        nm = nm2;
                        range2 = range;
                        nameOff2 = nameOff;
                        headerLen2 = headerLen;
                        order2 = order;
                        tmp2 = tmp;
                        buf2 = buf;
                    } catch (Throwable th9) {
                        th = th9;
                    }
                } catch (Throwable th10) {
                    th = th10;
                }
            }
            List<Entry> order3 = order2;
            File tmp3 = tmp2;
            try {
                byte[] h = new byte[16];
                put32(h, 0, 1380992567);
                put32(h, 4, order3.size());
                try {
                    put32(h, 8, nb.length);
                    put32(h, 12, 1313165391);
                    out.seek(0L);
                    out.write(h);
                    out.write(ntoc);
                    out.write(nb);
                    out.getFD().sync();
                    out.close();
                    if (dst.exists() && !dst.delete()) {
                        throw new IOException("cannot overwrite " + dst);
                    }
                    if (!tmp3.renameTo(dst)) {
                        throw new IOException("cannot rename " + tmp3);
                    }
                } catch (Throwable th11) {
                    th = th11;
                    out.close();
                    throw th;
                }
            } catch (Throwable th12) {
                th = th12;
            }
        } catch (Throwable th13) {
            th = th13;
        }
    }

    static int u32(byte[] b, int o) {
        return (b[o] & 255) | ((b[o + 1] & 255) << 8) | ((b[o + 2] & 255) << 16) | ((b[o + 3] & 255) << 24);
    }

    static long u64(byte[] b, int o) {
        return (u32(b, o) & 4294967295L) | (u32(b, o + 4) << 32);
    }

    static void put32(byte[] b, int o, int v) {
        b[o] = (byte) v;
        b[o + 1] = (byte) (v >> 8);
        b[o + 2] = (byte) (v >> 16);
        b[o + 3] = (byte) (v >> 24);
    }

    static void put64(byte[] b, int o, long v) {
        put32(b, o, (int) v);
        put32(b, o + 4, (int) (v >>> 32));
    }
}
