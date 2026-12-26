package com.thegwchr.fuzzy;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import java.util.ArrayList;

/* loaded from: classes.dex */
final class NSDriverCatalog {
    static boolean allowed(int i, int i2) {
        if (i > 0) {
            return i2 >= 7 ? i != 1 : i != 2 || i2 == 1 || i2 == 5;
        }
        return false;
    }

    static String asset(int i) {
        return i == 0 ? "Turnip_v26.0.0_R4.zip" : i == 1 ? "Turnip_v26.0.0_R4_Gmem.zip" : i == 2 ? "Turnip_v26.0.0_R4_Sysmem.zip" : i == 3 ? "Turnip_v25.3.0_R9.zip" : i == 4 ? "Turnip_v25.3.0_R5_Auto.zip" : i == 5 ? "Turnip_v25.3.0_R4_Gmem.zip" : i == 6 ? "turnip_v24.3.0_R9v2.zip" : i == 7 ? "Qualcomm_837_adpkg.zip" : i == 8 ? "Qualcomm_840_adpkg.zip" : "";
    }

    static void choose(LauncherActivity launcherActivity, String str) {
        NSAutoGpu.prefs(launcherActivity).edit().putString("vulkanDriver", str).commit();
    }

    static String ensure(Context context, int i) {
        String folder = folder(i);
        return VulkanDrivers.nsHasPack(context, folder) ? folder : NSAutoGpu.download(context, i);
    }

    static String folder(int i) {
        return "ns_catalog_".concat(String.valueOf(i));
    }

    static int group(String str) {
        if (str == null || Build.VERSION.SDK_INT < 28) {
            return 0;
        }
        if (str.matches("(?i).*Adreno[^0-9]*(618|619|620|630|640|642|643|650|660)([^0-9].*|$)")) {
            return 1;
        }
        if (str.matches("(?i).*Adreno[^0-9]*(710|720)([^0-9].*|$)")) {
            return 2;
        }
        return str.matches("(?i).*Adreno[^0-9]*(730|732|735|740|750)([^0-9].*|$)") ? 3 : 0;
    }

    static String name(int i) {
        return i == 0 ? "Turnip 26.0 R4" : i == 1 ? "Turnip 26.0 R4 GMEM" : i == 2 ? "Turnip 26.0 R4 SYSMEM" : i == 3 ? "Turnip 25.3 R9" : i == 4 ? "Turnip 25.3 R5" : i == 5 ? "Turnip 25.3 R4 GMEM" : i == 6 ? "Turnip 24.3 R9v2 (Legacy)" : i == 7 ? "Qualcomm 837 (A7xx experimental)" : i == 8 ? "Qualcomm 840 (A7xx experimental)" : "";
    }

    static int recommend(String str) {
        int group = group(str);
        if (group != 0) {
            return group == 2 ? 1 : 0;
        }
        return -1;
    }

    static void show(LauncherActivity launcherActivity, String str) {
        int group = group(str);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList.add("System Driver (Default)");
        arrayList2.add(-2);
        for (int i = 0; i < 9; i++) {
            if (allowed(group, i)) {
                StringBuilder sb = new StringBuilder();
                sb.append(name(i));
                sb.append("  /  ");
                sb.append(size(i));
                sb.append(VulkanDrivers.nsHasPack(launcherActivity, folder(i)) ? "  [Installed]" : "  [Download]");
                arrayList.add(sb.toString());
                arrayList2.add(Integer.valueOf(i));
            }
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(launcherActivity);
        if (str == null) {
            str = "Unknown GPU";
        }
        builder.setTitle("GPU DRIVER CATALOG - ".concat(str).concat(" / Vulkan ").concat(VulkanDrivers.systemVersion(launcherActivity)));
        builder.setItems((CharSequence[]) arrayList.toArray(new CharSequence[arrayList.size()]), new NSCatalogSelect(launcherActivity, arrayList2));
        builder.setNegativeButton("Back", (DialogInterface.OnClickListener) null);
        builder.show();
    }

    static String size(int i) {
        return (i == 0 || i == 1 || i == 2) ? "3.44 MB" : i == 3 ? "2.62 MB" : (i == 4 || i == 5) ? "2.53 MB" : i == 6 ? "Legacy ZIP" : i == 7 ? "12.72 MB" : i == 8 ? "ZIP" : "";
    }

    static String tag(int i) {
        return (i == 0 || i == 1 || i == 2) ? "v26.0.0-rc04" : i == 3 ? "v25.3.0-rc.09" : i == 4 ? "v25.3.0-rc.05" : i == 5 ? "v25.3.0-rc.04" : i == 6 ? "v24.3.0_r9" : i == 7 ? "v837" : i == 8 ? "v840" : "";
    }
}
