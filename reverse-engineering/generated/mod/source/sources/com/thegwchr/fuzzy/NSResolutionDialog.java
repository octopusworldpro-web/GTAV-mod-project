package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.EditText;

/* loaded from: classes.dex */
final class NSResolutionDialog implements View.OnClickListener, DialogInterface.OnClickListener {
    private Activity activity;
    private EditText edit;
    private SharedPreferences prefs;

    NSResolutionDialog(Activity activity, SharedPreferences sharedPreferences) {
        this.activity = activity;
        this.prefs = sharedPreferences;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i) {
        EditText editText = this.edit;
        new NSResolutionSave(editText, this.prefs).onClick(editText);
        editText.clearFocus();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Activity activity = this.activity;
        EditText editText = new EditText(activity);
        editText.setSingleLine(true);
        editText.setHint("e.g. 1280x720");
        editText.setText(this.prefs.getString("ns_custom_res", "1280x720"));
        NSDialogStyle.edit(editText);
        this.edit = editText;
        AlertDialog.Builder builder = NSDialogStyle.builder(activity);
        builder.setTitle(NSLauncherID.l("Custom Resolution"));
        builder.setMessage(NSLauncherID.l("Width x height. Select CUSTOM under Resolution after saving."));
        builder.setView(editText);
        builder.setPositiveButton(NSLauncherID.l("SAVE"), this);
        builder.setNegativeButton(NSLauncherID.l("CANCEL"), (DialogInterface.OnClickListener) null);
        NSDialogStyle.show(builder);
    }
}
