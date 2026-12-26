package com.openiv.gtavloader;

import android.content.Intent;
import android.net.Uri;
import android.view.View;

/* loaded from: classes2.dex */
public final class YtClick implements View.OnClickListener {
    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("https://www.youtube.com/ngasalstudio"));
            intent.addFlags(268435456);
            view.getContext().startActivity(intent);
        } catch (Exception unused) {
        }
    }
}
