package com.thegwchr.fuzzy;

import android.app.AlertDialog;
import android.view.View;

/* loaded from: classes6.dex */
public final class NSPopupCancel implements View.OnClickListener {
    private final AlertDialog dialog;

    public NSPopupCancel(AlertDialog alertDialog) {
        this.dialog = alertDialog;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        this.dialog.dismiss();
    }
}
