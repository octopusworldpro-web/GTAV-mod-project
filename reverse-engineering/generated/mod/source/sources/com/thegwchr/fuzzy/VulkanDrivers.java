package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import me.zhanghai.android.libarchive.Archive;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class VulkanDrivers {
    private static final String[] HOOKS = {"libhook_impl.so", "libmain_hook.so", "libfile_redirect_hook.so", "libgsl_alloc_hook.so"};
    static final String PREF = "vulkanDriver";

    static final class Driver {
        final String folder;
        final String library;
        final String name;
        final String version;

        Driver(String str, String str2, String str3, String str4) {
            this.folder = str;
            this.name = str2;
            this.version = str3;
            this.library = str4;
        }

        String label() {
            String str = this.folder;
            if (str.startsWith("ns_catalog_")) {
                try {
                    return NSDriverCatalog.name(Integer.parseInt(str.substring(11)));
                } catch (Exception e) {
                }
            }
            if (this.version.isEmpty()) {
                return this.name;
            }
            return this.name + " " + this.version;
        }
    }

    private VulkanDrivers() {
    }

    private static void copy(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[Archive.FORMAT_CPIO];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return;
            } else {
                outputStream.write(bArr, 0, read);
            }
        }
    }

    private static void deleteTree(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                deleteTree(file2);
            }
        }
        file.delete();
    }

    static String environment(Context context, String str) throws IOException {
        File file;
        Driver read;
        String resolve = NSAutoGpu.resolve(context, str);
        if (resolve == null || resolve.isEmpty() || (read = read((file = new File(root(context), resolve)))) == null) {
            return null;
        }
        File file2 = new File(context.getFilesDir(), "adrenotools/hooks");
        File file3 = new File(context.getFilesDir(), "adrenotools/tmp");
        extractHooks(context, file2);
        file3.mkdirs();
        return file.getAbsolutePath() + "|" + read.library + "|" + file2.getAbsolutePath() + "|" + file3.getAbsolutePath();
    }

    private static void extractHooks(Context context, File file) throws IOException {
        String str = context.getApplicationInfo().sourceDir;
        String l = Long.toString(new File(str).lastModified());
        File file2 = new File(file, ".apk");
        if (file2.isFile() && l.equals(new String(readAll(new FileInputStream(file2)), "UTF-8"))) {
            return;
        }
        deleteTree(file);
        if (!file.mkdirs()) {
            throw new IOException("cannot create " + file);
        }
        ZipFile zipFile = new ZipFile(str);
        try {
            for (String str2 : HOOKS) {
                ZipEntry entry = zipFile.getEntry("lib/arm64-v8a/" + str2);
                if (entry == null) {
                    throw new IOException("the APK has no " + str2);
                }
                InputStream inputStream = zipFile.getInputStream(entry);
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(new File(file, str2));
                    try {
                        copy(inputStream, fileOutputStream);
                        fileOutputStream.close();
                        if (inputStream != null) {
                            inputStream.close();
                        }
                    } finally {
                    }
                } finally {
                }
            }
            zipFile.close();
            FileOutputStream fileOutputStream2 = new FileOutputStream(file2);
            try {
                fileOutputStream2.write(l.getBytes("UTF-8"));
                fileOutputStream2.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream2.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            try {
                zipFile.close();
            } catch (Throwable th4) {
                th3.addSuppressed(th4);
            }
            throw th3;
        }
    }

    static Driver importPack(Context context, Uri uri) {
        return importPackNamed(context, uri, null);
    }

    static Driver importPackNamed(Context context, Uri uri, String str) throws IOException {
        File file = new File(context.getCacheDir(), "driver-import.zip");
        InputStream openInputStream = context.getContentResolver().openInputStream(uri);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                if (openInputStream == null) {
                    throw new IOException("cannot open " + uri);
                }
                copy(openInputStream, fileOutputStream);
                fileOutputStream.close();
                openInputStream.close();
                try {
                    ZipFile zipFile = new ZipFile(file);
                    try {
                        ZipEntry entry = zipFile.getEntry("meta.json");
                        if (entry == null) {
                            throw new IOException("no meta.json: not an AdrenoTools driver pack");
                        }
                        try {
                            JSONObject jSONObject = new JSONObject(new String(readAll(zipFile.getInputStream(entry)), "UTF-8"));
                            String optString = jSONObject.optString("libraryName", "");
                            if (optString.isEmpty() || zipFile.getEntry(optString) == null) {
                                throw new IOException("the pack has no driver library (libraryName)");
                            }
                            String replaceAll = (jSONObject.optString("name", "driver") + "-" + jSONObject.optString("driverVersion", "")).replaceAll("[^A-Za-z0-9._-]+", "_");
                            if (str != null) {
                                replaceAll = str;
                            }
                            File file2 = new File(root(context), replaceAll);
                            deleteTree(file2);
                            if (!file2.mkdirs()) {
                                throw new IOException("cannot create " + file2);
                            }
                            Enumeration<? extends ZipEntry> entries = zipFile.entries();
                            while (entries.hasMoreElements()) {
                                ZipEntry nextElement = entries.nextElement();
                                if (!nextElement.isDirectory()) {
                                    String name = nextElement.getName();
                                    if (!name.contains("/") && !name.contains("\\") && !name.startsWith(".")) {
                                        InputStream inputStream = zipFile.getInputStream(nextElement);
                                        try {
                                            FileOutputStream fileOutputStream2 = new FileOutputStream(new File(file2, name));
                                            try {
                                                copy(inputStream, fileOutputStream2);
                                                fileOutputStream2.close();
                                                if (inputStream != null) {
                                                    inputStream.close();
                                                }
                                            } finally {
                                            }
                                        } finally {
                                        }
                                    }
                                }
                            }
                            Driver read = read(file2);
                            if (read == null) {
                                throw new IOException("the pack did not unpack");
                            }
                            zipFile.close();
                            return read;
                        } catch (JSONException e) {
                            throw new IOException("meta.json: " + e.getMessage());
                        }
                    } finally {
                    }
                } finally {
                    file.delete();
                }
            } finally {
            }
        } catch (Throwable th) {
            if (openInputStream != null) {
                try {
                    openInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    static List<Driver> installed(Context context) {
        ArrayList arrayList = new ArrayList();
        File[] listFiles = root(context).listFiles();
        if (listFiles != null) {
            Arrays.sort(listFiles);
            for (File file : listFiles) {
                Driver read = read(file);
                if (read != null) {
                    arrayList.add(read);
                }
            }
        }
        return arrayList;
    }

    static boolean nsHasPack(Context context, String str) {
        return (str == null || read(new File(root(context), str)) == null) ? false : true;
    }

    private static Driver read(File file) {
        try {
            JSONObject jSONObject = new JSONObject(new String(readAll(new FileInputStream(new File(file, "meta.json"))), "UTF-8"));
            String string = jSONObject.getString("libraryName");
            if (new File(file, string).isFile()) {
                return new Driver(file.getName(), jSONObject.optString("name", file.getName()), jSONObject.optString("driverVersion", ""), string);
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    private static byte[] readAll(InputStream inputStream) throws IOException {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            copy(inputStream, byteArrayOutputStream);
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            if (inputStream != null) {
                inputStream.close();
            }
            return byteArray;
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    static void remove(Context context, String str) {
        deleteTree(new File(root(context), str));
    }

    private static File root(Context context) {
        return new File(context.getFilesDir(), "drivers");
    }

    static boolean systemHas13(Context context) {
        return context.getPackageManager().hasSystemFeature("android.hardware.vulkan.version", 4206592);
    }

    static String systemVersion(Context context) {
        PackageManager packageManager = context.getPackageManager();
        for (int i = 3; i >= 0; i--) {
            if (packageManager.hasSystemFeature("android.hardware.vulkan.version", (i << 12) | 4194304)) {
                return "1." + i;
            }
        }
        return "none";
    }
}
