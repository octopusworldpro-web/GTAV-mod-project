package com.thegwchr.fuzzy;

import android.content.Context;
import android.view.View;

/* loaded from: classes.dex */
final class NSAutoResetClick implements View.OnClickListener {
    private Context ctx;

    NSAutoResetClick(Context context) {
        this.ctx = context;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Context context = this.ctx;
        NSAutoGpu.marker(context).delete();
        NSBanner.show(context, "Auto Driver retry enabled. Select Auto and launch again.", 1);
    }
}
