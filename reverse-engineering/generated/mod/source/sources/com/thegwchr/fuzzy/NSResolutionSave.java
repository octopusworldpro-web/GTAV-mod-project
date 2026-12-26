package com.thegwchr.fuzzy;

import android.content.SharedPreferences;
import android.view.View;
import android.widget.EditText;

/* loaded from: classes.dex */
final class NSResolutionSave implements View.OnClickListener {
    private EditText edit;
    private SharedPreferences prefs;

    NSResolutionSave(EditText editText, SharedPreferences sharedPreferences) {
        this.edit = editText;
        this.prefs = sharedPreferences;
    }

    public static String normalize(String str) {
        try {
            String[] split = str.trim().replace("X", "x").split("x");
            if (split.length != 2) {
                return null;
            }
            int parseInt = Integer.parseInt(split[0]);
            int parseInt2 = Integer.parseInt(split[1]);
            if (parseInt < 320 || parseInt2 < 180 || parseInt > 4096 || parseInt2 > 2160 || parseInt < parseInt2) {
                return null;
            }
            return (parseInt & (-2)) + "x" + (parseInt2 & (-2));
        } catch (Exception e) {
            return null;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        EditText editText = this.edit;
        String normalize = normalize(editText.getText().toString());
        if (normalize == null) {
            editText.setError("Enter landscape resolution: 320x180 to 4096x2160");
            return;
        }
        editText.setText(normalize);
        SharedPreferences.Editor edit = this.prefs.edit();
        edit.putString("ns_custom_res", normalize);
        edit.apply();
        NSBanner.show(editText.getContext(), "Saved. Select CUSTOM under Resolution.", 0);
    }
}
