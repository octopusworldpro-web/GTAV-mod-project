package com.thegwchr.fuzzy;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import com.thegwchr.fuzzy.GtaFrontend;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes.dex */
public final class NSLanguage implements View.OnClickListener {
    public static GtaFrontend.Row addRow(Context context, LinearLayout linearLayout) {
        linearLayout.addView(GtaFrontend.sectionHeader(context, NSLauncherID.l("GAME LANGUAGE")));
        GtaFrontend.Row row = new GtaFrontend.Row(context, NSLauncherID.l("IN-GAME LANGUAGE"));
        refreshRow(row);
        row.setOnClickListener(new NSLanguage());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = GtaFrontend.dp(context, 2.0f);
        linearLayout.addView(row, layoutParams);
        return row;
    }

    private static File archive(File file) {
        return new File(file, "ns_indonesia.rpf");
    }

    public static String flag(File file) {
        try {
            return marker(file).isFile() ? valid(archive(file)) ? "1" : "0" : "0";
        } catch (Exception e) {
            return "0";
        }
    }

    private static void importAsset(Context context, File file) {
        InputStream open = context.getAssets().open("savedata/ns_indonesia.rpf");
        try {
            LaunchProfiles.install(open, file);
            open.close();
        } catch (Throwable th) {
            try {
                open.close();
            } catch (Exception e) {
            }
            throw th;
        }
    }

    private static File marker(File file) {
        return new File(file, "ns_indonesia.enabled");
    }

    private static void refreshRow(GtaFrontend.Row row) {
        String l = NSLauncherID.l("<  ENGLISH  >");
        try {
            if ("1".equals(flag(GameFolders.user(row.getContext())))) {
                l = "<  INDONESIA  >";
            }
        } catch (Exception e) {
        }
        row.value.setText(l);
    }

    private static boolean valid(File file) {
        return file.isFile() && file.canRead() && file.length() == 7157760;
    }

    /* JADX WARN: Code restructure failed: missing block: B:8:0x0030, code lost:
    
        if (valid(r4) != false) goto L9;
     */
    @Override // android.view.View.OnClickListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void onClick(View view) {
        String l;
        File user;
        boolean z;
        File marker;
        GtaFrontend.Row row = (GtaFrontend.Row) view;
        Context context = row.getContext();
        try {
            user = GameFolders.user(context);
            z = !"1".equals(flag(user));
            marker = marker(user);
        } catch (Exception e) {
            Log.e("NSLanguage", "Language setting failed", e);
            l = NSLauncherID.l("Language setting failed. Check storage.");
        }
        if (z) {
            user.mkdirs();
            File archive = archive(user);
            if (!valid(archive)) {
                importAsset(context, archive);
            }
            marker.createNewFile();
            if (marker.isFile()) {
                l = NSLauncherID.l("Indonesian language enabled. Applies on next Play.");
                refreshRow(row);
                NSBanner.show(context, l, 1);
                return;
            }
        } else {
            marker.delete();
            if (!marker.exists()) {
                l = NSLauncherID.l("Default language enabled. Indonesian file retained.");
                refreshRow(row);
                NSBanner.show(context, l, 1);
                return;
            }
        }
        throw new IOException(NSLauncherID.l("Language configuration failed"));
    }
}
