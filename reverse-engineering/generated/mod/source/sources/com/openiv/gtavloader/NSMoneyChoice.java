package com.openiv.gtavloader;

import android.view.View;

/* loaded from: classes2.dex */
final class NSMoneyChoice implements View.OnLongClickListener {
    private NSMenuService service;

    NSMoneyChoice(NSMenuService nSMenuService) {
        this.service = nSMenuService;
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        this.service.nsMoneyMenu();
        return true;
    }
}
