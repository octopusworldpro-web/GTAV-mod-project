package com.thegwchr.fuzzy;

import android.database.Cursor;
import android.database.MatrixCursor;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsProvider;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Arrays;
import java.util.Locale;
import java.util.regex.Pattern;

/* loaded from: classes18.dex */
public final class NSDocumentsProvider extends DocumentsProvider {
    private static final String DIR = "vnd.android.document/directory";
    private static final String GAME = "ns/game";
    private static final String ROOT = "ns";
    private static final String SANDBOX = "ns/userdata/save_sandbox";
    private static final String USER = "ns/userdata";
    private static final String[] ROOT_COLS = {"root_id", "document_id", "title", "summary", "flags", "icon", "mime_types"};
    private static final String[] DOC_COLS = {"document_id", "_display_name", "mime_type", "flags", "_size", "last_modified"};
    private static final Pattern GAME_FILE = Pattern.compile("custom_(vehicles|skins)\\.txt", 2);
    private static final Pattern SAVE_FILE = Pattern.compile("SGTA5[0-9]{4}(\\.bak)?", 2);
    private static final Pattern USER_FILE = Pattern.compile("(SGTA5[0-9]{4}(\\.bak)?|ns_(story_|test_)?dlclist\\.xml|ns_gameconfig\\.xml|ns_indonesia\\.rpf|pc_settings\\.bin|settings\\.xml)", 2);

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    private static boolean dir(String str) {
        return ROOT.equals(str) || GAME.equals(str) || USER.equals(str) || SANDBOX.equals(str);
    }

    private static String parent(String str) {
        int lastIndexOf = str.lastIndexOf(47);
        return lastIndexOf < 0 ? "" : str.substring(0, lastIndexOf);
    }

    private static String name(String str) {
        return str.substring(str.lastIndexOf(47) + 1);
    }

    private static boolean permitted(String str, String str2) {
        return str2 != null && (!GAME.equals(str) ? !USER.equals(str) ? SANDBOX.equals(str) && SAVE_FILE.matcher(str2).matches() : USER_FILE.matcher(str2).matches() : !GAME_FILE.matcher(str2).matches());
    }

    private static FileNotFoundException bad() {
        return new FileNotFoundException("Not an exposed NS Trainer document");
    }

    private File folder(String str) throws FileNotFoundException {
        File file;
        if (GAME.equals(str)) {
            file = getContext().getExternalFilesDir("game");
        } else if (USER.equals(str)) {
            file = getContext().getExternalFilesDir("userdata");
        } else if (SANDBOX.equals(str)) {
            File file2 = new File(folder(USER), "save_sandbox");
            try {
                if (!file2.getCanonicalFile().equals(file2.getAbsoluteFile())) {
                    throw bad();
                }
                file = file2;
            } catch (IOException e) {
                throw bad();
            }
        } else {
            throw bad();
        }
        if (file != null) {
            return file;
        }
        throw bad();
    }

    private File resolve(String str) throws FileNotFoundException {
        if (str == null || dir(str)) {
            throw bad();
        }
        String parent = parent(str);
        String name = name(str);
        if (!permitted(parent, name)) {
            throw bad();
        }
        File folder = folder(parent);
        File file = new File(folder, name);
        try {
            File canonicalFile = file.getCanonicalFile();
            if (canonicalFile.equals(new File(folder.getCanonicalFile(), name)) && canonicalFile.getParentFile().equals(folder.getCanonicalFile())) {
                return file;
            }
            throw bad();
        } catch (IOException e) {
            throw bad();
        }
    }

    private static String mime(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        return lowerCase.endsWith(".txt") ? "text/plain" : lowerCase.endsWith(".xml") ? "text/xml" : "application/octet-stream";
    }

    private static void row(MatrixCursor matrixCursor, String[] strArr, String[] strArr2, Object[] objArr) {
        Object[] objArr2 = new Object[strArr.length];
        for (int i = 0; i < strArr.length; i++) {
            int i2 = 0;
            while (true) {
                if (i2 >= strArr2.length) {
                    break;
                }
                if (strArr[i].equals(strArr2[i2])) {
                    objArr2[i] = objArr[i2];
                    break;
                }
                i2++;
            }
        }
        matrixCursor.addRow(objArr2);
    }

    @Override // android.provider.DocumentsProvider
    public Cursor queryRoots(String[] strArr) {
        if (strArr == null) {
            strArr = ROOT_COLS;
        }
        MatrixCursor matrixCursor = new MatrixCursor(strArr);
        row(matrixCursor, strArr, ROOT_COLS, new Object[]{ROOT, ROOT, "NS Trainer Files", "Editable game files and saves", 17, 0, "*/*"});
        return matrixCursor;
    }

    private void add(MatrixCursor matrixCursor, String[] strArr, String str) throws FileNotFoundException {
        if (dir(str)) {
            row(matrixCursor, strArr, DOC_COLS, new Object[]{str, ROOT.equals(str) ? "NS Trainer Files" : name(str), DIR, Integer.valueOf(ROOT.equals(str) ? 0 : 8), null, null});
        } else {
            File resolve = resolve(str);
            if (!resolve.isFile()) {
                throw bad();
            }
            row(matrixCursor, strArr, DOC_COLS, new Object[]{str, resolve.getName(), mime(resolve.getName()), 2, Long.valueOf(resolve.length()), Long.valueOf(resolve.lastModified())});
        }
    }

    @Override // android.provider.DocumentsProvider
    public Cursor queryDocument(String str, String[] strArr) throws FileNotFoundException {
        if (strArr == null) {
            strArr = DOC_COLS;
        }
        MatrixCursor matrixCursor = new MatrixCursor(strArr);
        add(matrixCursor, strArr, str);
        return matrixCursor;
    }

    @Override // android.provider.DocumentsProvider
    public Cursor queryChildDocuments(String str, String[] strArr, String str2) throws FileNotFoundException {
        if (strArr == null) {
            strArr = DOC_COLS;
        }
        MatrixCursor matrixCursor = new MatrixCursor(strArr);
        if (ROOT.equals(str)) {
            add(matrixCursor, strArr, GAME);
            add(matrixCursor, strArr, USER);
            return matrixCursor;
        }
        File folder = folder(str);
        if (USER.equals(str)) {
            add(matrixCursor, strArr, SANDBOX);
        }
        String[] list = folder.list();
        if (list != null) {
            Arrays.sort(list, String.CASE_INSENSITIVE_ORDER);
            for (String str3 : list) {
                if (permitted(str, str3)) {
                    try {
                        add(matrixCursor, strArr, str + "/" + str3);
                    } catch (FileNotFoundException e) {
                    }
                }
            }
        }
        return matrixCursor;
    }

    @Override // android.provider.DocumentsProvider
    public boolean isChildDocument(String str, String str2) {
        if (str != null && str2 != null) {
            try {
                if (dir(str) && str2.startsWith(str + "/")) {
                    if (dir(str2)) {
                        return true;
                    }
                    resolve(str2);
                    return true;
                }
            } catch (FileNotFoundException e) {
            }
        }
        return false;
    }

    @Override // android.provider.DocumentsProvider
    public ParcelFileDescriptor openDocument(String str, String str2, CancellationSignal cancellationSignal) throws FileNotFoundException {
        File resolve = resolve(str);
        if (!resolve.isFile()) {
            throw bad();
        }
        if (Arrays.asList("r", "w", "wt", "wa", "rw", "rwt").contains(str2)) {
            return ParcelFileDescriptor.open(resolve, ParcelFileDescriptor.parseMode(str2));
        }
        throw bad();
    }

    @Override // android.provider.DocumentsProvider
    public String createDocument(String str, String str2, String str3) throws FileNotFoundException {
        if (!permitted(str, str3)) {
            throw bad();
        }
        String str4 = str + "/" + str3;
        File resolve = resolve(str4);
        try {
            File folder = folder(str);
            if (!folder.isDirectory() && !folder.mkdirs()) {
                throw bad();
            }
            if (resolve.createNewFile()) {
                return str4;
            }
            throw new FileNotFoundException("File already exists; open existing file to edit");
        } catch (IOException e) {
            throw new FileNotFoundException(e.getMessage());
        }
    }
}
