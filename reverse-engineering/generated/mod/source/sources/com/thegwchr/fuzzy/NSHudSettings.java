package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.LinearLayout;
import com.thegwchr.fuzzy.GtaFrontend;

/* loaded from: classes.dex */
public final class NSHudSettings implements View.OnClickListener {
    private int id;

    public NSHudSettings(int i) {
        this.id = i;
    }

    public static void add(Context context, LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(GtaFrontend.sectionHeader(context, "SPEEDOMETER"));
        SharedPreferences pref = pref(context);
        GtaFrontend.Row row = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "DESAIN" : "DESIGN");
        row.value.setText(label(0, get(pref, 0)));
        row.setOnClickListener(new NSHudSettings(0));
        linearLayout2.addView(row, new LinearLayout.LayoutParams(-1, -2));
        GtaFrontend.Row row2 = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "SATUAN KECEPATAN" : "SPEED UNIT");
        row2.value.setText(label(1, get(pref, 1)));
        row2.setOnClickListener(new NSHudSettings(1));
        linearLayout2.addView(row2, new LinearLayout.LayoutParams(-1, -2));
        GtaFrontend.Row row3 = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "UKURAN" : "SIZE");
        row3.value.setText(label(2, get(pref, 2)));
        row3.setOnClickListener(new NSHudSettings(2));
        linearLayout2.addView(row3, new LinearLayout.LayoutParams(-1, -2));
        GtaFrontend.Row row4 = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "OPASITAS" : "OPACITY");
        row4.value.setText(label(3, get(pref, 3)));
        row4.setOnClickListener(new NSHudSettings(3));
        linearLayout2.addView(row4, new LinearLayout.LayoutParams(-1, -2));
        GtaFrontend.Row row5 = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "INDIKATOR GIGI" : "GEAR INDICATOR");
        row5.value.setText(label(4, get(pref, 4)));
        row5.setOnClickListener(new NSHudSettings(4));
        linearLayout2.addView(row5, new LinearLayout.LayoutParams(-1, -2));
        GtaFrontend.Row row6 = new GtaFrontend.Row(context, NSLauncherID.indonesian ? "INDIKATOR RPM" : "RPM INDICATOR");
        row6.value.setText(label(5, get(pref, 5)));
        row6.setOnClickListener(new NSHudSettings(5));
        linearLayout2.addView(row6, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(linearLayout2, 0);
    }

    private static int get(SharedPreferences sharedPreferences, int i) {
        if (i == 0) {
            return Math.max(Math.min(sharedPreferences.getInt("speedo_classic_blue_v30r3", 0), 5), 0);
        }
        if (i == 1) {
            return Math.max(Math.min(sharedPreferences.getBoolean("ns_mph", false) ? 1 : 0, 1), 0);
        }
        if (i == 2) {
            return Math.max(Math.min(sharedPreferences.getInt("ns_size", 1), 2), 0);
        }
        if (i == 3) {
            return Math.max(Math.min(sharedPreferences.getInt("ns_opacity", 100) / 10, 10), 0);
        }
        if (i == 4) {
            return Math.max(Math.min(sharedPreferences.getBoolean("ns_gear", true) ? 1 : 0, 1), 0);
        }
        if (i == 5) {
            return Math.max(Math.min(sharedPreferences.getBoolean("ns_rpm", true) ? 1 : 0, 1), 0);
        }
        return 0;
    }

    private static String label(int i, int i2) {
        if (i == 0) {
            if (i2 == 0) {
                return "< ORIGINAL / CLASSIC >";
            }
            if (i2 == 1) {
                return "< ORIGINAL / SPORT >";
            }
            if (i2 == 2) {
                return "< ORIGINAL / RACING >";
            }
            if (i2 == 3) {
                return "< DIGITAL / MINIMAL >";
            }
            if (i2 == 4) {
                return "< DIGITAL / SPORT >";
            }
            if (i2 == 5) {
                return "< DIGITAL / RACING >";
            }
        }
        if (i == 1) {
            if (i2 == 0) {
                return "< KM/H >";
            }
            if (i2 == 1) {
                return "< MPH >";
            }
        }
        if (i == 2) {
            if (i2 == 0) {
                return NSLauncherID.indonesian ? "< KECIL >" : "< SMALL >";
            }
            if (i2 == 1) {
                return NSLauncherID.indonesian ? "< SEDANG >" : "< MEDIUM >";
            }
            if (i2 == 2) {
                return NSLauncherID.indonesian ? "< BESAR >" : "< LARGE >";
            }
        }
        if (i == 3) {
            if (i2 == 0) {
                return "< 0% >";
            }
            if (i2 == 1) {
                return "< 10% >";
            }
            if (i2 == 2) {
                return "< 20% >";
            }
            if (i2 == 3) {
                return "< 30% >";
            }
            if (i2 == 4) {
                return "< 40% >";
            }
            if (i2 == 5) {
                return "< 50% >";
            }
            if (i2 == 6) {
                return "< 60% >";
            }
            if (i2 == 7) {
                return "< 70% >";
            }
            if (i2 == 8) {
                return "< 80% >";
            }
            if (i2 == 9) {
                return "< 90% >";
            }
            if (i2 == 10) {
                return "< 100% >";
            }
        }
        if (i == 4) {
            if (i2 == 0) {
                return "< OFF >";
            }
            if (i2 == 1) {
                return "< ON >";
            }
        }
        return i == 5 ? i2 == 0 ? "< OFF >" : i2 == 1 ? "< ON >" : "-" : "-";
    }

    private static SharedPreferences pref(Context context) {
        return context.getSharedPreferences("ns_speed_hud", 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v7, types: [boolean, int] */
    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        SharedPreferences pref = pref(view.getContext());
        int i = this.id;
        int i2 = get(pref, i);
        SharedPreferences.Editor edit = pref.edit();
        int i3 = i2 + 1;
        if (i == 0) {
            edit.putInt("speedo_classic_blue_v30r3", i3 % 6);
        } else if (i == 1) {
            edit.putBoolean("ns_mph", i3 % 2);
        } else if (i == 2) {
            edit.putInt("ns_size", i3 % 3);
        } else if (i == 3) {
            edit.putInt("ns_opacity", (i3 % 11) * 10);
        } else if (i == 4) {
            edit.putBoolean("ns_gear", i3 % 2);
        } else if (i == 5) {
            edit.putBoolean("ns_rpm", i3 % 2);
        }
        edit.apply();
        ((GtaFrontend.Row) view).value.setText(label(i, get(pref, i)));
    }
}
