package com.thegwchr.fuzzy;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public final class NSSettingsOrder {
    private static void collect(ViewGroup viewGroup, List list, List list2) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (list.remove(childAt)) {
                list2.add(childAt);
            }
            if (childAt instanceof ViewGroup) {
                collect((ViewGroup) childAt, list, list2);
            }
        }
    }

    public static void graphics(View view) {
        view.setTag("ns_r4_graphics");
    }

    private static int index(LinearLayout linearLayout, String str) {
        int childCount = linearLayout.getChildCount();
        for (int i = 0; i < childCount; i++) {
            if (str.equals(linearLayout.getChildAt(i).getTag())) {
                return i;
            }
        }
        return -1;
    }

    public static void organize(Context context, LinearLayout linearLayout) {
        int index = index(linearLayout, "ns_r4_performance");
        int index2 = index(linearLayout, "ns_r4_graphics");
        int index3 = index(linearLayout, "ns_r4_population");
        if (index >= 0 && index <= index2 && index2 < index3) {
            int i = index3 - index2;
            for (int i2 = 0; i2 < i; i2++) {
                int i3 = index2 + i2;
                View childAt = linearLayout.getChildAt(i3);
                ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                linearLayout.removeViewAt(i3);
                linearLayout.addView(childAt, index + i2, layoutParams);
            }
        }
        if (linearLayout.getChildCount() >= 4) {
            for (int i4 = 0; i4 < 3; i4++) {
                View childAt2 = linearLayout.getChildAt(0);
                ViewGroup.LayoutParams layoutParams2 = childAt2.getLayoutParams();
                linearLayout.removeViewAt(0);
                linearLayout.addView(childAt2, layoutParams2);
            }
            View childAt3 = linearLayout.getChildAt(0);
            ViewGroup.LayoutParams layoutParams3 = childAt3.getLayoutParams();
            linearLayout.removeViewAt(0);
            linearLayout.addView(GtaFrontend.sectionHeader(context, NSLauncherID.l("GAME DATA")), 0);
            linearLayout.addView(childAt3, 1, layoutParams3);
        }
    }

    public static void performance(View view) {
        view.setTag("ns_r4_performance");
    }

    public static void placeReset(List list, LinearLayout linearLayout) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            View view = (View) list.get(i);
            if ("ns_r4_reset".equals(view.getTag())) {
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                ViewParent parent = view.getParent();
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(view);
                }
                linearLayout.addView(view, layoutParams);
                list.remove(i);
                list.add(view);
                return;
            }
        }
    }

    public static void population(Context context, LinearLayout linearLayout) {
        TextView sectionHeader = GtaFrontend.sectionHeader(context, NSLauncherID.l("POPULATION"));
        sectionHeader.setTag("ns_r4_population");
        linearLayout.addView(sectionHeader);
    }

    public static void reorderRows(ViewGroup viewGroup, List list) {
        ArrayList arrayList = new ArrayList(list);
        list.clear();
        collect(viewGroup, arrayList, list);
        list.addAll(arrayList);
    }
}
