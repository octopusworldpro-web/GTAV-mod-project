package com.thegwchr.fuzzy;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.text.Editable;
import android.text.SpannableString;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import com.thegwchr.fuzzy.Achievements;
import com.thegwchr.fuzzy.GtaFrontend;
import com.thegwchr.fuzzy.GwscClient;
import com.thegwchr.fuzzy.GwscEvents;
import java.text.DateFormat;
import java.text.NumberFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class SocialOverlay {
    private static final int BAR = -232578269;
    private static final int CARD = -14013910;
    private static final int CARD_HI = -12961222;
    private static final int DIM = -6513508;
    private static final int FILTER_ALL = 0;
    private static final int FILTER_OFFLINE = 2;
    private static final int FILTER_ONLINE = 1;
    private static final int GOLD = -1523638;
    private static final int GREEN = -12660882;
    private static final int LEFT = -232841441;
    static final int PAGE_ADD_FRIEND = 1;
    static final int PAGE_FRIENDS = 0;
    static final int PAGE_PROFILE = 2;
    static final int PAGE_STORE = 5;
    private static final int PANEL = -233301992;
    private static final int TAB_ACHIEVEMENTS = 2;
    private static final int TAB_FRIENDS = 0;
    private static final int TAB_MESSAGES = 1;
    private static final int TAB_SETTINGS = 4;
    private static final int TAB_STORE = 3;
    private static final int TEXT = -1;
    static String joiningName = "";
    static int openConversation;
    private final Activity activity;
    private EditText addField;
    private LinearLayout chipRow;
    private EditText composer;
    private View composerRow;
    private final FrameLayout content;
    private LinearLayout conversationList;
    private JSONArray conversations;
    private final Dialog dialog;
    private final GwscEvents.Listener events;
    private int filter;
    private LinearLayout friendList;
    private JSONObject friendsResult;
    private LinearLayout groupForm;
    private final GwscClient gwsc;
    private String myAvatar;
    private final SharedPreferences prefs;
    private LinearLayout profilePane;
    private String query;
    private int selected;
    private TextView storeBank;
    private LinearLayout storeCards;
    private TextView storeStatus;
    private int tab;
    private final List<TextView> tabs = new ArrayList();
    private LinearLayout thread;
    private LinearLayout threadHead;
    private ScrollView threadScroll;

    /* renamed from: com.thegwchr.fuzzy.SocialOverlay$32, reason: invalid class name */
    class AnonymousClass32 implements GwscClient.Callback {
        final /* synthetic */ SocialOverlay this$0;
        final /* synthetic */ TextView val$face;
        final /* synthetic */ String val$nickname;
        final /* synthetic */ LinearLayout val$presets;

        AnonymousClass32(SocialOverlay socialOverlay, String str, TextView textView, LinearLayout linearLayout) {
            this.val$nickname = str;
            this.val$face = textView;
            this.val$presets = linearLayout;
            this.this$0 = socialOverlay;
        }

        @Override // com.thegwchr.fuzzy.GwscClient.Callback
        public void done(JSONObject jSONObject, String str, int i) {
            JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("colours");
            for (final int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                TextView text = this.this$0.text(this.val$nickname.isEmpty() ? "?" : this.val$nickname.substring(0, 1).toUpperCase(Locale.getDefault()), 20, SocialOverlay.TEXT, true);
                text.setGravity(17);
                GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{SocialOverlay.parseColour(optJSONArray.optString(i2)), -15658735});
                gradientDrawable.setShape(1);
                text.setBackground(gradientDrawable);
                final TextView textView = this.val$face;
                text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.32.1
                    final /* synthetic */ AnonymousClass32 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        JSONObject jSONObject2 = new JSONObject();
                        try {
                            jSONObject2.put("preset", i2);
                        } catch (JSONException unused) {
                        }
                        GwscClient gwscClient = this.this$1.this$0.gwsc;
                        final TextView textView2 = textView;
                        gwscClient.call("POST", "/me/avatar/preset", jSONObject2, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.32.1.1
                            final /* synthetic */ AnonymousClass1 this$2;

                            {
                                this.this$2 = this;
                            }

                            @Override // com.thegwchr.fuzzy.GwscClient.Callback
                            public void done(JSONObject jSONObject3, String str2, int i3) {
                                if (jSONObject3 == null) {
                                    SocialToasts.notice(this.this$2.this$1.this$0.activity, str2);
                                    return;
                                }
                                this.this$2.this$1.this$0.myAvatar = jSONObject3.optString("avatar", null);
                                Avatars.load(this.this$2.this$1.this$0.gwsc, this.this$2.this$1.this$0.myAvatar, textView2, true);
                            }
                        });
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.this$0.dp(48), this.this$0.dp(48));
                layoutParams.rightMargin = this.this$0.dp(8);
                this.val$presets.addView(text, layoutParams);
            }
        }
    }

    SocialOverlay(final Activity activity, int i, String str) {
        EditText editText;
        Window window;
        int i2 = TEXT;
        this.tab = TEXT;
        this.filter = 0;
        this.query = "";
        this.events = new GwscEvents.Listener() { // from class: com.thegwchr.fuzzy.SocialOverlay.6
            @Override // com.thegwchr.fuzzy.GwscEvents.Listener
            public void event(String str2, JSONObject jSONObject) {
                if ("friends".equals(str2) && SocialOverlay.this.tab == 0) {
                    SocialOverlay.this.refreshFriends();
                    return;
                }
                if ("message".equals(str2) && SocialOverlay.this.tab == 1) {
                    SocialOverlay.this.chatMessage(jSONObject);
                } else if ("conversation".equals(str2) && SocialOverlay.this.tab == 1) {
                    SocialOverlay.this.loadConversations(false);
                }
            }
        };
        this.conversations = new JSONArray();
        this.activity = activity;
        GwscClient fromLauncherPrefs = GwscClient.fromLauncherPrefs(activity);
        this.gwsc = fromLauncherPrefs;
        SharedPreferences sharedPreferences = activity.getSharedPreferences("launcher", 0);
        this.prefs = sharedPreferences;
        if (i == 2) {
            this.selected = rockstarIdOf(str);
        }
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(dp(28), dp(18), dp(28), dp(10));
        TextView text = text("Social Club", 15, TEXT, true);
        text.setLetterSpacing(0.08f);
        linearLayout.addView(text, new LinearLayout.LayoutParams(-2, -2));
        FrameLayout frameLayout = new FrameLayout(activity);
        this.content = frameLayout;
        frameLayout.setBackground(rounded(PANEL, 22));
        frameLayout.setClipToOutline(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, 0, 1.0f);
        layoutParams.topMargin = dp(10);
        int dp = dp(36);
        layoutParams.rightMargin = dp;
        layoutParams.leftMargin = dp;
        linearLayout.addView(frameLayout, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setGravity(16);
        linearLayout2.setBackground(rounded(BAR, 28));
        linearLayout2.setPadding(dp(8), dp(6), dp(8), dp(6));
        final TextView avatar = avatar(sharedPreferences.getString("nickname", "?"), 34);
        fromLauncherPrefs.call("GET", "/me", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.1
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str2, int i3) {
                if (jSONObject != null) {
                    this.this$0.myAvatar = jSONObject.optString("avatar", null);
                    Avatars.load(this.this$0.gwsc, this.this$0.myAvatar, avatar, true);
                }
            }
        });
        avatar.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SocialOverlay.this.select(SocialOverlay.TAB_SETTINGS);
            }
        });
        linearLayout2.addView(avatar);
        String[] strArr = {Tr.t(Tr.FRIENDS), Tr.t(Tr.MESSAGES), Tr.t(Tr.ACHIEVEMENTS), titleCase(Tr.t(Tr.STORE)), Tr.t(Tr.SETTINGS_TITLE)};
        final int i3 = 0;
        while (i3 < PAGE_STORE) {
            TextView text2 = text(strArr[i3], 14, i2, true);
            text2.setPadding(dp(16), dp(9), dp(16), dp(9));
            text2.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.3
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    this.this$0.select(i3);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.leftMargin = dp(6);
            linearLayout2.addView(text2, layoutParams2);
            this.tabs.add(text2);
            i3++;
            i2 = TEXT;
        }
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.topMargin = dp(12);
        linearLayout.addView(linearLayout2, layoutParams3);
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setGravity(16);
        linearLayout3.addView(text(Tr.t(Tr.EXIT_OVERLAY).toUpperCase(Locale.getDefault()), 11, DIM, true));
        TextView text3 = text("B", 11, TEXT, true);
        text3.setGravity(17);
        text3.setBackground(outlined(0, -2130706433, 6));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(dp(28), dp(24));
        layoutParams4.leftMargin = dp(8);
        linearLayout3.addView(text3, layoutParams4);
        linearLayout3.setPadding(dp(10), dp(8), dp(10), dp(2));
        linearLayout3.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.4
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                r2[0].dismiss();
            }
        });
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-2, -2));
        Dialog screen = GtaFrontend.screen(activity, linearLayout, -939524096);
        this.dialog = screen;
        final Dialog[] dialogArr = {screen};
        screen.setOnDismissListener(new DialogInterface.OnDismissListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.5
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                GwscEvents.remove(this.this$0.events);
                SocialOverlay.openConversation = 0;
                if (activity instanceof GTAVNativeActivity) {
                    GTAVNativeActivity.overlayClosed();
                }
            }
        });
        if (i == 1 && (window = screen.getWindow()) != null) {
            window.setSoftInputMode(TAB_SETTINGS);
        }
        select(i == PAGE_STORE ? TAB_STORE : 0);
        if (i != 1 || (editText = this.addField) == null) {
            return;
        }
        editText.setVisibility(0);
        this.addField.requestFocus();
    }

    private View achievementLine(int i, String str) {
        String str2;
        Achievements.Definition definition = Achievements.get(this.activity, i);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(TAB_STORE), 0, dp(TAB_STORE));
        ImageView imageView = new ImageView(this.activity);
        imageView.setImageBitmap(Achievements.icon(this.activity, definition, false));
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(dp(30), dp(30)));
        if (definition == null) {
            str2 = "#" + i;
        } else {
            str2 = definition.title;
        }
        TextView text = text(str2, 13, TEXT, false);
        text.setPadding(dp(10), 0, dp(8), 0);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text(str, 11, DIM, false));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void act(String str, String str2, final String str3) {
        this.gwsc.call(str, str2, null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.26
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str4, int i) {
                Activity activity = this.this$0.activity;
                if (jSONObject != null) {
                    str4 = str3;
                }
                SocialToasts.notice(activity, str4);
                this.this$0.refreshFriends();
                if (this.this$0.selected != 0) {
                    SocialOverlay socialOverlay = this.this$0;
                    socialOverlay.showProfile(socialOverlay.selected);
                } else {
                    this.this$0.profilePane.removeAllViews();
                    this.this$0.profilePane.addView(this.this$0.centred(Tr.t(Tr.SELECT_FRIEND)));
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addFriend(final String str) {
        if (str.isEmpty()) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("nickname", str);
            this.gwsc.call("POST", "/friends", jSONObject, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.27
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject2, String str2, int i) {
                    Activity activity = this.this$0.activity;
                    if (jSONObject2 != null) {
                        str2 = Tr.f(Tr.REQUEST_SENT, str);
                    }
                    SocialToasts.notice(activity, str2);
                    if (jSONObject2 != null && this.this$0.addField != null) {
                        this.this$0.addField.setText("");
                        this.this$0.addField.setVisibility(8);
                    }
                    this.this$0.refreshFriends();
                    if (this.this$0.selected != 0) {
                        SocialOverlay socialOverlay = this.this$0;
                        socialOverlay.showProfile(socialOverlay.selected);
                    }
                }
            });
        } catch (JSONException unused) {
        }
    }

    private TextView avatar(String str, int i) {
        TextView text = text((str == null || str.isEmpty()) ? "?" : str.substring(0, 1).toUpperCase(Locale.getDefault()), (i * 2) / PAGE_STORE, -16777216, true);
        text.setGravity(17);
        if (str == null) {
            str = "?";
        }
        int i2 = 0;
        for (char c : str.toCharArray()) {
            i2 = (i2 * 31) + c;
        }
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(Color.HSVToColor(new float[]{(Integer.MAX_VALUE & i2) % 360, 0.55f, 0.95f}));
        text.setBackground(gradientDrawable);
        text.setLayoutParams(new LinearLayout.LayoutParams(dp(i), dp(i)));
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void block(final int i, final boolean z) {
        this.gwsc.call(z ? "POST" : "DELETE", "/users/" + i + "/block", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.49
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i2) {
                if (jSONObject == null) {
                    SocialToasts.notice(this.this$0.activity, str);
                    return;
                }
                if (z) {
                    this.this$0.selected = 0;
                    this.this$0.profilePane.removeAllViews();
                    this.this$0.profilePane.addView(this.this$0.centred(Tr.t(Tr.SELECT_FRIEND)));
                } else {
                    this.this$0.showProfile(i);
                }
                this.this$0.refreshFriends();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View bubble(JSONObject jSONObject, JSONObject jSONObject2) {
        boolean z = jSONObject2.optInt("sender") == myId();
        if ("system".equals(jSONObject2.optString("kind"))) {
            TextView text = text(nameIn(jSONObject, jSONObject2.optInt("sender")) + " " + jSONObject2.optString("body"), 12, DIM, false);
            text.setGravity(17);
            text.setPadding(0, dp(6), 0, dp(6));
            return text;
        }
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12), dp(8), dp(12), dp(6));
        linearLayout.setBackground(rounded(z ? -13799751 : CARD_HI, 14));
        if (!z && "group".equals(jSONObject.optString("kind"))) {
            linearLayout.addView(text(nameIn(jSONObject, jSONObject2.optInt("sender")), 11, GOLD, true));
        }
        TextView text2 = text(jSONObject2.optBoolean("deleted") ? Tr.t(Tr.MESSAGE_DELETED) : jSONObject2.optString("body"), 15, TEXT, false);
        if (jSONObject2.optBoolean("deleted")) {
            text2.setAlpha(0.6f);
        }
        linearLayout.addView(text2);
        TextView text3 = text(time(jSONObject2.optString("at", null)), 10, -1325400065, false);
        text3.setGravity(8388613);
        linearLayout.addView(text3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = z ? 8388613 : 8388611;
        layoutParams.topMargin = dp(TAB_SETTINGS);
        linearLayout.setLayoutParams(layoutParams);
        linearLayout.setTag(Integer.valueOf(jSONObject2.optInt("id")));
        return linearLayout;
    }

    private void buildAchievements() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(TEXT, TEXT));
        final LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackgroundColor(LEFT);
        linearLayout2.setPadding(dp(24), dp(22), dp(20), dp(14));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, TEXT, 0.32f));
        linearLayout2.addView(text(Tr.t(Tr.ACHIEVEMENTS), 22, TEXT, true));
        ScrollView scrollView = new ScrollView(this.activity);
        final LinearLayout linearLayout3 = new LinearLayout(this.activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(18), dp(16), dp(18), dp(16));
        scrollView.addView(linearLayout3);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(0, TEXT, 0.68f));
        linearLayout3.addView(dimLine("…"));
        Achievements.sync(this.activity, this.gwsc, myId(), new Achievements.Synced(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.28
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.Achievements.Synced
            public void done(SparseArray<Achievements.Unlock> sparseArray, boolean z) {
                if (this.this$0.tab != 2) {
                    return;
                }
                int max = Math.max(Achievements.count(this.this$0.activity), 77);
                TextView text = this.this$0.text(sparseArray.size() + " / " + max, 34, SocialOverlay.GOLD, true);
                text.setPadding(0, this.this$0.dp(18), 0, 0);
                linearLayout2.addView(text);
                linearLayout2.addView(this.this$0.text(Tr.f(Tr.ACH_PROGRESS, Integer.valueOf(sparseArray.size()), Integer.valueOf(max)), 13, SocialOverlay.DIM, false));
                linearLayout2.addView(this.this$0.progress(sparseArray.size(), max));
                linearLayout3.removeAllViews();
                Iterator<LinearLayout> it = AchievementsPage.rows(this.this$0.activity, sparseArray).iterator();
                while (it.hasNext()) {
                    linearLayout3.addView(it.next());
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildFriends() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(TEXT, TEXT));
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackgroundColor(LEFT);
        linearLayout2.setPadding(dp(20), dp(18), dp(14), dp(10));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, TEXT, 0.38f));
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        linearLayout3.setGravity(16);
        linearLayout3.addView(text(Tr.t(Tr.FRIENDS), 22, TEXT, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView roundIcon = roundIcon("+");
        roundIcon.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SocialOverlay.this.addField.setVisibility(SocialOverlay.this.addField.getVisibility() == 0 ? 8 : 0);
                if (SocialOverlay.this.addField.getVisibility() == 0) {
                    SocialOverlay.this.addField.requestFocus();
                }
            }
        });
        linearLayout3.addView(roundIcon);
        linearLayout2.addView(linearLayout3);
        EditText field = field(Tr.t(Tr.ADD_BY_NICKNAME));
        this.addField = field;
        field.setVisibility(8);
        this.addField.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.8
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                SocialOverlay socialOverlay = SocialOverlay.this;
                socialOverlay.addFriend(socialOverlay.addField.getText().toString().trim());
                return true;
            }
        });
        linearLayout2.addView(this.addField, fieldParams());
        EditText field2 = field("🔍  " + Tr.t(Tr.SEARCH_FRIENDS));
        field2.addTextChangedListener(new TextWatcher() { // from class: com.thegwchr.fuzzy.SocialOverlay.9
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                SocialOverlay.this.query = editable.toString().trim().toLowerCase(Locale.getDefault());
                SocialOverlay.this.paintFriends();
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }
        });
        linearLayout2.addView(field2, fieldParams());
        this.chipRow = new LinearLayout(this.activity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
        layoutParams.topMargin = dp(10);
        layoutParams.bottomMargin = dp(8);
        linearLayout2.addView(this.chipRow, layoutParams);
        ScrollView scrollView = new ScrollView(this.activity);
        LinearLayout linearLayout4 = new LinearLayout(this.activity);
        this.friendList = linearLayout4;
        linearLayout4.setOrientation(1);
        scrollView.addView(this.friendList);
        linearLayout2.addView(scrollView, new LinearLayout.LayoutParams(TEXT, 0, 1.0f));
        ScrollView scrollView2 = new ScrollView(this.activity);
        LinearLayout linearLayout5 = new LinearLayout(this.activity);
        this.profilePane = linearLayout5;
        linearLayout5.setOrientation(1);
        this.profilePane.setPadding(dp(28), dp(22), dp(28), dp(18));
        scrollView2.addView(this.profilePane);
        linearLayout.addView(scrollView2, new LinearLayout.LayoutParams(0, TEXT, 0.62f));
        this.friendList.addView(dimLine("…"));
        refreshFriends();
        int i = this.selected;
        if (i != 0) {
            showProfile(i);
        } else {
            this.profilePane.addView(centred(Tr.t(Tr.SELECT_FRIEND)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildMessages(int i) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(TEXT, TEXT));
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackgroundColor(LEFT);
        linearLayout2.setPadding(dp(20), dp(18), dp(14), dp(10));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, TEXT, 0.36f));
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        linearLayout3.setGravity(16);
        linearLayout3.addView(text(Tr.t(Tr.MESSAGES), 22, TEXT, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView roundIcon = roundIcon("+");
        roundIcon.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.36
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SocialOverlay.this.toggleGroupForm();
            }
        });
        linearLayout3.addView(roundIcon);
        linearLayout2.addView(linearLayout3);
        LinearLayout linearLayout4 = new LinearLayout(this.activity);
        this.groupForm = linearLayout4;
        linearLayout4.setOrientation(1);
        this.groupForm.setVisibility(8);
        linearLayout2.addView(this.groupForm);
        ScrollView scrollView = new ScrollView(this.activity);
        LinearLayout linearLayout5 = new LinearLayout(this.activity);
        this.conversationList = linearLayout5;
        linearLayout5.setOrientation(1);
        this.conversationList.setPadding(0, dp(10), 0, 0);
        scrollView.addView(this.conversationList);
        linearLayout2.addView(scrollView, new LinearLayout.LayoutParams(TEXT, 0, 1.0f));
        LinearLayout linearLayout6 = new LinearLayout(this.activity);
        linearLayout6.setOrientation(1);
        linearLayout.addView(linearLayout6, new LinearLayout.LayoutParams(0, TEXT, 0.64f));
        LinearLayout linearLayout7 = new LinearLayout(this.activity);
        this.threadHead = linearLayout7;
        linearLayout7.setGravity(16);
        this.threadHead.setPadding(dp(22), dp(14), dp(18), dp(12));
        linearLayout6.addView(this.threadHead);
        this.threadScroll = new ScrollView(this.activity);
        LinearLayout linearLayout8 = new LinearLayout(this.activity);
        this.thread = linearLayout8;
        linearLayout8.setOrientation(1);
        this.thread.setPadding(dp(22), dp(6), dp(22), dp(10));
        this.threadScroll.addView(this.thread);
        linearLayout6.addView(this.threadScroll, new LinearLayout.LayoutParams(TEXT, 0, 1.0f));
        LinearLayout linearLayout9 = new LinearLayout(this.activity);
        linearLayout9.setGravity(16);
        linearLayout9.setPadding(dp(16), dp(8), dp(16), dp(12));
        EditText field = field(Tr.t(Tr.SEND_MESSAGE));
        this.composer = field;
        field.setSingleLine(false);
        this.composer.setMaxLines(TAB_SETTINGS);
        this.composer.setInputType(147457);
        linearLayout9.addView(this.composer, new LinearLayout.LayoutParams(0, -2, 1.0f));
        View pillButton = pillButton(Tr.t(Tr.SEND), true, new Runnable() { // from class: com.thegwchr.fuzzy.SocialOverlay.37
            @Override // java.lang.Runnable
            public void run() {
                SocialOverlay.this.sendMessage();
            }
        });
        ((LinearLayout.LayoutParams) pillButton.getLayoutParams()).leftMargin = dp(8);
        linearLayout9.addView(pillButton);
        this.composerRow = linearLayout9;
        linearLayout9.setVisibility(8);
        linearLayout6.addView(linearLayout9);
        openConversation = i;
        loadConversations(true);
    }

    private void buildSettings() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(32), dp(24), dp(32), dp(18));
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.addView(linearLayout);
        this.content.addView(scrollView);
        String string = this.prefs.getString("nickname", "");
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setGravity(16);
        TextView avatar = avatar(string, 64);
        Avatars.load(this.gwsc, this.myAvatar, avatar, true);
        linearLayout2.addView(avatar);
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(16), 0, 0, 0);
        linearLayout3.addView(text(string, 22, TEXT, true));
        linearLayout3.addView(text("Rockstar ID " + myId() + "   •   " + this.prefs.getString("email", ""), 12, DIM, false));
        linearLayout3.addView(text(this.gwsc.host(), 12, DIM, false));
        linearLayout2.addView(linearLayout3);
        linearLayout.addView(linearLayout2);
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.31
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SocialOverlay.this.tab = 0;
                SocialOverlay socialOverlay = SocialOverlay.this;
                socialOverlay.selected = socialOverlay.myId();
                Iterator it = SocialOverlay.this.tabs.iterator();
                while (it.hasNext()) {
                    ((TextView) it.next()).setBackground(null);
                }
                SocialOverlay.this.content.removeAllViews();
                SocialOverlay.this.buildFriends();
                SocialOverlay.this.paintTabs();
            }
        });
        LinearLayout card = card();
        card.addView(text(Tr.t(Tr.PICTURE), 16, TEXT, true));
        LinearLayout linearLayout4 = new LinearLayout(this.activity);
        linearLayout4.setPadding(0, dp(10), 0, dp(6));
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.activity);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.addView(linearLayout4);
        card.addView(horizontalScrollView);
        card.addView(text(Tr.t(Tr.PICTURE_WEB), 12, DIM, false));
        linearLayout.addView(card, cardParams());
        this.gwsc.call("GET", "/avatars/presets", null, new AnonymousClass32(this, string, avatar, linearLayout4));
        LinearLayout card2 = card();
        LinearLayout linearLayout5 = new LinearLayout(this.activity);
        linearLayout5.setGravity(16);
        linearLayout5.addView(text(Tr.t(Tr.TOAST_SETTING), 15, TEXT, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView text = text("", 13, TEXT, true);
        final Runnable runnable = new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.33
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                boolean enabled = SocialToasts.enabled(this.this$0.activity);
                text.setText(Tr.t(enabled ? Tr.ON_UPPER : Tr.OFF_UPPER));
                text.setTextColor(enabled ? SocialOverlay.GREEN : SocialOverlay.DIM);
            }
        };
        runnable.run();
        linearLayout5.addView(text);
        linearLayout5.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.34
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SocialToasts.setEnabled(this.this$0.activity, !SocialToasts.enabled(this.this$0.activity));
                runnable.run();
            }
        });
        card2.addView(linearLayout5);
        linearLayout.addView(card2, cardParams());
        final String str = this.gwsc.webUrl;
        if (str == null || str.isEmpty()) {
            return;
        }
        LinearLayout linearLayout6 = new LinearLayout(this.activity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(16);
        linearLayout6.addView(pillButton(Tr.t(Tr.OPEN_WEBSITE), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.35
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    this.this$0.activity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
                } catch (ActivityNotFoundException unused) {
                }
            }
        }));
        linearLayout.addView(linearLayout6, layoutParams);
    }

    private void buildStore() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(TEXT, TEXT));
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackgroundColor(LEFT);
        linearLayout2.setPadding(dp(24), dp(22), dp(20), dp(14));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, TEXT, 0.32f));
        linearLayout2.addView(text(titleCase(Tr.t(Tr.STORE)), 22, TEXT, true));
        TextView text = text("", 26, GREEN, true);
        this.storeBank = text;
        text.setPadding(0, dp(18), 0, dp(TAB_SETTINGS));
        linearLayout2.addView(this.storeBank);
        TextView text2 = text(Tr.f(Tr.STORE_FREE, this.gwsc.host()), 13, DIM, false);
        this.storeStatus = text2;
        text2.setPadding(0, dp(10), 0, 0);
        linearLayout2.addView(this.storeStatus);
        ScrollView scrollView = new ScrollView(this.activity);
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        this.storeCards = linearLayout3;
        linearLayout3.setOrientation(1);
        this.storeCards.setPadding(dp(20), dp(18), dp(20), dp(18));
        scrollView.addView(this.storeCards);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(0, TEXT, 0.68f));
        this.storeCards.addView(dimLine("…"));
        loadStore();
    }

    private LinearLayout card() {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(rounded(CARD, 16));
        linearLayout.setPadding(dp(18), dp(14), dp(18), dp(14));
        return linearLayout;
    }

    private LinearLayout.LayoutParams cardParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
        layoutParams.topMargin = dp(18);
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView centred(String str) {
        if (str == null) {
            str = "";
        }
        TextView text = text(str, 15, DIM, false);
        text.setGravity(17);
        text.setPadding(dp(24), dp(60), dp(24), dp(60));
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chatMessage(JSONObject jSONObject) {
        int optInt = jSONObject.optInt("conversationId");
        JSONObject conversation = conversation(optInt);
        if (conversation == null) {
            loadConversations(false);
            return;
        }
        try {
            conversation.put("last", jSONObject);
            if (optInt != openConversation && jSONObject.optInt("sender") != myId() && !jSONObject.optBoolean("deleted")) {
                conversation.put("unread", conversation.optInt("unread") + 1);
            }
        } catch (JSONException unused) {
        }
        paintConversations();
        if (optInt != openConversation) {
            return;
        }
        if (jSONObject.optBoolean("deleted")) {
            openThread(optInt);
            return;
        }
        this.thread.addView(bubble(conversation, jSONObject));
        scrollToEnd();
        if (jSONObject.optInt("sender") != myId()) {
            try {
                conversation.put("unread", 1);
            } catch (JSONException unused2) {
            }
            markRead(conversation, jSONObject.optInt("id"));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chatWith(int i) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("rockstarId", i);
            this.gwsc.call("POST", "/conversations", jSONObject, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.48
                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject2, String str, int i2) {
                    if (jSONObject2 == null) {
                        SocialToasts.notice(SocialOverlay.this.activity, str);
                        return;
                    }
                    SocialOverlay.this.tab = 1;
                    SocialOverlay.this.paintTabs();
                    SocialOverlay.this.content.removeAllViews();
                    SocialOverlay.this.buildMessages(jSONObject2.optInt("id"));
                }
            });
        } catch (JSONException unused) {
        }
    }

    private void chip(String str, final int i, int i2) {
        StringBuilder sb = new StringBuilder();
        sb.append(i2 != 0 ? "● " : "");
        sb.append(str);
        TextView text = text(sb.toString(), 12, TEXT, true);
        if (i2 != 0) {
            SpannableString spannableString = new SpannableString(text.getText());
            spannableString.setSpan(new ForegroundColorSpan(i2), 0, 1, 0);
            text.setText(spannableString);
        }
        text.setPadding(dp(12), dp(6), dp(12), dp(6));
        text.setBackground(i == this.filter ? rounded(-11908534, 8) : outlined(0, 1090519039, 8));
        text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.11
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                this.this$0.filter = i;
                this.this$0.paintFriends();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = dp(6);
        this.chipRow.addView(text, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void claim(String str, final String str2) {
        this.gwsc.call("POST", str, new JSONObject(), new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.30
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str3, int i) {
                if (this.this$0.tab != SocialOverlay.TAB_STORE) {
                    return;
                }
                TextView textView = this.this$0.storeStatus;
                if (jSONObject != null) {
                    str3 = str2;
                }
                textView.setText(str3);
                if (jSONObject != null) {
                    SocialToasts.notice(this.this$0.activity, str2);
                }
                this.this$0.loadStore();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public JSONObject conversation(int i) {
        int i2 = 0;
        while (true) {
            JSONArray jSONArray = this.conversations;
            if (jSONArray == null || i2 >= jSONArray.length()) {
                return null;
            }
            if (this.conversations.optJSONObject(i2).optInt("id") == i) {
                return this.conversations.optJSONObject(i2);
            }
            i2++;
        }
    }

    private static String date(String str) {
        if (str != null && !str.isEmpty() && !"null".equals(str)) {
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
                simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
                return DateFormat.getDateInstance(2).format(simpleDateFormat.parse(str));
            } catch (ParseException unused) {
            }
        }
        return "";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView dimLine(String str) {
        if (str == null) {
            str = "";
        }
        TextView text = text(str, 13, DIM, false);
        text.setPadding(dp(10), dp(10), dp(10), dp(10));
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i) {
        return GtaFrontend.dp(this.activity, i);
    }

    private EditText field(String str) {
        EditText editText = new EditText(this.activity);
        editText.setHint(str);
        editText.setHintTextColor(DIM);
        editText.setTextColor(TEXT);
        editText.setTextSize(2, 14.0f);
        editText.setSingleLine(true);
        editText.setInputType(524289);
        editText.setBackground(rounded(-15461356, 12));
        editText.setPadding(dp(14), dp(10), dp(14), dp(10));
        return editText;
    }

    private LinearLayout.LayoutParams fieldParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
        layoutParams.topMargin = dp(12);
        return layoutParams;
    }

    private View friendRow(JSONObject jSONObject, int i) {
        final int optInt = jSONObject.optInt("rockstarId");
        final String optString = jSONObject.optString("nickname");
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(10), dp(8), dp(8), dp(8));
        linearLayout.setBackground(optInt == this.selected ? rounded(CARD_HI, 12) : null);
        FrameLayout frameLayout = new FrameLayout(this.activity);
        TextView avatar = avatar(optString, 40);
        Avatars.load(this.gwsc, jSONObject.optString("avatar", null), avatar, true);
        frameLayout.addView(avatar);
        boolean optBoolean = jSONObject.optBoolean("online");
        if (i == 0) {
            View view = new View(this.activity);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(optBoolean ? GREEN : -9803158);
            gradientDrawable.setStroke(dp(2), LEFT);
            view.setBackground(gradientDrawable);
            frameLayout.addView(view, new FrameLayout.LayoutParams(dp(12), dp(12), 8388693));
        }
        linearLayout.addView(frameLayout);
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(12), 0, dp(6), 0);
        TextView text = text(optString, 15, TEXT, true);
        text.setSingleLine(true);
        TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
        text.setEllipsize(truncateAt);
        linearLayout2.addView(text);
        TextView text2 = text(i == 1 ? Tr.t(Tr.FRIEND_REQUEST).replace("%1$s", "").replace("%s", "").trim() : i == 2 ? Tr.t(Tr.SENT_UPPER) : jSONObject.optBoolean("inGtao") ? Tr.t(Tr.IN_GTA_ONLINE) : optBoolean ? Tr.t(Tr.PLAYING_GTAV) : seen(jSONObject.optString("lastSeen", null)), 12, (jSONObject.optBoolean("inGtao") || (optBoolean && i == 0)) ? GREEN : DIM, false);
        text2.setSingleLine(true);
        text2.setEllipsize(truncateAt);
        linearLayout2.addView(text2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (i == 1) {
            linearLayout.addView(smallButton(Tr.t(Tr.ACCEPT), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.12
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.act("POST", "/friends/" + optInt + "/accept", Tr.f(Tr.NOW_FRIENDS, optString));
                }
            }));
            linearLayout.addView(smallButton("✕", false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.13
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.act("DELETE", "/friends/" + optInt, Tr.t(Tr.DECLINED));
                }
            }));
        }
        linearLayout.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.14
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                this.this$0.selected = optInt;
                this.this$0.paintFriends();
                this.this$0.showProfile(optInt);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
        layoutParams.bottomMargin = dp(2);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void join(int i, String str) {
        joiningName = str;
        this.dialog.dismiss();
        SocialToasts.notice(this.activity, Tr.f(Tr.JOINING, str));
        GTAVNativeActivity.joinGamer(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadConversations(final boolean z) {
        this.gwsc.call("GET", "/conversations", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.38
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (this.this$0.tab != 1) {
                    return;
                }
                if (jSONObject == null) {
                    this.this$0.conversationList.removeAllViews();
                    this.this$0.conversationList.addView(this.this$0.dimLine(str));
                    return;
                }
                this.this$0.conversations = jSONObject.optJSONArray("conversations");
                if (this.this$0.conversations == null) {
                    this.this$0.conversations = new JSONArray();
                }
                this.this$0.paintConversations();
                JSONObject conversation = this.this$0.conversation(SocialOverlay.openConversation);
                if (conversation == null) {
                    SocialOverlay.openConversation = 0;
                    this.this$0.paintThreadEmpty();
                } else if (z) {
                    this.this$0.openThread(SocialOverlay.openConversation);
                } else {
                    this.this$0.paintThreadHead(conversation);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadStore() {
        this.gwsc.call("GET", "/sharkcards", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.29
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (SocialOverlay.this.tab != SocialOverlay.TAB_STORE) {
                    return;
                }
                SocialOverlay.this.storeCards.removeAllViews();
                if (jSONObject == null) {
                    TextView textView = SocialOverlay.this.storeStatus;
                    if (i == 401) {
                        str = Tr.t(Tr.STORE_SIGN_IN);
                    }
                    textView.setText(str);
                    return;
                }
                long optLong = jSONObject.optLong("pending", 0L);
                TextView textView2 = SocialOverlay.this.storeBank;
                StringBuilder sb = new StringBuilder();
                sb.append(Tr.f(Tr.BANK, SocialOverlay.money(jSONObject.optLong("bank", 0L))));
                sb.append(optLong > 0 ? "\n" + Tr.f(Tr.ON_ITS_WAY, SocialOverlay.money(optLong)) : "");
                textView2.setText(sb.toString());
                JSONArray optJSONArray = jSONObject.optJSONArray("cards");
                for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                    final JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                    if (optJSONObject != null) {
                        final String optString = optJSONObject.optString("name");
                        SocialOverlay.this.storeCard(optString, SocialOverlay.money(optJSONObject.optLong("amount")), Tr.t(Tr.CLAIM), new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.29.1
                            final /* synthetic */ AnonymousClass29 this$1;

                            {
                                this.this$1 = this;
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                SocialOverlay.this.claim("/sharkcards/" + optJSONObject.optString("id"), Tr.f(Tr.CLAIMED, optString));
                            }
                        });
                    }
                }
                JSONObject optJSONObject2 = jSONObject.optJSONObject("starterPack");
                if (optJSONObject2 != null) {
                    boolean optBoolean = optJSONObject2.optBoolean("owned");
                    SocialOverlay.this.storeCard(Tr.t(Tr.STARTER_PACK), optBoolean ? Tr.t(Tr.YOURS) : Tr.t(Tr.STARTER_DESC), optBoolean ? null : Tr.t(Tr.CLAIM), new Runnable() { // from class: com.thegwchr.fuzzy.SocialOverlay.29.2
                        @Override // java.lang.Runnable
                        public void run() {
                            SocialOverlay.this.claim("/starterpack", Tr.t(Tr.STARTER_CLAIMED));
                        }
                    });
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void markRead(JSONObject jSONObject, int i) {
        if (i <= 0 || jSONObject.optInt("unread") == 0) {
            return;
        }
        try {
            jSONObject.put("unread", 0);
        } catch (JSONException unused) {
        }
        paintConversations();
        JSONObject jSONObject2 = new JSONObject();
        try {
            jSONObject2.put("lastId", i);
        } catch (JSONException unused2) {
        }
        this.gwsc.call("POST", "/conversations/" + jSONObject.optInt("id") + "/read", jSONObject2, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.43
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject3, String str, int i2) {
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String money(long j) {
        return "$" + NumberFormat.getIntegerInstance(Locale.US).format(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int myId() {
        return this.prefs.getInt("rockstarId", 0);
    }

    private String nameIn(JSONObject jSONObject, int i) {
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            if (optJSONArray.optJSONObject(i2).optInt("rockstarId") == i) {
                return optJSONArray.optJSONObject(i2).optString("nickname");
            }
        }
        return "?";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openThread(final int i) {
        final JSONObject conversation = conversation(i);
        if (conversation == null) {
            return;
        }
        openConversation = i;
        paintConversations();
        paintThreadHead(conversation);
        this.composerRow.setVisibility(0);
        this.thread.removeAllViews();
        this.thread.addView(dimLine("…"));
        this.gwsc.call("GET", "/conversations/" + i + "/messages", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.42
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i2) {
                if (this.this$0.tab == 1 && SocialOverlay.openConversation == i) {
                    this.this$0.thread.removeAllViews();
                    if (jSONObject == null) {
                        this.this$0.thread.addView(this.this$0.dimLine(str));
                        return;
                    }
                    JSONArray optJSONArray = jSONObject.optJSONArray("messages");
                    int i3 = 0;
                    for (int length = optJSONArray == null ? SocialOverlay.TEXT : optJSONArray.length() - 1; length >= 0; length += SocialOverlay.TEXT) {
                        JSONObject optJSONObject = optJSONArray.optJSONObject(length);
                        this.this$0.thread.addView(this.this$0.bubble(conversation, optJSONObject));
                        i3 = Math.max(i3, optJSONObject.optInt("id"));
                    }
                    this.this$0.scrollToEnd();
                    this.this$0.markRead(conversation, i3);
                }
            }
        });
    }

    private JSONObject other(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            if (optJSONArray.optJSONObject(i).optInt("rockstarId") != myId()) {
                return optJSONArray.optJSONObject(i);
            }
        }
        return (optJSONArray == null || optJSONArray.length() <= 0) ? new JSONObject() : optJSONArray.optJSONObject(0);
    }

    private GradientDrawable outlined(int i, int i2, int i3) {
        GradientDrawable rounded = rounded(i, i3);
        rounded.setStroke(dp(1), i2);
        return rounded;
    }

    private GradientDrawable oval(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(i);
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintConversations() {
        String str;
        this.conversationList.removeAllViews();
        if (this.conversations.length() == 0) {
            this.conversationList.addView(dimLine(Tr.t(Tr.NO_CONVERSATIONS)));
            return;
        }
        for (int i = 0; i < this.conversations.length(); i++) {
            JSONObject optJSONObject = this.conversations.optJSONObject(i);
            final int optInt = optJSONObject.optInt("id");
            LinearLayout linearLayout = new LinearLayout(this.activity);
            linearLayout.setGravity(16);
            linearLayout.setPadding(dp(10), dp(8), dp(8), dp(8));
            linearLayout.setBackground(optInt == openConversation ? rounded(CARD_HI, 12) : null);
            boolean equals = "group".equals(optJSONObject.optString("kind"));
            View avatar = avatar(equals ? "#" : other(optJSONObject).optString("nickname"), 40);
            if (equals) {
                avatar.setBackground(oval(-11908534));
            } else {
                Avatars.load(this.gwsc, other(optJSONObject).optString("avatar", null), avatar, true);
            }
            linearLayout.addView(avatar);
            LinearLayout linearLayout2 = new LinearLayout(this.activity);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(dp(12), 0, dp(6), 0);
            TextView text = text(titleOf(optJSONObject), 15, TEXT, true);
            text.setSingleLine(true);
            TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
            text.setEllipsize(truncateAt);
            linearLayout2.addView(text);
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("last");
            str = "";
            if (optJSONObject2 != null) {
                if (optJSONObject2.optBoolean("deleted")) {
                    str = Tr.t(Tr.MESSAGE_DELETED);
                } else if ("system".equals(optJSONObject2.optString("kind"))) {
                    str = nameIn(optJSONObject, optJSONObject2.optInt("sender")) + " " + optJSONObject2.optString("body");
                } else {
                    StringBuilder sb = new StringBuilder();
                    sb.append(optJSONObject2.optInt("sender") == myId() ? Tr.t(Tr.YOU_PREFIX) : "");
                    sb.append(optJSONObject2.optString("body"));
                    str = sb.toString();
                }
            }
            TextView text2 = text(str, 12, DIM, false);
            text2.setSingleLine(true);
            text2.setEllipsize(truncateAt);
            linearLayout2.addView(text2);
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            int optInt2 = optJSONObject.optInt("unread");
            if (optInt2 > 0) {
                TextView text3 = text(String.valueOf(optInt2), 12, -16777216, true);
                text3.setPadding(dp(8), dp(2), dp(8), dp(2));
                text3.setBackground(rounded(GOLD, 10));
                linearLayout.addView(text3);
            }
            linearLayout.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.39
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    this.this$0.openThread(optInt);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
            layoutParams.bottomMargin = dp(2);
            this.conversationList.addView(linearLayout, layoutParams);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintFriends() {
        JSONObject jSONObject = this.friendsResult;
        if (jSONObject == null || this.friendList == null) {
            return;
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("friends");
        JSONArray optJSONArray2 = this.friendsResult.optJSONArray("incoming");
        JSONArray optJSONArray3 = this.friendsResult.optJSONArray("outgoing");
        int length = optJSONArray == null ? 0 : optJSONArray.length();
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            if (optJSONArray.optJSONObject(i2).optBoolean("online")) {
                i++;
            }
        }
        this.chipRow.removeAllViews();
        chip(Tr.t(Tr.ALL) + "  " + length, 0, 0);
        chip(Tr.t(Tr.ONLINE) + "  " + i, 1, GREEN);
        chip(Tr.t(Tr.OFFLINE) + "  " + (length - i), 2, DIM);
        this.friendList.removeAllViews();
        if (optJSONArray2 != null && optJSONArray2.length() > 0 && this.query.isEmpty()) {
            this.friendList.addView(section(Tr.t(Tr.REQUESTS_UPPER)));
            for (int i3 = 0; i3 < optJSONArray2.length(); i3++) {
                this.friendList.addView(friendRow(optJSONArray2.optJSONObject(i3), 1));
            }
        }
        int i4 = 0;
        for (int i5 = 0; i5 < length; i5++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i5);
            boolean optBoolean = optJSONObject.optBoolean("online");
            int i6 = this.filter;
            if ((i6 != 1 || optBoolean) && ((i6 != 2 || !optBoolean) && (this.query.isEmpty() || optJSONObject.optString("nickname").toLowerCase(Locale.getDefault()).contains(this.query)))) {
                this.friendList.addView(friendRow(optJSONObject, 0));
                i4++;
            }
        }
        if (i4 == 0) {
            this.friendList.addView(dimLine(length == 0 ? Tr.t(Tr.NO_FRIENDS) : "—"));
        }
        if (optJSONArray3 == null || optJSONArray3.length() <= 0 || !this.query.isEmpty() || this.filter != 0) {
            return;
        }
        this.friendList.addView(section(Tr.t(Tr.SENT_UPPER)));
        for (int i7 = 0; i7 < optJSONArray3.length(); i7++) {
            this.friendList.addView(friendRow(optJSONArray3.optJSONObject(i7), 2));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v11 */
    /* JADX WARN: Type inference failed for: r13v12, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r13v18 */
    /* JADX WARN: Type inference failed for: r13v19 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* JADX WARN: Type inference failed for: r13v7, types: [boolean, int] */
    public void paintProfile(JSONObject jSONObject) {
        ?? r13;
        ?? r132;
        final int optInt = jSONObject.optInt("rockstarId");
        final String optString = jSONObject.optString("nickname");
        String optString2 = jSONObject.optString("relation");
        boolean optBoolean = jSONObject.optBoolean("online");
        boolean optBoolean2 = jSONObject.optBoolean("inGtao");
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setGravity(16);
        TextView avatar = avatar(optString, 64);
        Avatars.load(this.gwsc, jSONObject.optString("avatar", null), avatar, true);
        linearLayout.addView(avatar);
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(16), 0, 0, 0);
        String optString3 = jSONObject.optString("crewTag", "");
        StringBuilder sb = new StringBuilder();
        sb.append(optString);
        sb.append((optString3.isEmpty() || "null".equals(optString3)) ? "" : "  [" + optString3 + "]");
        linearLayout2.addView(text(sb.toString(), 22, TEXT, true));
        linearLayout2.addView(text(optBoolean2 ? Tr.t(Tr.IN_GTA_ONLINE) : optBoolean ? Tr.t(Tr.PLAYING_GTAV) : seen(jSONObject.optString("lastSeen", null)), 13, (optBoolean2 || optBoolean) ? GREEN : DIM, false));
        String date = date(jSONObject.optString("createdAt", null));
        StringBuilder sb2 = new StringBuilder();
        sb2.append("Rockstar ID ");
        sb2.append(optInt);
        sb2.append(date.isEmpty() ? "" : "   •   " + Tr.f(Tr.MEMBER_SINCE, date));
        linearLayout2.addView(text(sb2.toString(), 12, DIM, false));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.profilePane.addView(linearLayout);
        String optString4 = jSONObject.optString("bio", "");
        String f = Tr.f(Tr.FRIENDS_N, Integer.valueOf(jSONObject.optInt("friendsCount")));
        if (optString4.isEmpty() || "null".equals(optString4)) {
            r13 = 0;
        } else {
            r13 = 0;
            TextView text = text(optString4, 15, TEXT, false);
            text.setPadding(0, dp(14), 0, 0);
            this.profilePane.addView(text);
        }
        TextView text2 = text(f, 12, DIM, r13);
        text2.setPadding(r13, dp(6), r13, r13);
        this.profilePane.addView(text2);
        LinearLayout linearLayout3 = new LinearLayout(this.activity);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(16);
        if (optBoolean2 && "friends".equals(optString2) && (this.activity instanceof GTAVNativeActivity)) {
            linearLayout3.addView(pillButton(Tr.t(Tr.JOIN_SESSION), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.16
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.join(optInt, optString);
                }
            }));
        }
        if ("friends".equals(optString2) && (this.activity instanceof GTAVNativeActivity) && GTAVNativeActivity.inOnlineSession()) {
            linearLayout3.addView(pillButton(Tr.t(Tr.INVITE_SESSION), !optBoolean2, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.17
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    SocialOverlay.joiningName = optString;
                    GTAVNativeActivity.inviteGamer(optInt);
                }
            }));
        }
        if ("none".equals(optString2)) {
            linearLayout3.addView(pillButton(Tr.t(Tr.ADD_FRIEND), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.18
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.addFriend(optString);
                }
            }));
        } else if ("incoming".equals(optString2)) {
            linearLayout3.addView(pillButton(Tr.t(Tr.ACCEPT), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.19
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.act("POST", "/friends/" + optInt + "/accept", Tr.f(Tr.NOW_FRIENDS, optString));
                }
            }));
            linearLayout3.addView(pillButton(Tr.t(Tr.DECLINE), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.20
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.act("DELETE", "/friends/" + optInt, Tr.t(Tr.DECLINED));
                }
            }));
        } else if ("outgoing".equals(optString2)) {
            linearLayout3.addView(pillButton(Tr.t(Tr.CANCEL), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.21
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.act("DELETE", "/friends/" + optInt, Tr.t(Tr.CANCELLED));
                }
            }));
        } else if ("friends".equals(optString2)) {
            linearLayout3.addView(pillButton(Tr.t(Tr.MESSAGE_BUTTON), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.22
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.chatWith(optInt);
                }
            }));
            linearLayout3.addView(pillButton(Tr.t(Tr.REMOVE), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.23
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    final int i = optInt;
                    final String str = optString;
                    GtaFrontend.warning(this.this$0.activity, "Social Club", Tr.f(Tr.REMOVE_TITLE, optString), new String[]{Tr.t(Tr.REMOVE), Tr.t(Tr.CANCEL)}, new String[]{"A", "B"}, new GtaFrontend.Choice(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.23.1
                        final /* synthetic */ AnonymousClass23 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
                        public void chosen(int i2) {
                            if (i2 == 0) {
                                this.this$1.this$0.selected = 0;
                                this.this$1.this$0.act("DELETE", "/friends/" + i, Tr.f(Tr.REMOVED, str));
                            }
                        }
                    }).show();
                }
            }));
        }
        if ("self".equals(optString2)) {
            r132 = 0;
        } else {
            final boolean optBoolean3 = jSONObject.optBoolean("blocked");
            r132 = 0;
            linearLayout3.addView(pillButton(Tr.t(optBoolean3 ? Tr.UNBLOCK : Tr.BLOCK), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.24
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    if (optBoolean3) {
                        this.this$0.block(optInt, false);
                    } else {
                        final int i = optInt;
                        GtaFrontend.warning(this.this$0.activity, "Social Club", Tr.f(Tr.BLOCK_CONFIRM, optString), new String[]{Tr.t(Tr.BLOCK), Tr.t(Tr.CANCEL)}, new String[]{"A", "B"}, new GtaFrontend.Choice(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.24.1
                            final /* synthetic */ AnonymousClass24 this$1;

                            {
                                this.this$1 = this;
                            }

                            @Override // com.thegwchr.fuzzy.GtaFrontend.Choice
                            public void chosen(int i2) {
                                if (i2 == 0) {
                                    this.this$1.this$0.block(i, true);
                                }
                            }
                        }).show();
                    }
                }
            }));
        }
        if (linearLayout3.getChildCount() > 0) {
            HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.activity);
            horizontalScrollView.setHorizontalScrollBarEnabled(r132);
            horizontalScrollView.addView(linearLayout3);
            this.profilePane.addView(horizontalScrollView, layoutParams);
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("achievements");
        if (optJSONObject == null) {
            TextView text3 = text(Tr.t(Tr.FRIENDS_ONLY), 13, DIM, r132);
            text3.setPadding(r132, dp(22), r132, r132);
            this.profilePane.addView(text3);
            return;
        }
        LinearLayout card = card();
        int optInt2 = optJSONObject.optInt("count");
        int max = Math.max(optJSONObject.optInt("total", 77), 1);
        card.addView(text(Tr.t(Tr.ACHIEVEMENTS), 16, TEXT, true));
        card.addView(text(Tr.f(Tr.ACH_PROGRESS, Integer.valueOf(optInt2), Integer.valueOf(max)), 12, DIM, false));
        card.addView(progress(optInt2, max));
        JSONArray optJSONArray = optJSONObject.optJSONArray("recent");
        if (optJSONArray != null && optJSONArray.length() > 0) {
            TextView text4 = text(Tr.t(Tr.RECENT_UNLOCKS), 12, DIM, true);
            text4.setPadding(0, dp(12), 0, dp(TAB_SETTINGS));
            card.addView(text4);
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i);
                card.addView(achievementLine(optJSONObject2.optInt("id"), date(optJSONObject2.optString("at", null))));
            }
        }
        if (optInt == myId()) {
            TextView text5 = text(Tr.t(Tr.ACHIEVEMENTS) + "  ›", 13, GOLD, true);
            text5.setPadding(0, dp(10), 0, 0);
            text5.setOnClickListener(new View.OnClickListener() { // from class: com.thegwchr.fuzzy.SocialOverlay.25
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    SocialOverlay.this.select(2);
                }
            });
            card.addView(text5);
        }
        this.profilePane.addView(card, cardParams());
        JSONObject optJSONObject3 = jSONObject.optJSONObject("game");
        if (optJSONObject3 == null || !optJSONObject3.optBoolean("hasStats")) {
            return;
        }
        JSONArray optJSONArray2 = optJSONObject3.optJSONArray("characters");
        JSONObject optJSONObject4 = optJSONArray2 != null ? optJSONArray2.optJSONObject(optJSONObject3.optInt("lastCharacter")) : null;
        if (optJSONObject4 == null || !optJSONObject4.optBoolean("active")) {
            return;
        }
        LinearLayout card2 = card();
        card2.addView(text("GTA Online", 16, TEXT, true));
        card2.addView(text(Tr.f(Tr.GTAO_RANK, Integer.valueOf(optJSONObject4.optInt("rank"))), 13, TEXT, false));
        card2.addView(text(String.format(Locale.US, "$%,d", Long.valueOf(optJSONObject4.optLong("wallet") + optJSONObject3.optLong("bank"))), 13, GREEN, false));
        this.profilePane.addView(card2, cardParams());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintTabs() {
        int i = 0;
        while (i < this.tabs.size()) {
            this.tabs.get(i).setBackground(i == this.tab ? rounded(-12829636, 20) : null);
            this.tabs.get(i).setTextColor(i == this.tab ? TEXT : -3092272);
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintThreadEmpty() {
        this.threadHead.removeAllViews();
        this.thread.removeAllViews();
        this.thread.addView(centred(Tr.t(Tr.PICK_CONVERSATION)));
        this.composerRow.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void paintThreadHead(final JSONObject jSONObject) {
        this.threadHead.removeAllViews();
        boolean equals = "group".equals(jSONObject.optString("kind"));
        TextView avatar = avatar(equals ? "#" : other(jSONObject).optString("nickname"), 40);
        if (equals) {
            avatar.setBackground(oval(-11908534));
        } else {
            Avatars.load(this.gwsc, other(jSONObject).optString("avatar", null), avatar, true);
        }
        this.threadHead.addView(avatar);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(12), 0, dp(8), 0);
        linearLayout.addView(text(titleOf(jSONObject), 17, TEXT, true));
        StringBuilder sb = new StringBuilder();
        if (equals) {
            JSONArray optJSONArray = jSONObject.optJSONArray("members");
            int i = 0;
            while (optJSONArray != null && i < optJSONArray.length()) {
                sb.append(i > 0 ? ", " : "");
                sb.append(optJSONArray.optJSONObject(i).optString("nickname"));
                i++;
            }
        } else {
            JSONObject other = other(jSONObject);
            sb.append(other.optBoolean("online") ? Tr.t(Tr.ONLINE) : seen(other.optString("lastSeen", null)));
        }
        TextView text = text(sb.toString(), 12, DIM, false);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text);
        this.threadHead.addView(linearLayout, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (equals) {
            this.threadHead.addView(smallButton(Tr.t(Tr.LEAVE), false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.40
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.gwsc.call("DELETE", "/conversations/" + jSONObject.optInt("id") + "/members/" + this.this$0.myId(), null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.40.1
                        @Override // com.thegwchr.fuzzy.GwscClient.Callback
                        public void done(JSONObject jSONObject2, String str, int i2) {
                            if (jSONObject2 == null) {
                                SocialToasts.notice(AnonymousClass40.this.this$0.activity, str);
                            }
                            SocialOverlay.openConversation = 0;
                            AnonymousClass40.this.this$0.loadConversations(false);
                        }
                    });
                }
            }));
        } else {
            final int optInt = other(jSONObject).optInt("rockstarId");
            this.threadHead.addView(smallButton("›", false, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.41
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // java.lang.Runnable
                public void run() {
                    this.this$0.selected = optInt;
                    this.this$0.tab = 0;
                    SocialOverlay.openConversation = 0;
                    this.this$0.content.removeAllViews();
                    this.this$0.buildFriends();
                    this.this$0.paintTabs();
                }
            }));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int parseColour(String str) {
        try {
            return Color.parseColor(str);
        } catch (IllegalArgumentException unused) {
            return -7829368;
        }
    }

    private View pillButton(String str, boolean z, final Runnable runnable) {
        TextView text = text(str, 14, z ? -16777216 : TEXT, true);
        text.setPadding(dp(20), dp(11), dp(20), dp(11));
        text.setBackground(rounded(z ? -986896 : CARD_HI, 24));
        text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.51
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = dp(10);
        text.setLayoutParams(layoutParams);
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public View progress(int i, int i2) {
        ProgressBar progressBar = new ProgressBar(this.activity, null, R.attr.progressBarStyleHorizontal);
        progressBar.setMax(i2);
        progressBar.setProgress(i);
        progressBar.setProgressTintList(ColorStateList.valueOf(GOLD));
        progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(-11908534));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, dp(8));
        layoutParams.topMargin = dp(8);
        progressBar.setLayoutParams(layoutParams);
        return progressBar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshFriends() {
        this.gwsc.call("GET", "/friends", null, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.10
            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                if (SocialOverlay.this.tab != 0) {
                    return;
                }
                if (jSONObject == null) {
                    SocialOverlay.this.friendList.removeAllViews();
                    SocialOverlay.this.friendList.addView(SocialOverlay.this.dimLine(str));
                } else {
                    SocialOverlay.this.friendsResult = jSONObject;
                    SocialOverlay.this.paintFriends();
                }
            }
        });
    }

    private static int rockstarIdOf(String str) {
        if (str == null) {
            return 0;
        }
        String[] split = str.trim().split("\\s+");
        try {
            if (split.length == 2 && split[0].equals("SC")) {
                return Integer.parseInt(split[1]);
            }
        } catch (NumberFormatException unused) {
        }
        return 0;
    }

    private TextView roundIcon(String str) {
        TextView text = text(str, 18, TEXT, true);
        text.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(CARD_HI);
        text.setBackground(gradientDrawable);
        text.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        return text;
    }

    private GradientDrawable rounded(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i2));
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scrollToEnd() {
        this.threadScroll.post(new Runnable() { // from class: com.thegwchr.fuzzy.SocialOverlay.45
            @Override // java.lang.Runnable
            public void run() {
                SocialOverlay.this.threadScroll.fullScroll(130);
            }
        });
    }

    private TextView section(String str) {
        TextView text = text(str, 11, DIM, true);
        text.setLetterSpacing(0.08f);
        text.setPadding(dp(10), dp(12), 0, dp(TAB_SETTINGS));
        return text;
    }

    private String seen(String str) {
        if (str == null || str.isEmpty() || "null".equals(str)) {
            return Tr.t(Tr.OFFLINE);
        }
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
            simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
            long currentTimeMillis = (System.currentTimeMillis() - simpleDateFormat.parse(str).getTime()) / 60000;
            return currentTimeMillis < 60 ? Tr.f(Tr.SEEN_MIN, Long.valueOf(Math.max(1L, currentTimeMillis))) : currentTimeMillis < 1440 ? Tr.f(Tr.SEEN_HOURS, Long.valueOf(currentTimeMillis / 60)) : Tr.f(Tr.SEEN_DAYS, Long.valueOf(currentTimeMillis / 1440));
        } catch (ParseException unused) {
            return Tr.t(Tr.OFFLINE);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select(int i) {
        if (i == this.tab) {
            return;
        }
        this.tab = i;
        int i2 = 0;
        while (i2 < this.tabs.size()) {
            TextView textView = this.tabs.get(i2);
            textView.setBackground(i2 == i ? rounded(-12829636, 20) : null);
            textView.setTextColor(i2 == i ? TEXT : -3092272);
            i2++;
        }
        this.content.removeAllViews();
        if (!signedIn()) {
            this.content.addView(centred(Tr.t(Tr.SIGN_IN_FIRST)));
            return;
        }
        openConversation = 0;
        if (i == 0) {
            buildFriends();
            return;
        }
        if (i == 1) {
            buildMessages(0);
            return;
        }
        if (i == 2) {
            buildAchievements();
        } else if (i == TAB_STORE) {
            buildStore();
        } else {
            buildSettings();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendMessage() {
        final String trim = this.composer.getText().toString().trim();
        if (trim.isEmpty() || openConversation == 0) {
            return;
        }
        this.composer.setText("");
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("body", trim);
            this.gwsc.call("POST", "/conversations/" + openConversation + "/messages", jSONObject, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.44
                final /* synthetic */ SocialOverlay this$0;

                {
                    this.this$0 = this;
                }

                @Override // com.thegwchr.fuzzy.GwscClient.Callback
                public void done(JSONObject jSONObject2, String str, int i) {
                    if (jSONObject2 == null) {
                        SocialToasts.notice(this.this$0.activity, str);
                        this.this$0.composer.setText(trim);
                    }
                }
            });
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showProfile(final int i) {
        this.profilePane.removeAllViews();
        this.profilePane.addView(dimLine("…"));
        this.gwsc.call("GET", "/users/" + i + "/profile", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.15
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i2) {
                if (this.this$0.tab == 0) {
                    int i3 = this.this$0.selected;
                    int i4 = i;
                    if (i3 == i4 || i4 == 0) {
                        this.this$0.profilePane.removeAllViews();
                        if (jSONObject == null) {
                            this.this$0.profilePane.addView(this.this$0.centred(str));
                        } else {
                            this.this$0.paintProfile(jSONObject);
                        }
                    }
                }
            }
        });
    }

    private boolean signedIn() {
        return (this.gwsc.host().isEmpty() || this.prefs.getString("token", "").isEmpty()) ? false : true;
    }

    private View smallButton(String str, boolean z, final Runnable runnable) {
        TextView text = text(str, 12, z ? -16777216 : TEXT, true);
        text.setPadding(dp(12), dp(6), dp(12), dp(6));
        text.setBackground(rounded(z ? -986896 : CARD_HI, 16));
        text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.50
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(6);
        text.setLayoutParams(layoutParams);
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void storeCard(String str, String str2, String str3, Runnable runnable) {
        LinearLayout card = card();
        card.setOrientation(0);
        card.setGravity(16);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.addView(text(str, 16, TEXT, true));
        linearLayout.addView(text(str2, 13, str3 == null ? GREEN : DIM, false));
        card.addView(linearLayout, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (str3 != null) {
            card.addView(pillButton(str3, true, runnable));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TEXT, -2);
        layoutParams.bottomMargin = dp(10);
        this.storeCards.addView(card, layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView text(CharSequence charSequence, int i, int i2, boolean z) {
        TextView textView = new TextView(this.activity);
        textView.setText(charSequence);
        textView.setTextColor(i2);
        textView.setTypeface(Typeface.create(z ? "sans-serif-medium" : "sans-serif", 0));
        textView.setTextSize(2, i);
        return textView;
    }

    private static String time(String str) {
        if (str != null && !str.isEmpty() && !"null".equals(str)) {
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss", Locale.US);
                simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
                return DateFormat.getTimeInstance(TAB_STORE).format(simpleDateFormat.parse(str));
            } catch (ParseException unused) {
            }
        }
        return "";
    }

    private static String titleCase(String str) {
        if (str.isEmpty()) {
            return str;
        }
        String lowerCase = str.toLowerCase(Locale.getDefault());
        return lowerCase.substring(0, 1).toUpperCase(Locale.getDefault()) + lowerCase.substring(1);
    }

    private String titleOf(JSONObject jSONObject) {
        return "group".equals(jSONObject.optString("kind")) ? jSONObject.optString("name") : other(jSONObject).optString("nickname");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleGroupForm() {
        if (this.groupForm.getVisibility() == 0) {
            this.groupForm.setVisibility(8);
            return;
        }
        this.groupForm.removeAllViews();
        this.groupForm.setVisibility(0);
        final EditText field = field(Tr.t(Tr.GROUP_NAME));
        this.groupForm.addView(field, fieldParams());
        final LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, dp(6), 0, dp(6));
        this.groupForm.addView(linearLayout);
        final ArrayList arrayList = new ArrayList();
        this.gwsc.call("GET", "/friends", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.46
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.Callback
            public void done(JSONObject jSONObject, String str, int i) {
                JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("friends");
                for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                    final JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                    final TextView text = this.this$0.text("□  " + optJSONObject.optString("nickname"), 14, SocialOverlay.TEXT, false);
                    text.setPadding(this.this$0.dp(6), this.this$0.dp(8), this.this$0.dp(6), this.this$0.dp(8));
                    final List list = arrayList;
                    text.setOnClickListener(new View.OnClickListener(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.46.1
                        final /* synthetic */ AnonymousClass46 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            Integer valueOf = Integer.valueOf(optJSONObject.optInt("rockstarId"));
                            boolean contains = list.contains(valueOf);
                            List list2 = list;
                            if (contains) {
                                list2.remove(valueOf);
                            } else {
                                list2.add(valueOf);
                            }
                            TextView textView = text;
                            StringBuilder sb = new StringBuilder();
                            sb.append(!contains ? "■  " : "□  ");
                            sb.append(optJSONObject.optString("nickname"));
                            textView.setText(sb.toString());
                        }
                    });
                    linearLayout.addView(text);
                }
            }
        });
        this.groupForm.addView(pillButton(Tr.t(Tr.NEW_GROUP), true, new Runnable(this) { // from class: com.thegwchr.fuzzy.SocialOverlay.47
            final /* synthetic */ SocialOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("name", field.getText().toString().trim()).put("rockstarIds", new JSONArray((Collection) arrayList));
                    this.this$0.gwsc.call("POST", "/conversations", jSONObject, new GwscClient.Callback() { // from class: com.thegwchr.fuzzy.SocialOverlay.47.1
                        @Override // com.thegwchr.fuzzy.GwscClient.Callback
                        public void done(JSONObject jSONObject2, String str, int i) {
                            if (jSONObject2 == null) {
                                SocialToasts.notice(AnonymousClass47.this.this$0.activity, str);
                                return;
                            }
                            AnonymousClass47.this.this$0.groupForm.setVisibility(8);
                            SocialOverlay.openConversation = jSONObject2.optInt("id");
                            AnonymousClass47.this.this$0.loadConversations(true);
                        }
                    });
                } catch (JSONException unused) {
                }
            }
        }));
    }

    void show() {
        this.dialog.show();
        GwscEvents.add(this.activity, this.events);
    }
}
