package com.thegwchr.fuzzy;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.SparseArray;
import com.thegwchr.fuzzy.Achievements;
import com.thegwchr.fuzzy.GwscClient;
import com.thegwchr.fuzzy.GwscEvents;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class SocialWatcher {
    private static final long POLL_MS = 20000;
    private static final long SIGNED_OUT_POLL_MS = 60000;
    static final int TOAST_FRIEND_ACCEPTED = 2;
    static final int TOAST_FRIEND_ONLINE = 0;
    static final int TOAST_FRIEND_REQUEST = 1;
    private boolean baseline;
    private final Context context;
    private boolean running;
    private final Sink sink;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Map<Integer, Boolean> online = new HashMap();
    private final Set<Integer> incoming = new HashSet();
    private final Set<Integer> outgoing = new HashSet();
    private final Runnable tick = new Runnable() { // from class: com.thegwchr.fuzzy.SocialWatcher.1
        @Override // java.lang.Runnable
        public void run() {
            SocialWatcher.this.poll();
        }
    };
    private final GwscEvents.Listener events = new GwscEvents.Listener() { // from class: com.thegwchr.fuzzy.SocialWatcher.2
        @Override // com.thegwchr.fuzzy.GwscEvents.Listener
        public void event(String str, JSONObject jSONObject) {
            String str2;
            if (SocialWatcher.this.running) {
                if ("friends".equals(str)) {
                    SocialWatcher.this.handler.removeCallbacks(SocialWatcher.this.tick);
                    SocialWatcher.this.handler.post(SocialWatcher.this.tick);
                    return;
                }
                if (!"message".equals(str) || jSONObject.optBoolean("deleted") || "system".equals(jSONObject.optString("kind"))) {
                    return;
                }
                if (jSONObject.optInt("sender") == SocialWatcher.this.context.getSharedPreferences("launcher", SocialWatcher.TOAST_FRIEND_ONLINE).getInt("rockstarId", SocialWatcher.TOAST_FRIEND_ONLINE) || jSONObject.optInt("conversationId") == SocialOverlay.openConversation) {
                    return;
                }
                StringBuilder sb = new StringBuilder();
                sb.append(jSONObject.optString("nickname"));
                if ("group".equals(jSONObject.optString("conversationKind"))) {
                    str2 = "  •  " + jSONObject.optString("conversationName");
                } else {
                    str2 = "";
                }
                sb.append(str2);
                String sb2 = sb.toString();
                String optString = jSONObject.optString("body");
                Sink sink = SocialWatcher.this.sink;
                if (optString.length() > 140) {
                    optString = optString.substring(SocialWatcher.TOAST_FRIEND_ONLINE, 140) + "…";
                }
                sink.toast(7, sb2, optString);
            }
        }
    };
    private long syncedLength = -1;

    interface Sink {
        void toast(int i, String str, String str2);
    }

    SocialWatcher(Context context, Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void poll() {
        if (this.running) {
            final GwscClient fromLauncherPrefs = GwscClient.fromLauncherPrefs(this.context);
            if (fromLauncherPrefs.host().isEmpty() || this.context.getSharedPreferences("launcher", TOAST_FRIEND_ONLINE).getString("token", "").isEmpty()) {
                this.handler.postDelayed(this.tick, SIGNED_OUT_POLL_MS);
            } else {
                fromLauncherPrefs.call("GET", "/friends", null, new GwscClient.Callback(this) { // from class: com.thegwchr.fuzzy.SocialWatcher.3
                    final /* synthetic */ SocialWatcher this$0;

                    {
                        this.this$0 = this;
                    }

                    @Override // com.thegwchr.fuzzy.GwscClient.Callback
                    public void done(JSONObject jSONObject, String str, int i) {
                        if (this.this$0.running) {
                            this.this$0.handler.postDelayed(this.this$0.tick, jSONObject == null ? SocialWatcher.SIGNED_OUT_POLL_MS : SocialWatcher.POLL_MS);
                            if (jSONObject != null) {
                                this.this$0.update(jSONObject);
                            }
                            if (jSONObject != null) {
                                this.this$0.syncAchievements(fromLauncherPrefs);
                            }
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncAchievements(GwscClient gwscClient) {
        if (Achievements.recordFile(this.context).length() == this.syncedLength) {
            return;
        }
        Achievements.sync(this.context, gwscClient, this.context.getSharedPreferences("launcher", TOAST_FRIEND_ONLINE).getInt("rockstarId", TOAST_FRIEND_ONLINE), new Achievements.Synced() { // from class: com.thegwchr.fuzzy.SocialWatcher.4
            @Override // com.thegwchr.fuzzy.Achievements.Synced
            public void done(SparseArray<Achievements.Unlock> sparseArray, boolean z) {
                if (z) {
                    SocialWatcher socialWatcher = SocialWatcher.this;
                    socialWatcher.syncedLength = Achievements.recordFile(socialWatcher.context).length();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void update(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("friends");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("incoming");
        JSONArray optJSONArray3 = jSONObject.optJSONArray("outgoing");
        HashSet hashSet = new HashSet();
        for (int i = TOAST_FRIEND_ONLINE; optJSONArray != null && i < optJSONArray.length(); i += TOAST_FRIEND_REQUEST) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                int optInt = optJSONObject.optInt("rockstarId");
                boolean optBoolean = optJSONObject.optBoolean("online");
                String optString = optJSONObject.optString("nickname");
                hashSet.add(Integer.valueOf(optInt));
                Boolean put = this.online.put(Integer.valueOf(optInt), Boolean.valueOf(optBoolean));
                if (this.baseline) {
                    if (this.outgoing.contains(Integer.valueOf(optInt))) {
                        this.sink.toast(TOAST_FRIEND_ACCEPTED, "Social Club", Tr.f(Tr.FRIEND_ACCEPTED, optString));
                    } else if (optBoolean && (put == null || !put.booleanValue())) {
                        this.sink.toast(TOAST_FRIEND_ONLINE, "Social Club", Tr.f(Tr.FRIEND_ONLINE, optString));
                    }
                }
            }
        }
        this.online.keySet().retainAll(hashSet);
        HashSet hashSet2 = new HashSet();
        for (int i2 = TOAST_FRIEND_ONLINE; optJSONArray2 != null && i2 < optJSONArray2.length(); i2 += TOAST_FRIEND_REQUEST) {
            JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i2);
            if (optJSONObject2 != null) {
                int optInt2 = optJSONObject2.optInt("rockstarId");
                hashSet2.add(Integer.valueOf(optInt2));
                if (this.baseline && !this.incoming.contains(Integer.valueOf(optInt2))) {
                    this.sink.toast(TOAST_FRIEND_REQUEST, "Social Club", Tr.f(Tr.FRIEND_REQUEST, optJSONObject2.optString("nickname")));
                }
            }
        }
        this.incoming.clear();
        this.incoming.addAll(hashSet2);
        this.outgoing.clear();
        for (int i3 = TOAST_FRIEND_ONLINE; optJSONArray3 != null && i3 < optJSONArray3.length(); i3 += TOAST_FRIEND_REQUEST) {
            JSONObject optJSONObject3 = optJSONArray3.optJSONObject(i3);
            if (optJSONObject3 != null) {
                this.outgoing.add(Integer.valueOf(optJSONObject3.optInt("rockstarId")));
            }
        }
        this.baseline = true;
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        this.handler.post(this.tick);
        GwscEvents.add(this.context, this.events);
    }

    void stop() {
        this.running = false;
        this.handler.removeCallbacks(this.tick);
        GwscEvents.remove(this.events);
    }
}
