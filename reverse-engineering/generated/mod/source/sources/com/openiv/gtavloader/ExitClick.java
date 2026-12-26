package com.openiv.gtavloader;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Process;
import android.view.View;
import com.thegwchr.fuzzy.NSHistory;

/* loaded from: classes2.dex */
public final class ExitClick implements View.OnClickListener {
    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Context context = view.getContext();
        NSHistory.exit(context);
        try {
            context.stopService(new Intent(context, (Class<?>) NSMenuService.class));
        } catch (Exception unused) {
        }
        try {
            if (context instanceof Activity) {
                ((Activity) context).finishAndRemoveTask();
            }
        } catch (Exception unused2) {
        }
        Process.killProcess(Process.myPid());
        System.exit(0);
    }
}
