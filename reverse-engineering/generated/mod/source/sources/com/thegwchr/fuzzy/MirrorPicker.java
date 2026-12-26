package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.Dialog;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.thegwchr.fuzzy.GtaFrontend;
import com.thegwchr.fuzzy.Origins;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class MirrorPicker {
    private static final String KEY_PICKED = "picked";
    private static final String PREFS = "mirrors";

    private MirrorPicker() {
    }

    static void show(Activity activity, Runnable runnable) {
        show(activity, runnable, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String value(Origins.Mirror mirror) {
        int i = mirror.state;
        return i != 0 ? i != 1 ? i != 2 ? NSLauncherID.t(Tr.MIRROR_DOWN) : NSLauncherID.t(Tr.MIRROR_NO_FILES) : NSLauncherID.t(Tr.MIRROR_OLDER) : String.format(Locale.ROOT, "%d ms   •   %.1f MB/s", Integer.valueOf(mirror.pingMs), Double.valueOf(mirror.bytesPerSecond / 1048576.0d));
    }

    static void show(Activity activity, final Runnable runnable, boolean z) {
        final List<URL> candidates = Origins.candidates(activity);
        if (candidates.size() <= 1) {
            runnable.run();
            return;
        }
        final Handler handler = new Handler(Looper.getMainLooper());
        final SharedPreferences sharedPreferences = activity.getSharedPreferences(PREFS, 0);
        int dp = GtaFrontend.dp(activity, 44.0f);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp, GtaFrontend.dp(activity, 24.0f), dp, GtaFrontend.dp(activity, 16.0f));
        linearLayout.addView(GtaFrontend.title(activity, NSLauncherID.t(Tr.SELECT_MIRROR)));
        final TextView description = GtaFrontend.description(activity, NSLauncherID.t(Tr.TESTING_MIRRORS));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = GtaFrontend.dp(activity, 10.0f);
        linearLayout.addView(description, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        ScrollView scrollView = new ScrollView(activity);
        scrollView.addView(linearLayout2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = GtaFrontend.dp(activity, 10.0f);
        linearLayout.addView(scrollView, layoutParams2);
        int size = candidates.size();
        final GtaFrontend.Row[] rowArr = new GtaFrontend.Row[size];
        final int[] iArr = {-1};
        for (final int i = 0; i < size; i++) {
            GtaFrontend.Row row = new GtaFrontend.Row(activity, candidates.get(i).getHost());
            rowArr[i] = row;
            row.value.setText(NSLauncherID.t(Tr.TESTING_MIRRORS));
            rowArr[i].onSelect = new Runnable() { // from class: com.thegwchr.fuzzy.MirrorPicker.1
                @Override // java.lang.Runnable
                public void run() {
                    iArr[0] = i;
                }
            };
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            if (i > 0) {
                layoutParams3.topMargin = GtaFrontend.dp(activity, 2.0f);
            }
            linearLayout2.addView(rowArr[i], layoutParams3);
        }
        GtaFrontend.selectable(rowArr);
        LinearLayout pillBar = GtaFrontend.pillBar(activity);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = GtaFrontend.dp(activity, 12.0f);
        linearLayout.addView(pillBar, layoutParams4);
        final Dialog screen = GtaFrontend.screen(activity, linearLayout, -436207616);
        final boolean[] zArr = {false};
        final ArrayList arrayList = new ArrayList();
        Runnable[] runnableArr = {new Runnable() { // from class: com.thegwchr.fuzzy.MirrorPicker.2
            @Override // java.lang.Runnable
            public void run() {
                boolean[] zArr2 = zArr;
                if (zArr2[0]) {
                    return;
                }
                zArr2[0] = true;
                description.setText(NSLauncherID.t(Tr.TESTING_MIRRORS));
                for (GtaFrontend.Row row2 : rowArr) {
                    row2.value.setText(NSLauncherID.t(Tr.TESTING_MIRRORS));
                    row2.setEnabled(true);
                }
                final List list = candidates;
                final Handler handler2 = handler;
                final boolean[] zArr3 = zArr;
                final List list2 = arrayList;
                final GtaFrontend.Row[] rowArr2 = rowArr;
                final SharedPreferences sharedPreferences2 = sharedPreferences;
                final int[] iArr2 = iArr;
                final TextView textView = description;
                new Thread(new Runnable(this) { // from class: com.thegwchr.fuzzy.MirrorPicker.2.1
                    final /* synthetic */ AnonymousClass2 this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        final List<Origins.Mirror> probe = Origins.probe(list);
                        Handler handler3 = handler2;
                        final boolean[] zArr4 = zArr3;
                        final List list3 = list2;
                        final GtaFrontend.Row[] rowArr3 = rowArr2;
                        final SharedPreferences sharedPreferences3 = sharedPreferences2;
                        final int[] iArr3 = iArr2;
                        final TextView textView2 = textView;
                        handler3.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.MirrorPicker.2.1.1
                            final /* synthetic */ AnonymousClass1 this$1;

                            {
                                this.this$1 = this;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                zArr4[0] = false;
                                list3.clear();
                                list3.addAll(probe);
                                Origins.Mirror best = Origins.best(probe);
                                int i2 = 0;
                                while (true) {
                                    boolean z2 = true;
                                    if (i2 >= rowArr3.length) {
                                        break;
                                    }
                                    Origins.Mirror mirror = (Origins.Mirror) probe.get(i2);
                                    TextView textView3 = rowArr3[i2].label;
                                    StringBuilder sb = new StringBuilder();
                                    sb.append(mirror.host());
                                    sb.append(mirror == best ? "   ★ " + NSLauncherID.t(Tr.FASTEST) : "");
                                    textView3.setText(sb.toString());
                                    rowArr3[i2].value.setText(MirrorPicker.value(mirror));
                                    GtaFrontend.Row row3 = rowArr3[i2];
                                    if (mirror.state != 0) {
                                        z2 = false;
                                    }
                                    row3.setEnabled(z2);
                                    i2++;
                                }
                                int indexOf = (best == null || best.state != 0) ? -1 : probe.indexOf(best);
                                String string = sharedPreferences3.getString(MirrorPicker.KEY_PICKED, "");
                                boolean z3 = false;
                                for (int i3 = 0; i3 < probe.size(); i3++) {
                                    if (((Origins.Mirror) probe.get(i3)).state == 0 && ((Origins.Mirror) probe.get(i3)).url.toString().equals(string)) {
                                        indexOf = i3;
                                        z3 = true;
                                    }
                                }
                                iArr3[0] = indexOf;
                                int i4 = 0;
                                while (true) {
                                    GtaFrontend.Row[] rowArr4 = rowArr3;
                                    if (i4 >= rowArr4.length) {
                                        break;
                                    }
                                    rowArr4[i4].setSelectedRow(i4 == indexOf);
                                    i4++;
                                }
                                textView2.setText(indexOf < 0 ? NSLauncherID.t(Tr.NO_MIRROR) : z3 ? NSLauncherID.t(Tr.MIRROR_HINT_LAST) : NSLauncherID.t(Tr.MIRROR_HINT));
                            }
                        });
                    }
                }, "mirror-probe").start();
            }
        }};
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(activity, "X", NSLauncherID.t(Tr.TEST_AGAIN), runnableArr[0]));
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(activity, "B", NSLauncherID.t(Tr.BACK), new Runnable() { // from class: com.thegwchr.fuzzy.MirrorPicker.3
            @Override // java.lang.Runnable
            public void run() {
                screen.dismiss();
            }
        }));
        GtaFrontend.addPill(pillBar, GtaFrontend.pill(activity, "A", NSLauncherID.t(z ? Tr.DOWNLOAD : Tr.SELECT), new Runnable() { // from class: com.thegwchr.fuzzy.MirrorPicker.4
            @Override // java.lang.Runnable
            public void run() {
                int i2 = iArr[0];
                if (zArr[0] || i2 < 0 || i2 >= arrayList.size() || ((Origins.Mirror) arrayList.get(i2)).state != 0) {
                    return;
                }
                Origins.choose(((Origins.Mirror) arrayList.get(i2)).url);
                sharedPreferences.edit().putString(MirrorPicker.KEY_PICKED, ((Origins.Mirror) arrayList.get(i2)).url.toString()).apply();
                screen.dismiss();
                runnable.run();
            }
        }));
        pillBar.setGravity(8388629);
        screen.show();
        runnableArr[0].run();
    }
}
