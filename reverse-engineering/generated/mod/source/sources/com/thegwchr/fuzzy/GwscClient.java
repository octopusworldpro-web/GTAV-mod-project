package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.cert.X509Certificate;
import java.util.Properties;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSession;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import me.zhanghai.android.libarchive.ArchiveEntry;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class GwscClient {
    final String defaultHost;
    final String defaultName;
    final boolean defaultSelfSigned;
    private volatile boolean selfSigned;
    final String webUrl;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private volatile String host = "";
    private volatile String token = "";

    interface ApprovalCallback {
        void done(JSONObject jSONObject, String str, int i, boolean z);
    }

    interface Callback {
        void done(JSONObject jSONObject, String str, int i);
    }

    GwscClient(Context context) {
        Properties properties = new Properties();
        try {
            InputStream open = context.getAssets().open("gwsc.properties");
            try {
                properties.load(open);
                if (open != null) {
                    open.close();
                }
            } finally {
            }
        } catch (IOException unused) {
        }
        this.defaultName = properties.getProperty("SERVER_NAME", "GWSC");
        this.defaultHost = properties.getProperty("SERVER_HOST", "");
        this.webUrl = properties.getProperty("WEB_URL", "");
        this.defaultSelfSigned = !"0".equals(properties.getProperty("SELF_SIGNED_CERT", "1"));
    }

    static GwscClient fromLauncherPrefs(Context context) {
        GwscClient gwscClient = new GwscClient(context);
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher", 0);
        String trim = sharedPreferences.getString("server", "").trim();
        if (trim.isEmpty() || trim.equalsIgnoreCase(gwscClient.defaultHost)) {
            trim = gwscClient.defaultHost;
        }
        gwscClient.configure(trim, sharedPreferences.getBoolean("selfSigned", gwscClient.defaultSelfSigned));
        gwscClient.setToken(sharedPreferences.getString("token", ""));
        return gwscClient;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String readAll(InputStream inputStream) throws IOException {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[ArchiveEntry.AE_IFIFO];
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    String str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
                    inputStream.close();
                    return str;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void trustAnything(HttpsURLConnection httpsURLConnection) throws Exception {
        SSLContext sSLContext = SSLContext.getInstance("TLS");
        sSLContext.init(null, new TrustManager[]{new X509TrustManager() { // from class: com.thegwchr.fuzzy.GwscClient.3
            @Override // javax.net.ssl.X509TrustManager
            public void checkClientTrusted(X509Certificate[] x509CertificateArr, String str) {
            }

            @Override // javax.net.ssl.X509TrustManager
            public void checkServerTrusted(X509Certificate[] x509CertificateArr, String str) {
            }

            @Override // javax.net.ssl.X509TrustManager
            public X509Certificate[] getAcceptedIssuers() {
                return new X509Certificate[0];
            }
        }}, null);
        httpsURLConnection.setSSLSocketFactory(sSLContext.getSocketFactory());
        httpsURLConnection.setHostnameVerifier(new HostnameVerifier() { // from class: com.thegwchr.fuzzy.GwscClient.4
            @Override // javax.net.ssl.HostnameVerifier
            public boolean verify(String str, SSLSession sSLSession) {
                return true;
            }
        });
    }

    void call(String str, String str2, JSONObject jSONObject, final Callback callback) {
        callWithApproval(str, str2, jSONObject, new ApprovalCallback(this) { // from class: com.thegwchr.fuzzy.GwscClient.1
            final /* synthetic */ GwscClient this$0;

            {
                this.this$0 = this;
            }

            @Override // com.thegwchr.fuzzy.GwscClient.ApprovalCallback
            public void done(JSONObject jSONObject2, String str3, int i, boolean z) {
                callback.done(jSONObject2, str3, i);
            }
        });
    }

    void callWithApproval(final String str, final String str2, final JSONObject jSONObject, final ApprovalCallback approvalCallback) {
        final String str3 = this.host;
        final String str4 = this.token;
        final boolean z = this.selfSigned;
        this.worker.execute(new Runnable(this) { // from class: com.thegwchr.fuzzy.GwscClient.2
            final /* synthetic */ GwscClient this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                int i;
                String f;
                JSONObject jSONObject2 = null;
                boolean z2 = false;
                try {
                } catch (JSONException unused) {
                    i = 0;
                } catch (Exception e) {
                    e = e;
                    i = 0;
                }
                if (str3.isEmpty()) {
                    throw new IOException(Tr.t(Tr.NO_SERVER_SET));
                }
                HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://" + str3 + "/gwsc/api" + str2).openConnection();
                if (z && (httpURLConnection instanceof HttpsURLConnection)) {
                    GwscClient.trustAnything((HttpsURLConnection) httpURLConnection);
                }
                httpURLConnection.setConnectTimeout(5000);
                httpURLConnection.setReadTimeout(10000);
                httpURLConnection.setRequestMethod(str);
                httpURLConnection.setRequestProperty("Accept", "application/json");
                if (!str4.isEmpty()) {
                    httpURLConnection.setRequestProperty("Authorization", "Bearer " + str4);
                }
                JSONObject jSONObject3 = jSONObject;
                if (jSONObject3 != null) {
                    byte[] bytes = jSONObject3.toString().getBytes(StandardCharsets.UTF_8);
                    httpURLConnection.setDoOutput(true);
                    httpURLConnection.setRequestProperty("Content-Type", "application/json");
                    httpURLConnection.setFixedLengthStreamingMode(bytes.length);
                    OutputStream outputStream = httpURLConnection.getOutputStream();
                    try {
                        outputStream.write(bytes);
                        outputStream.close();
                    } finally {
                    }
                }
                i = httpURLConnection.getResponseCode();
                try {
                    InputStream errorStream = i >= 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream();
                    String readAll = errorStream == null ? "" : GwscClient.readAll(errorStream);
                    JSONObject jSONObject4 = readAll.isEmpty() ? new JSONObject() : new JSONObject(readAll);
                    if (i >= 400) {
                        f = jSONObject4.optString("error", Tr.f(Tr.SERVER_ANSWERED, Integer.valueOf(i)));
                        z2 = jSONObject4.optBoolean("approvalRequired", false);
                    } else {
                        f = null;
                        jSONObject2 = jSONObject4;
                    }
                } catch (JSONException unused2) {
                    f = Tr.f(Tr.NOT_GWSC, str3);
                    final String str5 = f;
                    final JSONObject jSONObject5 = jSONObject2;
                    final boolean z3 = z2;
                    final int i2 = i;
                    Handler handler = this.this$0.main;
                    final ApprovalCallback approvalCallback2 = approvalCallback;
                    handler.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.GwscClient.2.1
                        final /* synthetic */ AnonymousClass2 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            approvalCallback2.done(jSONObject5, str5, i2, z3);
                        }
                    });
                } catch (Exception e2) {
                    e = e2;
                    f = Tr.f(Tr.CANT_REACH, str3.isEmpty() ? Tr.t(Tr.THE_SERVER) : str3, e.getMessage());
                    final String str52 = f;
                    final JSONObject jSONObject52 = jSONObject2;
                    final boolean z32 = z2;
                    final int i22 = i;
                    Handler handler2 = this.this$0.main;
                    final ApprovalCallback approvalCallback22 = approvalCallback;
                    handler2.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.GwscClient.2.1
                        final /* synthetic */ AnonymousClass2 this$1;

                        {
                            this.this$1 = this;
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            approvalCallback22.done(jSONObject52, str52, i22, z32);
                        }
                    });
                }
                final String str522 = f;
                final JSONObject jSONObject522 = jSONObject2;
                final boolean z322 = z2;
                final int i222 = i;
                Handler handler22 = this.this$0.main;
                final ApprovalCallback approvalCallback222 = approvalCallback;
                handler22.post(new Runnable(this) { // from class: com.thegwchr.fuzzy.GwscClient.2.1
                    final /* synthetic */ AnonymousClass2 this$1;

                    {
                        this.this$1 = this;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        approvalCallback222.done(jSONObject522, str522, i222, z322);
                    }
                });
            }
        });
    }

    void configure(String str, boolean z) {
        this.host = str;
        this.selfSigned = z;
    }

    String host() {
        return this.host;
    }

    HttpURLConnection open(String str) throws Exception {
        if (this.host.isEmpty()) {
            throw new IOException(Tr.t(Tr.NO_SERVER_SET));
        }
        if (!str.startsWith("/gwsc/")) {
            str = "/gwsc/api" + str;
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://" + this.host + str).openConnection();
        if (this.selfSigned && (httpURLConnection instanceof HttpsURLConnection)) {
            trustAnything((HttpsURLConnection) httpURLConnection);
        }
        if (!this.token.isEmpty()) {
            httpURLConnection.setRequestProperty("Authorization", "Bearer " + this.token);
        }
        return httpURLConnection;
    }

    void setToken(String str) {
        if (str == null) {
            str = "";
        }
        this.token = str;
    }

    String token() {
        return this.token;
    }
}
