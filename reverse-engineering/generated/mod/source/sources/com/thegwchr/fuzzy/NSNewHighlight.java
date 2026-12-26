package com.thegwchr.fuzzy;

import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;

/* loaded from: classes6.dex */
public final class NSNewHighlight {
    public static CharSequence color(String str) {
        if (!str.endsWith("  [NEW]")) {
            return str;
        }
        SpannableString spannableString = new SpannableString(str);
        int length = str.length();
        spannableString.setSpan(new ForegroundColorSpan(-8919669), length - 5, length, 33);
        return spannableString;
    }
}
