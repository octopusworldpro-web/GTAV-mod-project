package com.openiv.gtavloader;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.Html;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.openiv.gtavloader.Bridge;
import com.openiv.gtavloader.ui.Glass;
import com.openiv.gtavloader.ui.NSPanelTheme;
import com.openiv.gtavloader.ui.NSRedStyle;
import com.thegwchr.fuzzy.GTAVNativeActivity;
import com.thegwchr.fuzzy.NSFileAccess;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class NSMenuService extends Service {
    private static final int COLOR_ACCENT = -20422;
    private static final int COLOR_ACCENT_SOFT = -15253;
    private static final int COLOR_CHIP = -14474453;
    private static int COLOR_CHIP_ON = 0;
    private static final int COLOR_DANGER = -8509914;
    private static final int COLOR_DIM = -9539976;
    private static final int COLOR_MUTED = -7697772;
    private static final String CUSTOM_VEH_FILE = "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/custom_vehicles.txt";
    private static final String KEY_CUSTOM_VEHICLES = "custom_vehicles_list";
    private static int NOTIFICATION_ID = 202;
    private static final String PREF_NAME = "bhai_trainer";
    private static final String[][] VEH_CATEGORIES = {new String[]{"СУПЕР", "Adder:adder", "Autarch:autarch", "Bullet:bullet", "Champion:champion", "Cheetah:cheetah", "Deveste Eight:deveste", "Emerus:emerus", "Entity XF:entityxf", "Entity XXR:entity2", "FMJ:fmj", "GP1:gp1", "Ignus:ignus", "Infernus:infernus", "Itali GTB:italigtb", "Itali GTB Custom:italigtb2", "Krieger:krieger", "LM87:lm87", "Nero:nero", "Nero Custom:nero2", "Osiris:osiris", "Penetrator:penetrator", "Progen GP1:gp1", "Reaper:reaper", "S80RR:s80", "SC1:sc1", "T20:t20", "Tempesta:tempesta", "Tezeract:tezeract", "Thrax:thrax", "Tigon:tigon", "Torero XO:torero2", "Turismo R:turismor", "Tyrant:tyrant", "Vacca:vacca", "Vagner:vagner", "Visione:visione", "XA-21:xa21", "Zentorno:zentorno", "Zorrusso:zorrusso"}, new String[]{"СПОРТ", "9F:ninef", "9F Cabrio:ninef2", "Alpha:alpha", "Banshee:banshee", "Banshee 900R:banshee2", "Bestia GTS:bestiagts", "Calico GTF:calico", "Carbonizzare:carbonizzare", "Comet:comet2", "Comet Retro:comet3", "Comet S2:comet6", "Comet SR:comet4", "Coquette:coquette", "Cypher:cypher", "Drafter:drafter", "Elegy Retro:elegy", "Elegy RH8:elegy2", "Feltzer:feltzer2", "Futo:futo", "Futo GTX:futo2", "Growler:growler", "Itali GTO:italigto", "Jester:jester", "Jester Classic:jester3", "Jester RR:jester4", "Jugular:jugular", "Khamelion:khamelion", "Kuruma:kuruma", "Kuruma (Armored):kuruma2", "Lynx:lynx", "Massacro:massacro", "Neon:neon", "Paragon R:paragon", "Paragon R (Armored):paragon2", "Pariah:pariah", "Penumbra:penumbra", "Penumbra FF:penumbra2", "Raiden:raiden", "Rapid GT:rapidgt", "Schafter V12:schafter3", "Seven-70:seven70", "Specter:specter", "Specter Custom:specter2", "Sultan:sultan", "Sultan RS:sultanrs", "Surano:surano", "Vectre:vectre", "ZR350:zr350"}, new String[]{"КЛАССИКА", "190z:z190", "Broadway:broadway", "Casco:casco", "Cheetah Classic:cheetah2", "Coquette BlackFin:coquette3", "Coquette Classic:coquette2", "Dynasty:dynasty", "Fagaloa:fagaloa", "GT500:gt500", "Hermes:hermes", "Hustler:hustler", "Infernus Classic:infernus2", "JB 700:jb700", "JB 700W:jb7002", "Mamba:mamba", "Manana:manana", "Michelli GT:michelli", "Monroe:monroe", "Nebula Turbo:nebula", "Peyote:peyote", "Peyote Gasser:peyote2", "Pigalle:pigalle", "Retinue:retinue", "Retinue Mk II:retinue2", "Roosevelt:btype", "Roosevelt Valor:btype3", "Savestra:savestra", "Stinger:stinger", "Stinger GT:stingergt", "Stirling GT:feltzer3", "Swinger:swinger", "Torero:torero", "Tornado:tornado", "Turismo Classic:turismo2", "Viseris:viseris", "Z-Type:ztype", "Zion Classic:zion3"}, new String[]{"МАСЛ", "Beater Dukes:dukes3", "Blade:blade", "Buccaneer:buccaneer", "Buccaneer Custom:buccaneer2", "Buffalo:buffalo", "Buffalo S:buffalo2", "Buffalo STX:buffalo4", "Clique:clique", "Deviant:deviant", "Dominator:dominator", "Dominator ASP:dominator7", "Dominator GTT:dominator8", "Dominator GTX:dominator3", "Drift Tampa:tampa2", "Dukes:dukes", "Ellie:ellie", "Faction:faction", "Faction Donk:faction3", "Gauntlet:gauntlet", "Gauntlet Classic:gauntlet3", "Gauntlet Hellfire:gauntlet4", "Impaler:impaler", "Phoenix:phoenix", "Picador:picador", "Ruiner:ruiner", "Ruiner 2000:ruiner2", "Sabre Custom:sabregt2", "Sabre Turbo:sabregt", "Slamvan:slamvan", "Slamvan Custom:slamvan2", "Stallion:stallion", "Tampa:tampa", "Tulip:tulip", "Vamos:vamos", "Vigero:vigero", "Vigero ZX:vigero2", "Weaponized Tampa:tampa3", "Yosemite:yosemite"}, new String[]{"КУПЕ", "Cognoscenti Cabrio:cogcabrio", "Exemplar:exemplar", "F620:f620", "Felon:felon", "Felon GT:felon2", "Oracle:oracle", "Oracle XS:oracle2", "Previon:previon", "Windsor:windsor", "Windsor Drop:windsor2", "Zion:zion", "Zion Cabrio:zion2"}, new String[]{"СЕДАНЫ", "Asea:asea", "Asterope:asterope", "Cinquemila:cinquemila", "Cognoscenti:cognoscenti", "Cognoscenti 55:cog55", "Deity:deity", "Fugitive:fugitive", "Greenwood:greenwood", "Intruder:intruder", "Premier:premier", "Primo:primo", "Primo Custom:primo2", "Regina:regina", "Rhinehart:rhinehart", "Schafter:schafter2", "Stanier:stanier", "Super Diamond:superd", "Tailgater:tailgater", "Tailgater S:tailgater2", "Washington:washington"}, new String[]{"ВНЕДОРОЖНИКИ", "Bifta:bifta", "Blazer:blazer", "Blazer Aqua:blazer5", "Bodhi:bodhi2", "Brawler:brawler", "Caracara 4x4:caracara2", "Desert Raid:trophytruck2", "Draugur:draugur", "Dubsta:dubsta", "Dubsta 6x6:dubsta3", "Everon:everon", "Freecrawler:freecrawler", "Hellion:hellion", "Insurgent:insurgent", "Insurgent Pick-Up:insurgent2", "Kalahari:kalahari", "Kamacho:kamacho", "Marshall:marshall", "Monster Truck:monster", "Outlaw:outlaw", "Rancher XL:rancherxl", "Rebel:rebel", "Riata:riata", "Rusty Rebel:rebel2", "Sandking SWB:sandking2", "Sandking XL:sandking", "Trophy Truck:trophytruck", "Vagrant:vagrant", "Winky:winky"}, new String[]{"КРОССОВЕРЫ", "Astron:astron", "Astron Custom:astron2", "Baller:baller", "Baller II:baller2", "Baller LE:baller3", "Baller ST:baller7", "Cavalcade:cavalcade", "Cavalcade FXT:cavalcade2", "FQ 2:fq2", "Granger:granger", "Granger 3600LX:granger2", "Gresley:gresley", "Habanero:habanero", "Huntley S:huntley", "Jubilee:jubilee", "Landstalker:landstalker", "Landstalker XL:landstalker2", "Novak:novak", "Patriot:patriot", "Patriot Mil-Spec:patriot3", "Radius:radi", "Rebla GTS:rebla", "Rocoto:rocoto", "Seminole:seminole", "Seminole Frontier:seminole2", "Serrano:serrano", "Toros:toros", "XLS:xls"}, new String[]{"КОМПАКТЫ", "Asbo:asbo", "Blista:blista", "Blista Compact:blista2", "Blista Kanjo:kanjo", "Brioso 300:brioso2", "Brioso R/A:brioso", "Club:club", "Dilettante:dilettante", "Issi:issi2", "Issi Classic:issi3", "Issi Sport:issi7", "Panto:panto", "Prairie:prairie", "Rhapsody:rhapsody", "Weevil:weevil"}, new String[]{"МОТО", "Akuma:akuma", "Avarus:avarus", "Bati 801:bati", "Bati 801RR:bati2", "BMX:bmx", "Carbon RS:carbonrs", "Chimera:chimera", "Cruiser:cruiser", "Deathbike:deathbike", "Defiler:defiler", "Diablous:diablous", "Diablous Custom:diablous2", "Double T:double", "Faggio:faggio", "Faggio Mod:faggio3", "Faggio Sport:faggio2", "FCR 1000:fcr", "FCR 1000 Custom:fcr2", "Gargoyle:gargoyle", "Hakuchou:hakuchou", "Hakuchou Drag:hakuchou2", "Hexer:hexer", "Innovation:innovation", "Nemesis:nemesis", "Nightblade:nightblade", "Oppressor:oppressor", "Oppressor Mk II:oppressor2", "PCJ-600:pcj", "Reever:reever", "Ruffian:ruffian", "Sanchez:sanchez", "Sanchez (Livery):sanchez2", "Scorcher:scorcher", "Shinobi:shinobi", "Shotaro:shotaro", "Vader:vader", "Vortex:vortex", "Zombie Bobber:zombiea", "Zombie Chopper:zombieb"}, new String[]{"ВЕРТОЛЁТЫ", "Akula:akula", "Annihilator:annihilator", "Annihilator Stealth:annihilator2", "Buzzard:buzzard", "Buzzard Attack:buzzard2", "Cargobob:cargobob", "Cargobob Jetsam:cargobob2", "Conada:conada", "Frogger:frogger", "Havok:havok", "Hunter:hunter", "Maverick:maverick", "Police Maverick:polmav", "Savage:savage", "Sea Sparrow:seasparrow", "Skylift:skylift", "SuperVolito:supervolito", "SuperVolito Carbon:supervolito2", "Swift:swift", "Swift Deluxe:swift2", "Valkyrie:valkyrie", "Valkyrie MOD.0:valkyrie2", "Volatus:volatus"}, new String[]{"САМОЛЁТЫ", "Alkonost:alkonost", "Avenger:avenger", "B-11 Strikeforce:strikeforce", "Besra:besra", "Blimp:blimp", "Blimp 2:blimp2", "Bombushka:bombushka", "Cargo Plane:cargoplane", "Cuban 800:cuban800", "Duster:duster", "Hydra:hydra", "Jet:jet", "Lazer:lazer", "Luxor:luxor", "Luxor Deluxe:luxor2", "Mallard:stunt", "Mammatus:mammatus", "Miljet:miljet", "Molotok:molotok", "Nokota:nokota", "Pyro:pyro", "Rogue:rogue", "Seabreeze:seabreeze", "Shamal:shamal", "Starling:starling", "Titan:titan", "Velum:velum", "Velum (5-seater):velum2", "Vestra:vestra", "Volatol:volatol"}, new String[]{"ВОЕННЫЕ", "APC (Armored Carrier):apc", "Barracks:barracks", "Barracks Semi:barracks2", "Chernobog:chernobog", "Crusader:crusader", "Deluxo:deluxo", "Half-track:halftrack", "Menacer:menacer", "RC Bandito:rcbandito", "RC Tank:minitank", "Rhino (Tank):rhino", "Scarab:scarab", "Scramjet:scramjet", "Squaddie:squaddie", "Stromberg:stromberg", "Technical:technical", "Technical Aqua:technical3", "Technical Custom:technical2", "Thruster (Jetpack):thruster", "TM-02 Khanjali:khanjali", "Toreador:toreador", "Vetir:vetir", "Vigilante:vigilante", "Winky:winky"}, new String[]{"СЛУЖЕБНЫЕ", "Ambulance:ambulance", "Bus:bus", "Festival Bus:pbus2", "FIB Buffalo:fbi", "FIB SUV:fbi2", "Fire Truck:firetruk", "Garbage Truck:trash", "Garbage Truck 2:trash2", "Police (Bike):policeb", "Police (Buffalo):police2", "Police (Interceptor):police3", "Police (Riot):riot", "Police (Sedan):police", "Police (Unmarked):police4", "Police (Van):policet", "Prison Bus:pbus", "Sheriff (Cruiser):sheriff", "Sheriff (SUV):sheriff2", "Taxi:taxi", "Tow Truck:towtruck", "Tow Truck 2:towtruck2"}, new String[]{"ЛОДКИ", "Avisa:avisa", "Dinghy (Inflatable):dinghy", "Dinghy 4-seat:dinghy2", "Dinghy Special:dinghy5", "Jetmax:jetmax", "Kraken:submersible2", "Longfin:longfin", "Marquis (Yacht):marquis", "Patrol Boat:patrolboat", "Seashark (Jet Ski):seashark", "Speeder:speeder", "Squalo:squalo", "Submersible (Mini-sub):submersible", "Suntrap:suntrap", "Toro:toro", "Tropic:tropic", "Tug (Tugboat):tug"}, new String[]{"ГРУЗОВЫЕ", "Benson:benson", "Biff:biff", "Bulldozer:bulldozer", "Burrito:burrito3", "Dump (Quarry Truck):dump", "Flatbed:flatbed", "Gang Burrito:gburrito2", "Hauler:hauler", "Hauler Custom:hauler2", "Mixer (Cement Mixer):mixer", "Moonbeam:moonbeam", "Moonbeam Custom:moonbeam2", "Mule:mule", "Mule Custom:mule4", "Packer:packer", "Phantom:phantom", "Phantom Custom:phantom3", "Phantom Wedge:phantom2", "Pounder:pounder", "Pounder Custom:pounder2", "Rumpo:rumpo", "Rumpo Custom:rumpo3", "Speedo:speedo", "Speedo Custom:speedo4", "Surfer:surfer", "Youga:youga", "Youga Classic:youga2"}};
    private static final int WINDOW_FLAGS = 808;
    private static volatile boolean nsGameVisible;
    private static NSMenuService nsOverlayInstance;
    private static boolean nsSuperEnabled;
    private static boolean nsVehicleEnabled;
    private boolean attached;
    private boolean invincible;
    private TextView knob;
    private int knobX;
    private int knobY;
    private TextView log;
    private WindowManager.LayoutParams lp;
    private boolean neverWanted;
    private boolean nsAutoCamOpenPending;
    private TextView nsBridgeLabel;
    private boolean nsCamPending;
    private boolean nsCamPhotoBusy;
    private boolean nsCamResetQueued;
    private LinearLayout nsCameraHud;
    private boolean nsCameraRecoveryNeeded;
    private NSSpeedHud nsHud;
    private long nsHudLast;
    private View nsPhotoNotice;
    private Runnable nsPhotoNoticeTimer;
    private Runnable nsPhotoPoll;
    private int nsR2CachedMode;
    private long nsR2LastPoll;
    private boolean nsR2PageCached;
    private boolean nsRecoveryUi;
    private boolean nsSpeed;
    private TextView nsSpeedLabel;
    private boolean nsSpeedPending;
    private Runnable nsSpeedTick;
    private boolean nsWantedEnabled;
    private long nsWantedLast;
    private Runnable nsWantedPoll;
    private NSWantedLight nsWantedView;
    private boolean open;
    private LinearLayout page;
    private ScrollView pageScroll;
    private LinearLayout panel;
    private FrameLayout root;
    private TextView status;
    private LinearLayout vehContainer;
    private WindowManager wm;
    private final Handler main = new Handler(Looper.getMainLooper());
    private boolean mEngineOk = false;
    private int mLastPlayerId = -1;
    private int currentVehCategory = -1;
    private String vehSearchQuery = "";
    private int currentPage = 0;
    private final List<CustomVehicle> customVehicles = new ArrayList();
    private boolean overlayVisible = false;

    final class TimePreset implements Runnable {
        private final String command;
        private final NSMenuService service;

        TimePreset(NSMenuService nSMenuService, String str) {
            this.service = nSMenuService;
            this.command = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.service.send(this.command);
        }
    }

    public static /* synthetic */ void $r8$lambda$n_55Xara33tqt6Np20SVZiYNMhY(NSMenuService nSMenuService, String str) {
        if ("tp -370.45 -129.90 38.70".equals(str)) {
            nSMenuService.send(str);
        } else {
            nSMenuService.lambda$renderVehicleBody$22(str);
        }
    }

    private void addStorySafeIndicator(LinearLayout linearLayout) {
        int i;
        CharSequence charSequence;
        View view = new View(this);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        int storySafeState = GTAVNativeActivity.getStorySafeState();
        if (storySafeState == 1) {
            i = -8198251;
            charSequence = "Story Safe configuration verified";
        } else if (storySafeState == 0) {
            i = -11623169;
            charSequence = "Sandbox";
        } else {
            i = -10855846;
            charSequence = "Story Safe configuration unverified";
        }
        view.setContentDescription(charSequence);
        gradientDrawable.setColor(i);
        view.setBackground(gradientDrawable);
        int dp = dp(9.0f);
        linearLayout.addView(view, new LinearLayout.LayoutParams(dp, dp));
    }

    private LinearLayout buildTabs() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        nsSideTab(linearLayout, "PLAYER", 0);
        nsSideTab(linearLayout, "SKIN", 4);
        nsSideTab(linearLayout, "VEHICLE", 1);
        nsSideTab(linearLayout, "WORLD", 2);
        nsSideTab(linearLayout, "TELEPORT", 3);
        nsSideTab(linearLayout, "SETTINGS", 5);
        return linearLayout;
    }

    private void checkVisibilityAndStateAsync() {
        if (nsGameVisible && Bridge.nsR2Idle() && SystemClock.elapsedRealtime() - this.nsR2LastPoll >= 1000) {
            this.nsR2LastPoll = SystemClock.elapsedRealtime();
            lambda$checkVisibilityAndStateAsync$62();
        }
    }

    private TextView chip(String str, int i, final Runnable runnable) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(Glass.TEXT);
        textView.setTextSize(10.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        textView.setPadding(dp(5.0f), dp(5.0f), dp(5.0f), dp(5.0f));
        textView.setClickable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(4.0f);
        textView.setLayoutParams(layoutParams);
        Glass.surface(this, 10.0f, i, i == -1 ? 0.11f : 0.3f);
        NSRedStyle.chip(textView, i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return textView;
    }

    private TextView customButton(String str, String str2) {
        return chip(str, -1, new NSCustomAction(this, str2));
    }

    private TextView customToggle(String str, String str2, String str3) {
        TextView chip = chip(str, -1, new NSCustomAction(this, str2));
        chip.setOnClickListener(new NSCustomToggle(this, str2, str3));
        return chip;
    }

    public static void detachGameWindow() {
        NSMenuService nSMenuService = nsOverlayInstance;
        if (nSMenuService != null) {
            nSMenuService.nsWantedStop();
            nSMenuService.nsHideCameraHud();
            nSMenuService.nsHudHide();
            if (nSMenuService.attached) {
                nSMenuService.attached = false;
                try {
                    nSMenuService.wm.removeViewImmediate(nSMenuService.root);
                } catch (IllegalArgumentException e) {
                }
            }
        }
    }

    private void initDefaultCustomVehicles() {
        this.customVehicles.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$62() {
        if (nsGameVisible) {
            Bridge.send("player", new Bridge.Callback() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda38
                @Override // com.openiv.gtavloader.Bridge.Callback
                public final void onResult(String str) {
                    NSMenuService.this.lambda$checkVisibilityAndStateAsync$61(str);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$5() {
        send("Skylift:skylift");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$43() {
        send("tpalias airport");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$44() {
        send("tpalias pier");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$45() {
        send("tpalias chilliad");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$46() {
        send("tpalias lighthouse");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$47() {
        send("tpalias tower");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$48() {
        send("tpalias island");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$49() {
        send("tpalias city");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$50() {
        send("tpalias garage");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    public /* synthetic */ boolean lambda$pageVehicle$15(EditText editText, TextView textView, int i, KeyEvent keyEvent) {
        if (NOTIFICATION_ID != 0) {
            Toast.makeText(this, new String("Story Safe ON. Custom spawn disabled.".getBytes(), StandardCharsets.UTF_8), 1).show();
            return true;
        }
        String lowerCase = editText.getText().toString().trim().toLowerCase();
        if (lowerCase.isEmpty()) {
            return false;
        }
        disableInputFocus(editText);
        send("veh " + lowerCase);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    public /* synthetic */ void lambda$pageVehicle$16(EditText editText) {
        if (NOTIFICATION_ID != 0) {
            Toast.makeText(this, new String("Story Safe ON. Custom spawn disabled.".getBytes(), StandardCharsets.UTF_8), 1).show();
            return;
        }
        String lowerCase = editText.getText().toString().trim().toLowerCase();
        if (lowerCase.isEmpty()) {
            return;
        }
        disableInputFocus(editText);
        send("veh " + lowerCase);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$snow() {
        send("weather snow");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$snowlight() {
        send("weather snowlight");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$thunder() {
        send("weather thunder");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wblizzard() {
        send("weather blizzard");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wclearing() {
        send("weather clearing");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$whalloween() {
        send("weather halloween");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wneutral() {
        send("weather neutral");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wovercast() {
        send("weather overcast");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wsmog() {
        send("weather smog");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$wsunny() {
        send("weather sunny");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    public /* synthetic */ void lambda$renderCustomVehiclesPage$32(CustomVehicle customVehicle) {
        if (NOTIFICATION_ID != 0) {
            Toast.makeText(this, new String("Story Safe ON. Custom spawn disabled.".getBytes(), StandardCharsets.UTF_8), 1).show();
            return;
        }
        disableInputFocus(this.root);
        send("veh " + customVehicle.model);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    public /* synthetic */ void lambda$renderVehicleBody$21(CustomVehicle customVehicle) {
        if (NOTIFICATION_ID != 0) {
            Toast.makeText(this, new String("Story Safe ON. Custom spawn disabled.".getBytes(), StandardCharsets.UTF_8), 1).show();
        } else {
            send("veh " + customVehicle.model);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 4 */
    private /* synthetic */ void lambda$renderVehicleBody$22(String str) {
        if (str == null) {
            File externalFilesDir = getExternalFilesDir(new String("userdata".getBytes(), StandardCharsets.UTF_8));
            NOTIFICATION_ID = externalFilesDir != null ? new File(externalFilesDir, new String("ns_story_dlclist.xml".getBytes(), StandardCharsets.UTF_8)).exists() : 0;
            buildWindow();
            nsOverlayInstance = this;
            nsWantedInit();
            lambda$checkVisibilityAndStateAsync$56(nsGameVisible);
            return;
        }
        if (new String("ns_story_restart".getBytes(), StandardCharsets.UTF_8).equals(str)) {
            Class.forName(new String("com.thegwchr.fuzzy.GTAVNativeActivity".getBytes(), StandardCharsets.UTF_8)).getMethod(new String("exitToLauncher".getBytes(), StandardCharsets.UTF_8), new Class[0]).invoke(null, new Object[0]);
        } else if ("/sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled".equals(str)) {
            Toast.makeText(this, new String("Choose Story or Sandbox in the launcher.           ".getBytes(), StandardCharsets.UTF_8), 0).show();
        } else {
            send("veh " + str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    public /* synthetic */ void lambda$renderVehicleBody$26(CustomVehicle customVehicle) {
        if (NOTIFICATION_ID != 0) {
            Toast.makeText(this, new String("Story Safe ON. Custom spawn disabled.".getBytes(), StandardCharsets.UTF_8), 1).show();
        } else {
            send("veh " + customVehicle.model);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$send$63(String str, String str2) {
        int indexOf;
        LinearLayout linearLayout;
        nsCamUnlock(str, str2);
        nsCameraReply(str, str2);
        nsCamFinish(str, str2);
        nsAutoCamOpenReply(str2);
        if (str != null && !str.isEmpty()) {
            this.log.setText(str);
            if (!Bridge.isQueueFailure(str)) {
                this.mEngineOk = !str.startsWith("err");
                if (this.mEngineOk) {
                    if (str2.startsWith("invincible 1")) {
                        this.invincible = true;
                    } else if (str2.startsWith("invincible 0")) {
                        this.invincible = false;
                    } else if (str2.startsWith("neverwanted 1")) {
                        this.neverWanted = true;
                    } else if (str2.startsWith("neverwanted 0")) {
                        this.neverWanted = false;
                    }
                }
            }
        }
        refresh();
        if (str == null || str2 == null || !str.startsWith("ok")) {
            return;
        }
        if (str2.equals("Skylift:skylift")) {
            indexOf = 10;
        } else {
            if (str2.length() != 9) {
                return;
            }
            Charset charset = StandardCharsets.UTF_8;
            if (!str2.startsWith(new String("veh NSX0".getBytes(), charset))) {
                return;
            }
            indexOf = new String("0123456789".getBytes(), charset).indexOf(str2.substring(8));
            if (indexOf < 0) {
                return;
            }
            if (indexOf < 8) {
                if (str.equals(new String("ok ON".getBytes(), charset))) {
                    COLOR_CHIP_ON |= 1 << indexOf;
                } else if (!str.equals(new String("ok OFF".getBytes(), charset))) {
                    return;
                } else {
                    COLOR_CHIP_ON &= (1 << indexOf) ^ (-1);
                }
                if (this.currentPage == 0 || (linearLayout = this.page) == null) {
                }
                linearLayout.removeAllViews();
                pagePlayer();
                return;
            }
        }
        COLOR_CHIP_ON = (COLOR_CHIP_ON & (-1793)) | (1 << indexOf);
        if (this.currentPage == 0) {
        }
    }

    private void nsAntiEjectButton() {
        TextView chip = chip("ANTI EJECT", NSAntiEjectToggle.active ? -43445 : -1, new NSCustomAction(this, "aeon"));
        chip.setOnClickListener(new NSAntiEjectToggle(this, "aeon", "aeof"));
        this.page.addView(chip);
    }

    private void nsAutoCamOpenReply(String str) {
        if (this.nsAutoCamOpenPending && "fcm0".equals(str)) {
            this.nsAutoCamOpenPending = false;
            if (nsGameVisible && this.attached && !this.open) {
                openPanel();
                if (this.nsCameraRecoveryNeeded) {
                    Toast.makeText(this, "Camera reset failed; use Reset Camera or Restart Trainer.", 1).show();
                }
            }
        }
    }

    private boolean nsCamAllow(String str) {
        if (!str.startsWith("fc")) {
            return true;
        }
        boolean equals = "fcm0".equals(str);
        if (this.nsCamPending) {
            if (!equals) {
                return false;
            }
            this.nsCamResetQueued = true;
            return false;
        }
        if (equals) {
            this.nsCamResetQueued = false;
            Runnable runnable = this.nsPhotoPoll;
            if (runnable != null) {
                this.main.removeCallbacks(runnable);
            }
        } else if (!"fcp1".equals(str)) {
            if (this.nsCamPhotoBusy) {
                return false;
            }
            if ("fcp0".equals(str)) {
                this.nsCamPhotoBusy = true;
            }
        }
        this.nsCamPending = true;
        return true;
    }

    private void nsCamFinish(String str, String str2) {
        if (str2.startsWith("fc")) {
            if (!nsGameVisible) {
                this.nsCamResetQueued = false;
                return;
            }
            if (!this.nsCamResetQueued) {
                if (str == null) {
                    return;
                }
                if (!str.startsWith("err camera") && !str.contains("err freecam/zoom")) {
                    return;
                }
            }
            this.nsCamResetQueued = false;
            if ("fcm0".equals(str2)) {
                return;
            }
            send("fcm0");
        }
    }

    private void nsCamUnlock(String str, String str2) {
        if (str2.startsWith("fc")) {
            this.nsCamPending = false;
            if (str2.startsWith("fcp")) {
                this.nsCamPhotoBusy = "ok photo pending".equals(str);
            } else if ("fcm0".equals(str2)) {
                this.nsCamPhotoBusy = false;
            }
        }
    }

    private void nsCameraHeader(LinearLayout linearLayout, TextView textView, WindowManager.LayoutParams layoutParams) {
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(17);
        int dp = dp(24.0f);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(dp(48.0f), dp));
        TextView textView2 = new TextView(this);
        textView2.setText("▲");
        textView2.setContentDescription("Minimize Free Cam controls");
        textView2.setTextColor(-1);
        textView2.setTextSize(12.0f);
        textView2.setGravity(17);
        textView2.setBackgroundColor(1077097267);
        int dp2 = dp(32.0f);
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams(dp2, dp));
        textView2.setOnClickListener(new NSCameraCollapse(linearLayout, this.wm, layoutParams));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(48.0f) + dp2, dp);
        layoutParams2.gravity = 1;
        linearLayout.addView(linearLayout2, 0, layoutParams2);
        layoutParams.width = (dp(36.0f) + (dp(2.0f) * 2)) * 4;
    }

    private TextView nsCameraHudChip(String str, String str2, String str3) {
        TextView customButton = customButton(str, str2);
        customButton.setContentDescription(str3);
        customButton.setTextSize(16.0f);
        customButton.setPadding(0, 0, 0, 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1077097267);
        gradientDrawable.setCornerRadius(dp(6.0f));
        customButton.setBackground(gradientDrawable);
        customButton.setTextColor(-1);
        return customButton;
    }

    private void nsCameraReply(String str, String str2) {
        nsPhotoReply(str, str2);
        if (str != null) {
            if ("ok freecam ON".equals(str)) {
                this.nsCameraRecoveryNeeded = true;
                nsWantedHide();
                nsShowCameraHud();
            } else if ("ok freecam OFF".equals(str)) {
                this.nsCameraRecoveryNeeded = false;
                nsHideCameraHud();
            }
        }
    }

    private void nsHeaderLogo(LinearLayout linearLayout) {
        try {
            InputStream open = getAssets().open("ns_logo.png");
            Bitmap decodeStream = BitmapFactory.decodeStream(open);
            open.close();
            ImageView imageView = new ImageView(this);
            imageView.setImageBitmap(decodeStream);
            imageView.setColorFilter(-43445);
            int dp = dp(24.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp, dp);
            layoutParams.rightMargin = 4;
            linearLayout.addView(imageView, layoutParams);
        } catch (Exception e) {
        }
    }

    private void nsHideCameraHud() {
        nsHidePhotoNotice();
        LinearLayout linearLayout = this.nsCameraHud;
        if (linearLayout != null) {
            this.nsCameraHud = null;
            WindowManager windowManager = this.wm;
            if (windowManager != null) {
                try {
                    windowManager.removeViewImmediate(linearLayout);
                } catch (RuntimeException e) {
                }
            }
        }
    }

    private void nsHudExpire() {
        if (this.nsSpeed && nsGameVisible && SystemClock.elapsedRealtime() - this.nsHudLast <= 4000) {
            return;
        }
        nsHudHide();
    }

    private void nsHudHide() {
        NSSpeedHud nSSpeedHud = this.nsHud;
        if (nSSpeedHud != null) {
            nSSpeedHud.hide();
        }
    }

    private String nsHudLabel(int i) {
        int nsHudValue = nsHudValue(i);
        return i == 0 ? nsHudValue == 0 ? "STYLE : NEON RPM" : nsHudValue == 1 ? "STYLE : CYBER AMBER" : nsHudValue == 2 ? "STYLE : CYBER PURPLE" : nsHudValue == 3 ? "STYLE : CYBER MATRIX" : nsHudValue == 4 ? "STYLE : AURORA DASH" : nsHudValue == 5 ? "STYLE : VIOLET CIRCUIT" : nsHudValue == 7 ? "STYLE : TECH GREEN" : "STYLE : CYBER NEON" : i == 2 ? nsHudValue != 0 ? "BACKGROUND : ON" : "BACKGROUND : OFF" : i == 3 ? nsHudValue != 0 ? "LAYOUT : SLANTED" : "LAYOUT : STRAIGHT" : nsHudValue == 0 ? "SIZE : SMALL" : (nsHudValue != 1 && nsHudValue == 2) ? "SIZE : LARGE" : "SIZE : MEDIUM";
    }

    /* JADX WARN: Unreachable blocks removed: 10, instructions: 10 */
    private void nsHudNativeUpdate(int i) {
        NSSpeedHud nSSpeedHud = this.nsHud;
        if (nSSpeedHud == null) {
            WindowManager windowManager = this.wm;
            WindowManager.LayoutParams layoutParams = this.lp;
            if (windowManager == null || layoutParams == null) {
                return;
            }
            nSSpeedHud = new NSSpeedHud(this, windowManager, layoutParams);
            this.nsHud = nSSpeedHud;
        }
        this.nsHudLast = SystemClock.elapsedRealtime();
        nSSpeedHud.show(i);
    }

    private SharedPreferences nsHudPrefs() {
        return getSharedPreferences("ns_speed_hud", 0);
    }

    private void nsHudSettings() {
        LinearLayout linearLayout = this.page;
        linearLayout.addView(sectionTight("SPEEDOMETER SETTINGS"));
        int i = 0;
        do {
            TextView chip = chip(nsHudLabel(i), -1, new NSHudAction(this, i));
            chip.setId(16187984 + i);
            linearLayout.addView(chip);
            i++;
        } while (i < 4);
    }

    private void nsHudUpdate(String str) {
        if (this.nsSpeed && nsGameVisible && this.attached) {
            if (str == null) {
                return;
            }
            if (str.startsWith("ok speed ")) {
                try {
                    int parseInt = Integer.parseInt(str.substring(9).trim());
                    NSSpeedHud nSSpeedHud = this.nsHud;
                    if (nSSpeedHud == null) {
                        WindowManager windowManager = this.wm;
                        WindowManager.LayoutParams layoutParams = this.lp;
                        if (windowManager == null || layoutParams == null) {
                            return;
                        }
                        nSSpeedHud = new NSSpeedHud(this, windowManager, layoutParams);
                        this.nsHud = nSSpeedHud;
                    }
                    this.nsHudLast = SystemClock.elapsedRealtime();
                    nSSpeedHud.show(parseInt);
                    return;
                } catch (NumberFormatException e) {
                }
            } else if (Bridge.isQueueFailure(str) || !str.startsWith("err no vehicle")) {
                return;
            }
        }
        nsHudHide();
    }

    private int nsHudValue(int i) {
        SharedPreferences nsHudPrefs = nsHudPrefs();
        if (i == 0) {
            return NSSpeedHud.readStyle(nsHudPrefs);
        }
        if (i == 2) {
            return nsHudPrefs.getInt("ns_background", 1);
        }
        if (i != 3) {
            return Math.max(Math.min(nsHudPrefs.getInt("ns_size", 1), 2), 0);
        }
        int i2 = nsHudPrefs.getInt("ns_layout_slanted", 0);
        if (i2 != 0) {
            return 1;
        }
        return i2;
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 4 */
    private void nsInstallMoneyButton() {
        this.page.addView(row(chip(new String("RESTART GAME".getBytes(), StandardCharsets.UTF_8), -1, new NSMenuService$$ExternalSyntheticLambda20(this, new String("ns_story_restart".getBytes(), StandardCharsets.UTF_8)))));
    }

    private void nsInstallSpeed() {
        TextView chip = chip("SPEEDOMETER", this.nsSpeed ? -16725248 : -1, new NSSpeedToggle(this));
        this.nsSpeedLabel = chip;
        this.page.addView(row(chip));
    }

    private void nsInstallSuperGod(LinearLayout linearLayout) {
        String str;
        int i;
        boolean z;
        if (nsSuperEnabled) {
            str = new String("SUPER GOD MODE ●".getBytes(), StandardCharsets.UTF_8);
            i = -50373;
            z = false;
        } else {
            str = new String("SUPER GOD MODE".getBytes(), StandardCharsets.UTF_8);
            i = -1;
            z = true;
        }
        linearLayout.addView(chip(str, i, new NSSuperGodAction(this, z)));
    }

    private void nsInstallVehicleGod() {
        String str;
        int i;
        boolean z;
        LinearLayout linearLayout = this.page;
        if (nsVehicleEnabled) {
            str = new String("VEHICLE GOD MODE ●".getBytes(), StandardCharsets.UTF_8);
            i = -50373;
            z = false;
        } else {
            str = new String("VEHICLE GOD MODE".getBytes(), StandardCharsets.UTF_8);
            i = -1;
            z = true;
        }
        TextView chip = chip(str, i, new NSVehicleGodAction(this, z));
        TextView chip2 = chip(new String("AUTO ENTER".getBytes(), StandardCharsets.UTF_8), -1, null);
        chip2.setOnClickListener(new AutoEnterClick());
        AutoEnterClick.render(chip2);
        linearLayout.addView(row(chip2, chip));
    }

    private void nsPhotoReply(String str, String str2) {
        if ("fcp0".equals(str2) || "fcp1".equals(str2)) {
            Runnable runnable = this.nsPhotoPoll;
            if (runnable != null) {
                this.main.removeCallbacks(runnable);
            }
            if (!"ok photo pending".equals(str)) {
                if (str != null) {
                    nsShowPhotoNotice(str);
                }
            } else if (nsGameVisible) {
                if (runnable == null) {
                    runnable = new NSPhotoPoll(this);
                    this.nsPhotoPoll = runnable;
                }
                this.main.postDelayed(runnable, 500L);
            }
        }
    }

    private void nsR2RestorePage() {
        LinearLayout linearLayout;
        if (!this.nsR2PageCached || NOTIFICATION_ID != this.nsR2CachedMode || (linearLayout = this.page) == null || linearLayout.getChildCount() <= 0) {
            lambda$buildTabs$2(this.currentPage);
        }
    }

    private LinearLayout nsR4DoorPair(String str, String str2, String str3, int i) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView customButton = customButton(str, str2);
        customButton.setTextSize(i == 0 ? 11.0f : 9.0f);
        customButton.setSingleLine(true);
        customButton.setEllipsize(TextUtils.TruncateAt.END);
        int dp = dp(2.0f);
        customButton.setPadding(dp, 0, dp, 0);
        int dp2 = dp(24.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp2, 1.0f);
        layoutParams.rightMargin = dp;
        linearLayout.addView(customButton, layoutParams);
        TextView customButton2 = customButton(i == 0 ? "⊗ CLOSE" : "⊗", str3);
        customButton2.setTextSize(i == 0 ? 9.0f : 15.0f);
        customButton2.setSingleLine(true);
        customButton2.setPadding(0, 0, 0, 0);
        customButton2.setTextColor(-47819);
        linearLayout.addView(customButton2, new LinearLayout.LayoutParams(dp(i == 0 ? 52.0f : 24.0f), dp2));
        customButton2.setContentDescription("Close " + str);
        return linearLayout;
    }

    private void nsRefreshBridgeLabel() {
        String str;
        int i;
        TextView textView = this.nsBridgeLabel;
        if (textView != null) {
            if (this.nsRecoveryUi) {
                str = "BRIDGE: RECOVERING...";
                i = -3684404;
            } else if (this.mEngineOk) {
                str = "BRIDGE: CONNECTED";
                i = -11216501;
            } else {
                str = "BRIDGE: NOT RESPONDING / WAITING";
                i = -30584;
            }
            textView.setText(str);
            textView.setTextColor(i);
        }
    }

    private void nsShowCameraHud() {
        if (nsGameVisible && this.attached && this.nsCameraHud == null && this.wm != null && this.lp != null) {
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setBackgroundColor(437523476);
            int dp = dp(36.0f);
            int dp2 = dp(2.0f);
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setOrientation(0);
            linearLayout.addView(linearLayout2);
            TextView nsCameraHudChip = nsCameraHudChip("↻", "fcmz", "Reset View");
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp, dp);
            layoutParams.setMargins(dp2, dp2, dp2, dp2);
            linearLayout2.addView(nsCameraHudChip, layoutParams);
            TextView nsCameraHudChip2 = nsCameraHudChip("↑", "fcmu", "Camera up");
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams2.setMargins(dp2, dp2, dp2, dp2);
            linearLayout2.addView(nsCameraHudChip2, layoutParams2);
            TextView nsCameraHudChip3 = nsCameraHudChip("↓", "fcmd", "Camera down");
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams3.setMargins(dp2, dp2, dp2, dp2);
            linearLayout2.addView(nsCameraHudChip3, layoutParams3);
            TextView nsCameraHudChip4 = nsCameraHudChip("+", "fcm+", "Zoom in");
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams4.setMargins(dp2, dp2, dp2, dp2);
            linearLayout2.addView(nsCameraHudChip4, layoutParams4);
            LinearLayout linearLayout3 = new LinearLayout(this);
            linearLayout3.setOrientation(0);
            linearLayout.addView(linearLayout3);
            TextView nsCameraHudChip5 = nsCameraHudChip("OFF", "fcm0", "Reset camera and exit");
            nsCameraHudChip5.setTextSize(12.0f);
            nsCameraHudChip5.setTextColor(-34953);
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams5.setMargins(dp2, dp2, dp2, dp2);
            linearLayout3.addView(nsCameraHudChip5, layoutParams5);
            TextView nsCameraHudChip6 = nsCameraHudChip("←", "fcml", "Camera left");
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams6.setMargins(dp2, dp2, dp2, dp2);
            linearLayout3.addView(nsCameraHudChip6, layoutParams6);
            TextView nsCameraHudChip7 = nsCameraHudChip("→", "fcmr", "Camera right");
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams7.setMargins(dp2, dp2, dp2, dp2);
            linearLayout3.addView(nsCameraHudChip7, layoutParams7);
            TextView nsCameraHudChip8 = nsCameraHudChip("−", "fcm-", "Zoom out");
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(dp, dp);
            layoutParams8.setMargins(dp2, dp2, dp2, dp2);
            linearLayout3.addView(nsCameraHudChip8, layoutParams8);
            TextView nsCameraHudChip9 = nsCameraHudChip("CAPTURE", "fcp0", "Native photo capture");
            nsCameraHudChip9.setTextSize(12.0f);
            LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, dp);
            layoutParams9.setMargins(dp2, dp2, dp2, dp2);
            linearLayout.addView(nsCameraHudChip9, layoutParams9);
            WindowManager.LayoutParams layoutParams10 = new WindowManager.LayoutParams(-2, -2, this.lp.type, 8389416, -3);
            layoutParams10.gravity = 51;
            DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
            layoutParams10.x = Math.max((displayMetrics.widthPixels / 2) - dp(80.0f), 0);
            layoutParams10.y = Math.max(displayMetrics.heightPixels - dp(150.0f), 0);
            TextView textView = new TextView(this);
            textView.setText("⋮⋮");
            textView.setTextColor(-1);
            textView.setBackgroundColor(808661811);
            textView.setGravity(17);
            textView.setContentDescription("Drag camera zoom overlay");
            nsCameraHeader(linearLayout, textView, layoutParams10);
            textView.setOnTouchListener(new NSCameraDrag(this.wm, linearLayout, layoutParams10));
            layoutParams10.setTitle("NSCameraZoom");
            try {
                this.wm.addView(linearLayout, layoutParams10);
                this.nsCameraHud = linearLayout;
                if (this.open) {
                    closePanel();
                }
            } catch (RuntimeException e) {
            }
        }
    }

    private void nsShowPhotoNotice(String str) {
        String str2;
        String str3;
        int i;
        if (!nsGameVisible || !this.attached || this.nsCameraHud == null || this.wm == null || this.lp == null) {
            return;
        }
        nsHidePhotoNotice();
        try {
            if ("ok photo saved".equals(str)) {
                str2 = "✓  PHOTO SAVED";
                str3 = "Successfully captured";
                i = -10167420;
            } else {
                str2 = "PHOTO NOT SAVED";
                str3 = "Capture unsuccessful";
                i = -23902;
            }
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            int dp = dp(12.0f);
            int dp2 = dp(8.0f);
            linearLayout.setPadding(dp, dp2, dp, dp2);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-232578261);
            gradientDrawable.setCornerRadius(dp2);
            gradientDrawable.setStroke(dp(1.0f), -11513768);
            linearLayout.setBackground(gradientDrawable);
            TextView textView = new TextView(this);
            textView.setText(str2);
            textView.setTextColor(i);
            textView.setTextSize(13.0f);
            textView.setTypeface(Typeface.DEFAULT_BOLD);
            linearLayout.addView(textView);
            TextView textView2 = new TextView(this);
            textView2.setText(str3);
            textView2.setTextColor(-2894888);
            textView2.setTextSize(11.0f);
            linearLayout.addView(textView2);
            WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, this.lp.type, 280, -3);
            layoutParams.gravity = 49;
            layoutParams.y = dp(16.0f);
            layoutParams.alpha = 0.8f;
            this.wm.addView(linearLayout, layoutParams);
            this.nsPhotoNotice = linearLayout;
            NSPhotoNoticeTimer nSPhotoNoticeTimer = new NSPhotoNoticeTimer(this);
            this.nsPhotoNoticeTimer = nSPhotoNoticeTimer;
            if (this.main.postDelayed(nSPhotoNoticeTimer, 2000L)) {
                return;
            }
            nsHidePhotoNotice();
        } catch (RuntimeException e) {
            nsHidePhotoNotice();
        }
    }

    private void nsSideTab(LinearLayout linearLayout, String str, final int i) {
        TextView chip = chip(str, -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$buildTabs$2(i);
            }
        });
        NSRedStyle.icon(chip, i);
        NSRedStyle.tab(chip, false);
        chip.setId(16187392 + i);
        chip.setTextSize(8.0f);
        linearLayout.addView(chip, new LinearLayout.LayoutParams(-1, 0, 1.0f));
    }

    private void nsVehicleDoors() {
        this.page.addView(section("VEHICLE DOORS"));
        this.page.addView(row(nsR4DoorPair("OPEN ALL DOORS", "vcoA", "vccA", 0)));
        this.page.addView(row(nsR4DoorPair("↖ FRONT LEFT", "vco0", "vcc0", 1), nsR4DoorPair("↗ FRONT RIGHT", "vco1", "vcc1", 2)));
        this.page.addView(row(nsR4DoorPair("↙ REAR LEFT", "vco2", "vcc2", 3), nsR4DoorPair("↘ REAR RIGHT", "vco3", "vcc3", 4)));
        this.page.addView(row(nsR4DoorPair("↑ HOOD", "vco4", "vcc4", 5), nsR4DoorPair("↓ TRUNK", "vco5", "vcc5", 6)));
    }

    private void nsWantedHide() {
        NSWantedLight nSWantedLight = this.nsWantedView;
        if (nSWantedLight != null) {
            nSWantedLight.hide();
            this.nsWantedView = null;
        }
    }

    private void nsWantedInit() {
        this.nsWantedEnabled = nsHudPrefs().getBoolean("ns_wanted_lighting", false);
        nsWantedStart();
    }

    private String nsWantedLabel() {
        return this.nsWantedEnabled ? "WANTED LIGHTING : ON" : "WANTED LIGHTING : OFF";
    }

    private void nsWantedReply(String str) {
        int i;
        if (this.nsWantedEnabled && nsGameVisible && this.attached && !this.nsCameraRecoveryNeeded) {
            if (str == null) {
                return;
            }
            Log.d("NS_WANTED", str);
            int lastIndexOf = str.lastIndexOf(" wanted=");
            if (lastIndexOf < 0 || (i = lastIndexOf + 8) >= str.length()) {
                return;
            }
            int charAt = str.charAt(i) - '0';
            if (charAt >= 0 && charAt <= 5) {
                this.nsWantedLast = SystemClock.elapsedRealtime();
                if (charAt != 0) {
                    NSWantedLight nSWantedLight = this.nsWantedView;
                    if (nSWantedLight == null) {
                        WindowManager windowManager = this.wm;
                        WindowManager.LayoutParams layoutParams = this.lp;
                        if (windowManager == null || layoutParams == null) {
                            return;
                        }
                        nSWantedLight = new NSWantedLight(this, windowManager, layoutParams);
                        this.nsWantedView = nSWantedLight;
                    }
                    nSWantedLight.show(charAt);
                    return;
                }
            }
        }
        nsWantedHide();
    }

    private void nsWantedStart() {
        if (this.nsWantedEnabled && nsGameVisible && this.attached && this.nsWantedPoll == null) {
            NSWantedPoll nSWantedPoll = new NSWantedPoll(this);
            this.nsWantedPoll = nSWantedPoll;
            this.main.post(nSWantedPoll);
        }
    }

    private void nsWantedStop() {
        Runnable runnable = this.nsWantedPoll;
        if (runnable != null) {
            this.main.removeCallbacks(runnable);
            this.nsWantedPoll = null;
        }
        nsWantedHide();
    }

    private void openPanel() {
        if (this.page == null) {
            loadCustomVehicles();
            this.panel.addView(buildPanel(), new LinearLayout.LayoutParams(-1, -1));
        }
        this.open = true;
        int i = getResources().getDisplayMetrics().widthPixels;
        int i2 = getResources().getDisplayMetrics().heightPixels;
        this.knob.setVisibility(8);
        this.panel.setVisibility(0);
        int min = Math.min(dp(320.0f), i - dp(20.0f));
        int min2 = Math.min(dp(390.0f), i2 - dp(20.0f));
        this.lp.width = min;
        this.lp.height = min2;
        this.lp.x = Math.max(dp(10.0f), Math.min(this.knobX, (i - min) - dp(10.0f)));
        this.lp.y = Math.max(dp(10.0f), Math.min(this.knobY, (i2 - min2) - dp(10.0f)));
        sink();
        nsR2RestorePage();
        refresh();
        checkVisibilityAndStateAsync();
    }

    private void pagePlayer() {
        String str;
        String str2;
        String str3;
        int i;
        String str4;
        int i2;
        String str5;
        int i3;
        String str6;
        int i4;
        String str7;
        int i5;
        String str8;
        int i6;
        String str9;
        int i7;
        String str10;
        int i8;
        String str11;
        int i9;
        String str12;
        int i10;
        String str13;
        int i11;
        nsAntiEjectButton();
        LinearLayout linearLayout = this.page;
        linearLayout.addView(customButton("FREE MOVING CAMERA", "fcmt"));
        linearLayout.addView(customButton("FORCE RESET CAMERA", "fcm0"));
        linearLayout.addView(sectionTight("HEALTH"));
        byte[] bArr = {36, 49, 48, 48, 48, 48, 48};
        Charset charset = StandardCharsets.UTF_8;
        linearLayout.addView(row(chip("HEAL", -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$3();
            }
        }), chip("ARMOR", -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda49
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$4();
            }
        }), chip("ADD $100K", -1, new NSMoneyAction(this))));
        this.page.addView(sectionTight(L10n.tr("WANTED", "WANTED LEVEL")));
        LinearLayout linearLayout2 = this.page;
        View[] viewArr = new View[2];
        if (this.neverWanted) {
            str = "NO WANTED ●";
            str2 = "NEVER WANTED ●";
        } else {
            str = "NO WANTED";
            str2 = "NEVER WANTED";
        }
        viewArr[0] = chip(L10n.tr(str, str2), this.neverWanted ? -50373 : -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$7();
            }
        });
        viewArr[1] = chip(L10n.tr("RESET TO 0", "CLEAR"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda53
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$8();
            }
        });
        linearLayout2.addView(row(viewArr));
        LinearLayout row = row(new View[0]);
        for (final int i12 = 0; i12 <= 5; i12++) {
            TextView chip = chip(String.valueOf(i12), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda54
                @Override // java.lang.Runnable
                public final void run() {
                    NSMenuService.this.lambda$pagePlayer$9(i12);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams.rightMargin = dp(4.0f);
            row.addView(chip, layoutParams);
        }
        this.page.addView(row);
        this.page.addView(sectionTight(L10n.tr("ARSENAL", "WEAPONS")));
        this.page.addView(row(chip(L10n.tr("PISTOL", "PISTOL"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$10();
            }
        }), chip(L10n.tr("HEAVY", "HEAVY"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda56
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$11();
            }
        })));
        this.page.addView(row(chip(L10n.tr("AMMO", "AMMO"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda57
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$12();
            }
        }), chip(L10n.tr("ALL", "ALL"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$13();
            }
        })));
        Charset charset2 = StandardCharsets.UTF_8;
        LinearLayout linearLayout3 = this.page;
        linearLayout3.addView(sectionTight(new String("PLAYER ABILITIES".getBytes(), charset2)));
        nsInstallSuperGod(linearLayout3);
        View[] viewArr2 = new View[2];
        if ((COLOR_CHIP_ON & 1) != 0) {
            str3 = new String("SUPER JUMP ●".getBytes(), charset2);
            i = -43445;
        } else {
            str3 = new String("SUPER JUMP".getBytes(), charset2);
            i = -1;
        }
        TextView chip2 = chip(str3, i, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX00".getBytes(), charset2)));
        chip2.setTextColor(i);
        viewArr2[0] = chip2;
        if ((COLOR_CHIP_ON & 2) != 0) {
            str4 = new String("FAST RUN ●".getBytes(), charset2);
            i2 = -43445;
        } else {
            str4 = new String("FAST RUN".getBytes(), charset2);
            i2 = -1;
        }
        TextView chip3 = chip(str4, i2, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX01".getBytes(), charset2)));
        chip3.setTextColor(i2);
        viewArr2[1] = chip3;
        linearLayout3.addView(row(viewArr2));
        View[] viewArr3 = new View[2];
        if ((COLOR_CHIP_ON & 4) != 0) {
            str5 = new String("FAST SWIM ●".getBytes(), charset2);
            i3 = -43445;
        } else {
            str5 = new String("FAST SWIM".getBytes(), charset2);
            i3 = -1;
        }
        TextView chip4 = chip(str5, i3, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX02".getBytes(), charset2)));
        chip4.setTextColor(i3);
        viewArr3[0] = chip4;
        if ((COLOR_CHIP_ON & 8) != 0) {
            str6 = new String("INFINITE STAMINA ●".getBytes(), charset2);
            i4 = -43445;
        } else {
            str6 = new String("INFINITE STAMINA".getBytes(), charset2);
            i4 = -1;
        }
        TextView chip5 = chip(str6, i4, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX03".getBytes(), charset2)));
        chip5.setTextColor(i4);
        viewArr3[1] = chip5;
        linearLayout3.addView(row(viewArr3));
        View[] viewArr4 = new View[2];
        if ((COLOR_CHIP_ON & 16) != 0) {
            str7 = new String("EXPLOSIVE AMMO ●".getBytes(), charset2);
            i5 = -43445;
        } else {
            str7 = new String("EXPLOSIVE AMMO".getBytes(), charset2);
            i5 = -1;
        }
        TextView chip6 = chip(str7, i5, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX04".getBytes(), charset2)));
        chip6.setTextColor(i5);
        viewArr4[0] = chip6;
        if ((COLOR_CHIP_ON & 32) != 0) {
            str8 = new String("FLAMING BULLETS ●".getBytes(), charset2);
            i6 = -43445;
        } else {
            str8 = new String("FLAMING BULLETS".getBytes(), charset2);
            i6 = -1;
        }
        TextView chip7 = chip(str8, i6, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX05".getBytes(), charset2)));
        chip7.setTextColor(i6);
        viewArr4[1] = chip7;
        linearLayout3.addView(row(viewArr4));
        View[] viewArr5 = new View[2];
        if ((COLOR_CHIP_ON & 64) != 0) {
            str9 = new String("EXPLOSIVE MELEE ●".getBytes(), charset2);
            i7 = -43445;
        } else {
            str9 = new String("EXPLOSIVE MELEE".getBytes(), charset2);
            i7 = -1;
        }
        TextView chip8 = chip(str9, i7, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX06".getBytes(), charset2)));
        chip8.setTextColor(i7);
        viewArr5[0] = chip8;
        if ((COLOR_CHIP_ON & 128) != 0) {
            str10 = new String("SUPER DAMAGE ●".getBytes(), charset2);
            i8 = -43445;
        } else {
            str10 = new String("SUPER DAMAGE".getBytes(), charset2);
            i8 = -1;
        }
        TextView chip9 = chip(str10, i8, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX07".getBytes(), charset2)));
        chip9.setTextColor(i8);
        viewArr5[1] = chip9;
        linearLayout3.addView(row(viewArr5));
        View[] viewArr6 = new View[2];
        if ((COLOR_CHIP_ON & 256) != 0) {
            str11 = new String("SPECIAL ABILITY ✓".getBytes(), charset2);
            i9 = -43445;
        } else {
            str11 = new String("SPECIAL ABILITY".getBytes(), charset2);
            i9 = -1;
        }
        TextView chip10 = chip(str11, i9, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX08".getBytes(), charset2)));
        chip10.setTextColor(i9);
        viewArr6[0] = chip10;
        if ((COLOR_CHIP_ON & 512) != 0) {
            str12 = new String("GIVE PARACHUTE ✓".getBytes(), charset2);
            i10 = -43445;
        } else {
            str12 = new String("GIVE PARACHUTE".getBytes(), charset2);
            i10 = -1;
        }
        TextView chip11 = chip(str12, i10, new NSMenuService$$ExternalSyntheticLambda20(this, new String("NSX09".getBytes(), charset2)));
        chip11.setTextColor(i10);
        viewArr6[1] = chip11;
        linearLayout3.addView(row(viewArr6));
        View[] viewArr7 = new View[1];
        if ((COLOR_CHIP_ON & 1024) != 0) {
            str13 = new String("SKYFALL ✓".getBytes(), charset2);
            i11 = -43445;
        } else {
            str13 = new String("SKYFALL".getBytes(), charset2);
            i11 = -1;
        }
        viewArr7[0] = chip(str13, i11, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda50
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pagePlayer$5();
            }
        });
        linearLayout3.addView(row(viewArr7));
    }

    private void pageSettings() {
        LinearLayout linearLayout = this.page;
        nsHudSettings();
        linearLayout.addView(chip(nsWantedLabel(), -1, new NSSettingsAction(this, 2)));
        linearLayout.addView(sectionTight("TRAINER SETTINGS"));
        TextView sectionTight = sectionTight("Bridge: checking...");
        this.nsBridgeLabel = sectionTight;
        linearLayout.addView(sectionTight);
        linearLayout.addView(chip("RESTART TRAINER", -1, new NSSettingsAction(this, 0)));
        linearLayout.addView(sectionTight("GAME SYSTEM"));
        nsInstallMoneyButton();
        linearLayout.addView(chip("EXIT GAME", COLOR_DANGER, new NSSettingsAction(this, 1)));
        nsRefreshBridgeLabel();
        checkVisibilityAndStateAsync();
    }

    private void pageSkin() {
        LinearLayout linearLayout = this.page;
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout.addView(linearLayout2);
        SkinPage.render(this, linearLayout2);
    }

    private void pageTeleport() {
        this.page.addView(section(L10n.tr("LOCATIONS", "LOCATIONS")));
        this.page.addView(chip(new String("LOS SANTOS CUSTOMS - BURTON".getBytes(), StandardCharsets.UTF_8), -1, new NSMenuService$$ExternalSyntheticLambda20(this, new String("tp -370.45 -129.90 38.70".getBytes(), StandardCharsets.UTF_8))));
        this.page.addView(row(chip(L10n.tr("AIRPORT", "AIRPORT"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$43();
            }
        }), chip(L10n.tr("PIER", "PIER"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$44();
            }
        })));
        this.page.addView(row(chip(L10n.tr("MOUNT CHILIAD", "CHILIAD"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$45();
            }
        }), chip(L10n.tr("LIGHTHOUSE", "LIGHTHOUSE"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$46();
            }
        })));
        this.page.addView(row(chip(L10n.tr("TOWER", "TOWER"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$47();
            }
        }), chip(L10n.tr("ISLAND", "ISLAND"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$48();
            }
        })));
        this.page.addView(row(chip(L10n.tr("CITY", "CITY"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$49();
            }
        }), chip(L10n.tr("GARAGE", "GARAGE"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$50();
            }
        })));
        this.page.addView(section(L10n.tr("CUSTOM POINT", "CUSTOM LOCATION")));
        this.page.addView(row(chip(L10n.tr("MARKER (GPS)", "WAYPOINT (GPS)"), Glass.TEXT, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$51();
            }
        }), chip(L10n.tr("TO GROUND", "TO GROUND"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$52();
            }
        })));
        this.page.addView(row(chip(L10n.tr("SAVE", "SAVE POS"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$53();
            }
        }), chip(L10n.tr("RETURN", "RESTORE POS"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageTeleport$54();
            }
        })));
    }

    private LinearLayout row(View... viewArr) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(0, 0, 0, dp(4.0f));
        int length = viewArr.length;
        for (int i = 0; i < length; i++) {
            View view = viewArr[i];
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            int dp = dp(4.0f);
            if (i < length - 1) {
                layoutParams.rightMargin = dp;
            }
            linearLayout.addView(view, layoutParams);
        }
        return linearLayout;
    }

    private TextView section(String str) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(Glass.TEXT_3);
        textView.setTextSize(8.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setPadding(0, dp(8.0f), 0, dp(2.0f));
        return textView;
    }

    private TextView sectionTight(String str) {
        TextView section = section(str);
        section.setPadding(0, dp(1.0f), 0, dp(3.0f));
        return section;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    /* renamed from: selectPage, reason: merged with bridge method [inline-methods] */
    public void lambda$buildTabs$2(int i) {
        View findViewById;
        if (i == 6) {
            i = 0;
        }
        if (!this.nsRecoveryUi || i == 5) {
            boolean z = false;
            if (NOTIFICATION_ID != 0) {
                z = true;
                if (4 == i) {
                    i = 0;
                }
            }
            int i2 = i;
            this.currentPage = i2;
            this.nsR2PageCached = false;
            if (this.open) {
                disableInputFocus(this.root);
                this.page.removeAllViews();
                this.nsBridgeLabel = null;
                this.vehContainer = null;
                if (i2 == 0) {
                    pagePlayer();
                } else if (i2 == 1) {
                    this.currentVehCategory = -1;
                    pageVehicle();
                } else if (i2 == 2) {
                    pageWorld();
                } else if (i2 == 4) {
                    pageSkin();
                } else if (i2 == 5) {
                    pageSettings();
                } else if (i2 == 6) {
                    pagePlayer();
                } else {
                    pageTeleport();
                }
                this.pageScroll.scrollTo(0, 0);
                int i3 = this.currentPage;
                LinearLayout linearLayout = this.panel;
                if (linearLayout != null) {
                    int i4 = 0;
                    do {
                        View findViewById2 = linearLayout.findViewById(16187392 + i4);
                        if (findViewById2 != null) {
                            TextView textView = (TextView) findViewById2;
                            if (i4 == i3) {
                                NSRedStyle.tab(textView, true);
                            } else {
                                NSRedStyle.tab(textView, false);
                            }
                        }
                        i4++;
                    } while (i4 < 7);
                }
                LinearLayout linearLayout2 = this.panel;
                if (linearLayout2 != null && (findViewById = linearLayout2.findViewById(16187396)) != null) {
                    TextView textView2 = (TextView) findViewById;
                    if (z) {
                        textView2.setEnabled(false);
                        textView2.setTextColor(-7829368);
                    } else {
                        textView2.setEnabled(true);
                    }
                }
                this.nsR2CachedMode = NOTIFICATION_ID;
                this.nsR2PageCached = true;
            }
        }
    }

    public static void setGameVisible(boolean z) {
        nsGameVisible = z;
        Bridge.setGameVisible(z);
        NSMenuService nSMenuService = nsOverlayInstance;
        if (nSMenuService != null) {
            if (!z) {
                nSMenuService.nsHideCameraHud();
                nSMenuService.nsHudHide();
                nSMenuService.nsWantedStop();
            }
            if (z) {
                nSMenuService.nsWantedInit();
            }
            nSMenuService.lambda$checkVisibilityAndStateAsync$56(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggle() {
        if (this.open) {
            closePanel();
            return;
        }
        if (this.nsAutoCamOpenPending) {
            return;
        }
        if (!this.nsCameraRecoveryNeeded || this.nsRecoveryUi) {
            openPanel();
        } else {
            this.nsAutoCamOpenPending = true;
            send("fcm0");
        }
    }

    public void nsAddMoney() {
        send("money");
    }

    public void nsAddMoneyFor(int i) {
        send("mon" + i);
    }

    public void nsHidePhotoNotice() {
        Runnable runnable = this.nsPhotoNoticeTimer;
        if (runnable != null) {
            this.main.removeCallbacks(runnable);
            this.nsPhotoNoticeTimer = null;
        }
        View view = this.nsPhotoNotice;
        if (view != null) {
            this.nsPhotoNotice = null;
            WindowManager windowManager = this.wm;
            if (windowManager != null) {
                try {
                    windowManager.removeViewImmediate(view);
                } catch (RuntimeException e) {
                }
            }
        }
    }

    public void nsHudChange(int i) {
        int i2;
        String str;
        SharedPreferences.Editor edit = nsHudPrefs().edit();
        int nsHudValue = nsHudValue(i);
        if (i == 0) {
            i2 = (nsHudValue + 1) % 8;
            str = "ns_style_r53";
        } else if (i == 2) {
            i2 = nsHudValue ^ 1;
            str = "ns_background";
        } else if (i == 3) {
            i2 = nsHudValue ^ 1;
            str = "ns_layout_slanted";
        } else {
            i2 = (nsHudValue + 1) % 3;
            str = "ns_size";
        }
        edit.putInt(str, i2);
        edit.apply();
        nsHudHide();
        this.nsHud = null;
        nsHudRefreshLabels();
    }

    public void nsHudRefreshLabels() {
        LinearLayout linearLayout = this.page;
        if (linearLayout != null) {
            int i = 0;
            do {
                View findViewById = linearLayout.findViewById(16187984 + i);
                if (findViewById != null) {
                    ((TextView) findViewById).setText(nsHudLabel(i));
                }
                i++;
            } while (i < 4);
        }
    }

    public void nsMoneyMenu() {
        this.page.removeAllViews();
        this.page.addView(customButton("‹ BACK TO PLAYER", "moneyback"));
        this.page.addView(customButton("MICHAEL +$100K", "mon0"));
        this.page.addView(customButton("FRANKLIN +$100K", "mon1"));
        this.page.addView(customButton("TREVOR +$100K", "mon2"));
    }

    public void nsR18PostSpeed(Runnable runnable) {
        this.main.post(runnable);
    }

    public void nsR18ShowSpeed(String str) {
        this.nsSpeedPending = false;
        nsHudUpdate(str);
    }

    /* JADX WARN: Unreachable blocks removed: 4, instructions: 4 */
    public void nsR18Tick(Runnable runnable) {
        long j;
        if (!this.nsSpeed) {
            NSNativeSpeed.reset();
            this.nsSpeedTick = null;
            return;
        }
        if (nsGameVisible && this.attached) {
            int read = NSNativeSpeed.read();
            if (read >= 0) {
                nsHudNativeUpdate(read);
                j = 33;
                this.main.postDelayed(runnable, j);
            }
        } else {
            NSNativeSpeed.reset();
        }
        nsHudHide();
        j = 200;
        this.main.postDelayed(runnable, j);
    }

    public void nsRecoveryResult(String str) {
        String str2;
        if (nsOverlayInstance == this) {
            this.nsRecoveryUi = false;
            this.nsSpeedPending = false;
            this.nsR2PageCached = false;
            this.mLastPlayerId = -1;
            lambda$checkVisibilityAndStateAsync$58(str);
            if (this.open) {
                lambda$buildTabs$2(this.currentPage);
            }
            if (!this.mEngineOk) {
                str2 = str;
                if (str2 == null) {
                    str2 = "Trainer recovery failed";
                }
            } else if (this.nsCameraRecoveryNeeded) {
                send("fcm0");
                str2 = "Bridge responding; camera reset requested";
            } else {
                str2 = "Trainer recovery: bridge responding";
            }
            Toast.makeText(this, str2, 1).show();
            if (this.nsSpeed && this.nsSpeedTick == null) {
                NSR18Tick nSR18Tick = new NSR18Tick(this);
                this.nsSpeedTick = nSR18Tick;
                this.main.post(nSR18Tick);
            }
        }
    }

    public void nsRestartTrainer() {
        if (this.nsRecoveryUi || !nsGameVisible) {
            return;
        }
        this.nsRecoveryUi = true;
        nsRefreshBridgeLabel();
        if (!Bridge.nsRecover(new NSRecovery(this))) {
            nsRecoveryResult("err recovery unavailable");
            return;
        }
        Runnable runnable = this.nsSpeedTick;
        if (runnable != null) {
            this.main.removeCallbacks(runnable);
            this.nsSpeedTick = null;
        }
    }

    public void nsRunCustomCommand(String str) {
        if ("moneyback".equals(str)) {
            lambda$buildTabs$2(0);
        } else {
            send(str);
        }
    }

    public void nsSuperGod(boolean z) {
        nsSuperEnabled = z;
        send(z ? "invincible 2" : "invincible 3");
        lambda$buildTabs$2(this.currentPage);
    }

    public void nsToggleSpeed() {
        boolean z = !this.nsSpeed;
        this.nsSpeed = z;
        TextView textView = this.nsSpeedLabel;
        if (textView != null) {
            textView.setTextColor(z ? -16725248 : -1);
        }
        if (z) {
            if (this.nsSpeedTick == null) {
                NSR18Tick nSR18Tick = new NSR18Tick(this);
                this.nsSpeedTick = nSR18Tick;
                this.main.post(nSR18Tick);
                return;
            }
            return;
        }
        NSNativeSpeed.reset();
        nsHudHide();
        Runnable runnable = this.nsSpeedTick;
        if (runnable != null) {
            this.main.removeCallbacks(runnable);
            this.nsSpeedTick = null;
        }
    }

    public void nsVehicleGod(boolean z) {
        nsVehicleEnabled = z;
        send(z ? "invincible 4" : "invincible 5");
        lambda$buildTabs$2(this.currentPage);
    }

    public void nsWantedTick(Runnable runnable) {
        if (this.nsWantedPoll == runnable) {
            if (!this.nsWantedEnabled || !nsGameVisible || !this.attached) {
                nsWantedStop();
                return;
            }
            if (this.nsCameraRecoveryNeeded) {
                nsWantedHide();
            } else {
                if (SystemClock.elapsedRealtime() - this.nsWantedLast > 5000) {
                    nsWantedHide();
                }
                checkVisibilityAndStateAsync();
            }
            this.main.postDelayed(runnable, 1100L);
        }
    }

    public void nsWantedToggle() {
        boolean z = !this.nsWantedEnabled;
        this.nsWantedEnabled = z;
        nsHudPrefs().edit().putBoolean("ns_wanted_lighting", z).apply();
        if (z) {
            nsWantedStart();
        } else {
            nsWantedStop();
        }
        lambda$buildTabs$2(this.currentPage);
    }

    public static class CustomVehicle {
        public String model;
        public String title;

        public CustomVehicle(String str, String str2) {
            this.title = str;
            this.model = str2;
        }
    }

    private void loadCustomVehicles() {
        this.customVehicles.clear();
        String string = getSharedPreferences(PREF_NAME, 0).getString(KEY_CUSTOM_VEHICLES, null);
        if (string == null || string.trim().isEmpty()) {
            File file = new File(CUSTOM_VEH_FILE);
            if (file.exists()) {
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
                    try {
                        StringBuilder sb = new StringBuilder();
                        while (true) {
                            String readLine = bufferedReader.readLine();
                            if (readLine == null) {
                                break;
                            } else {
                                sb.append(readLine).append("\n");
                            }
                        }
                        string = sb.toString();
                        bufferedReader.close();
                    } finally {
                    }
                } catch (Throwable th) {
                }
            }
        }
        if (string != null && !string.trim().isEmpty()) {
            for (String str : string.split("\n")) {
                String trim = str.trim();
                if (!trim.isEmpty() && !trim.startsWith("#")) {
                    int indexOf = trim.indexOf(58);
                    if (indexOf < 0) {
                        indexOf = trim.indexOf(9);
                    }
                    if (indexOf > 0) {
                        String trim2 = trim.substring(0, indexOf).trim();
                        String trim3 = trim.substring(indexOf + 1).trim();
                        if (!trim3.isEmpty()) {
                            List<CustomVehicle> list = this.customVehicles;
                            if (trim2.isEmpty()) {
                                trim2 = trim3;
                            }
                            list.add(new CustomVehicle(trim2, trim3));
                        }
                    } else {
                        this.customVehicles.add(new CustomVehicle(trim, trim));
                    }
                }
            }
        }
        if (this.customVehicles.isEmpty()) {
            initDefaultCustomVehicles();
            saveCustomVehicles();
        }
    }

    private void saveCustomVehicles() {
        StringBuilder sb = new StringBuilder();
        for (CustomVehicle customVehicle : this.customVehicles) {
            sb.append(customVehicle.title).append(":").append(customVehicle.model).append("\n");
        }
        String sb2 = sb.toString();
        try {
            getSharedPreferences(PREF_NAME, 0).edit().putString(KEY_CUSTOM_VEHICLES, sb2).apply();
        } catch (Throwable th) {
        }
        try {
            File file = new File(CUSTOM_VEH_FILE);
            File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.exists()) {
                parentFile.mkdirs();
            }
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), StandardCharsets.UTF_8);
            try {
                outputStreamWriter.write("# List of your custom GTA V vehicles (Format: Name:model)\n");
                outputStreamWriter.write(sb2);
                outputStreamWriter.close();
                NSFileAccess.file(new File(CUSTOM_VEH_FILE));
            } finally {
            }
        } catch (Throwable th2) {
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        return 2;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        createNotification();
        WindowManager trainerWindowManager = GTAVNativeActivity.trainerWindowManager();
        if (trainerWindowManager == null) {
            stopSelf();
        } else {
            this.wm = trainerWindowManager;
            lambda$renderVehicleBody$22(null);
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        nsWantedStop();
        this.nsSpeed = false;
        nsHudHide();
        nsHideCameraHud();
        nsOverlayInstance = null;
        this.main.removeCallbacksAndMessages(null);
        disableInputFocus(this.root);
        if (this.attached && this.wm != null && this.root != null) {
            try {
                this.wm.removeView(this.root);
            } catch (RuntimeException e) {
            }
        }
        this.attached = false;
        this.open = false;
        super.onDestroy();
    }

    private void createNotification() {
        NotificationChannel notificationChannel = new NotificationChannel("bhai", "Trainer overlay", 1);
        NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.createNotificationChannel(notificationChannel);
        }
        startForeground(202, new Notification.Builder(this, "bhai").setContentTitle("Trainer overlay active").setContentText(L10n.tr("Tap the floating button in-game to open the menu", "Tap the floating button in-game to open the menu")).setSmallIcon(android.R.drawable.ic_menu_manage).setOngoing(true).build());
    }

    private void buildWindow() {
        int i = getResources().getDisplayMetrics().widthPixels;
        int dp = dp(20.0f);
        dp(80.0f);
        this.knobX = Math.max(dp, dp);
        this.knobY = dp(20.0f);
        this.lp = new WindowManager.LayoutParams(dp(50.0f), dp(50.0f), 1002, 824, -3);
        this.lp.gravity = 8388659;
        this.lp.x = this.knobX;
        this.lp.y = this.knobY;
        this.lp.setTitle("NSMenu");
        this.root = new FrameLayout(this);
        this.root.setClipChildren(false);
        this.knob = makeKnob();
        this.knob.setVisibility(8);
        this.root.addView(this.knob, new FrameLayout.LayoutParams(dp(50.0f), dp(50.0f)));
        LinearLayout linearLayout = new LinearLayout(this);
        this.panel = linearLayout;
        linearLayout.setVisibility(8);
        this.root.addView(this.panel, new FrameLayout.LayoutParams(-1, -1));
        installTouch();
        try {
            this.wm.addView(this.root, this.lp);
            this.attached = true;
            Log.i("NS_DEBUG", "wm.addView succeeded! attached=true");
        } catch (Throwable th) {
            this.attached = false;
            Log.e("NS_DEBUG", "wm.addView FAILED: " + th.getMessage(), th);
        }
        if (this.attached) {
            lambda$buildTabs$2(0);
        }
    }

    private TextView makeKnob() {
        TextView textView = new TextView(this);
        textView.setText("");
        textView.setTextColor(-285212673);
        textView.setTextSize(11.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        textView.setBackground(Glass.surface(this, 100.0f, -50373, 0.34f));
        try {
            BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), BitmapFactory.decodeStream(getAssets().open("ns_logo.png")));
            bitmapDrawable.setAlpha(150);
            textView.setBackground(bitmapDrawable);
        } catch (Exception unused) {
        }
        return textView;
    }

    private LinearLayout buildPanel() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(7.0f), dp(5.0f), dp(7.0f), dp(5.0f));
        Glass.surface(this, 12.0f, -13628661, 0.62f);
        NSRedStyle.panel(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        nsHeaderLogo(linearLayout2);
        TextView textView = new TextView(this);
        textView.setText(Html.fromHtml("NGASAL STUDIO TRAINER <small>V.2.5 L</small>"));
        textView.setTextColor(Glass.TEXT);
        textView.setTextSize(11.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        addStorySafeIndicator(linearLayout2);
        NSPanelTheme.attach(this, linearLayout2, linearLayout);
        TextView textView2 = new TextView(this);
        textView2.setText("  ✕  ");
        textView2.setTextColor(Glass.TEXT);
        textView2.setTextSize(16.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setPadding(dp(6.0f), dp(2.0f), dp(6.0f), dp(2.0f));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NSMenuService.this.lambda$buildPanel$0(view);
            }
        });
        linearLayout2.addView(textView2);
        linearLayout.addView(linearLayout2);
        LinearLayout buildTabs = buildTabs();
        this.status = new TextView(this);
        this.status.setTextColor(Glass.TEXT_2);
        this.status.setTextSize(5.0f);
        this.status.setText("engine: waiting…");
        this.page = new LinearLayout(this);
        this.page.setOrientation(1);
        this.pageScroll = new ScrollView(this);
        this.pageScroll.setVerticalScrollBarEnabled(false);
        this.pageScroll.addView(this.page, new LinearLayout.LayoutParams(-1, -2));
        ScrollView scrollView = this.pageScroll;
        ViewGroup.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.addView(buildTabs, new LinearLayout.LayoutParams(dp(60.0f), -1));
        linearLayout3.addView(scrollView, new LinearLayout.LayoutParams(0, -1, 1.0f));
        linearLayout.addView(linearLayout3, layoutParams);
        this.log = new TextView(this);
        this.log.setTextColor(Glass.TEXT_2);
        this.log.setTextSize(5.0f);
        this.log.setText("ready");
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setGravity(16);
        TextView textView3 = this.status;
        textView3.setSingleLine(true);
        linearLayout4.addView(textView3);
        TextView textView4 = this.log;
        textView4.setSingleLine(true);
        textView4.setEllipsize(TextUtils.TruncateAt.END);
        textView4.setGravity(21);
        linearLayout4.addView(textView4, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout4);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildPanel$0(View view) {
        toggle();
    }

    private void installTouch() {
        final int scaledTouchSlop = ViewConfiguration.get(this).getScaledTouchSlop();
        this.knob.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.NSMenuService.1
            private float downRawX;
            private float downRawY;
            private boolean moved;
            private int startLpX;
            private int startLpY;

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.downRawX = motionEvent.getRawX();
                        this.downRawY = motionEvent.getRawY();
                        this.startLpX = NSMenuService.this.lp.x;
                        this.startLpY = NSMenuService.this.lp.y;
                        this.moved = false;
                        return true;
                    case 1:
                        if (!this.moved) {
                            NSMenuService.this.toggle();
                        }
                        return true;
                    case 2:
                        float rawX = motionEvent.getRawX() - this.downRawX;
                        float rawY = motionEvent.getRawY() - this.downRawY;
                        if (!this.moved && (Math.abs(rawX) > scaledTouchSlop || Math.abs(rawY) > scaledTouchSlop)) {
                            this.moved = true;
                        }
                        if (this.moved) {
                            int i = NSMenuService.this.getResources().getDisplayMetrics().widthPixels;
                            int i2 = NSMenuService.this.getResources().getDisplayMetrics().heightPixels;
                            NSMenuService.this.knobX = Math.max(0, Math.min(this.startLpX + ((int) rawX), i - NSMenuService.this.dp(50.0f)));
                            NSMenuService.this.knobY = Math.max(0, Math.min(this.startLpY + ((int) rawY), i2 - NSMenuService.this.dp(50.0f)));
                            NSMenuService.this.lp.x = NSMenuService.this.knobX;
                            NSMenuService.this.lp.y = NSMenuService.this.knobY;
                            NSMenuService.this.sink();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });
    }

    private void enableInputFocus(final EditText editText) {
        if (this.lp == null || this.wm == null || this.root == null) {
            return;
        }
        this.lp.flags &= -9;
        sink();
        editText.post(new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$enableInputFocus$1(editText);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$enableInputFocus$1(EditText editText) {
        editText.requestFocus();
        InputMethodManager inputMethodManager = (InputMethodManager) getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(editText, 1);
        }
    }

    private void disableInputFocus(View view) {
        if (this.lp == null || this.wm == null || this.root == null) {
            return;
        }
        InputMethodManager inputMethodManager = (InputMethodManager) getSystemService("input_method");
        if (inputMethodManager != null && view != null) {
            inputMethodManager.hideSoftInputFromWindow(view.getWindowToken(), 0);
        }
        this.lp.flags |= 8;
        sink();
        if (view != null) {
            view.clearFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: setOverlayVisible, reason: merged with bridge method [inline-methods] */
    public void lambda$checkVisibilityAndStateAsync$56(boolean z) {
        if (this.root == null || this.lp == null || this.wm == null || !this.attached) {
            Log.w("NS_DEBUG", "setOverlayVisible early return: root=" + String.valueOf(this.root) + " attached=" + this.attached);
            return;
        }
        if (this.overlayVisible == z) {
            return;
        }
        this.overlayVisible = z;
        Log.i("NS_DEBUG", "setOverlayVisible -> " + z);
        if (z) {
            this.lp.flags &= -17;
            if (this.open) {
                this.knob.setVisibility(8);
                this.panel.setVisibility(0);
            } else {
                this.knob.setVisibility(0);
                this.panel.setVisibility(8);
            }
        } else {
            this.lp.flags |= 16;
            this.knob.setVisibility(8);
            this.panel.setVisibility(8);
            if (this.open) {
                closePanel();
            }
        }
        sink();
    }

    private void closePanel() {
        this.open = false;
        disableInputFocus(this.root);
        this.panel.setVisibility(8);
        if (this.overlayVisible) {
            this.knob.setVisibility(0);
        } else {
            this.knob.setVisibility(8);
        }
        this.lp.width = dp(50.0f);
        this.lp.height = dp(50.0f);
        this.lp.x = this.knobX;
        this.lp.y = this.knobY;
        sink();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sink() {
        if (!this.attached || this.lp == null || this.wm == null || this.root == null) {
            return;
        }
        try {
            this.wm.updateViewLayout(this.root, this.lp);
        } catch (RuntimeException e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$3() {
        send("heal");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$4() {
        send("armour");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$6() {
        this.invincible = false;
        send("invincible 0");
        lambda$buildTabs$2(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$7() {
        this.neverWanted = !this.neverWanted;
        send("neverwanted " + (this.neverWanted ? "1" : "0"));
        lambda$buildTabs$2(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$8() {
        send("wanted 0");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$9(int i) {
        if (i > 0 && this.neverWanted) {
            this.neverWanted = false;
        }
        send("wanted " + i);
        lambda$buildTabs$2(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$10() {
        send("giveweapons small");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$11() {
        send("giveweapons heavy");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$12() {
        send("giveweapons ammo");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pagePlayer$13() {
        send("giveweapons all");
    }

    private void pageVehicle() {
        nsInstallSpeed();
        nsInstallVehicleGod();
        nsVehicleDoors();
        this.page.addView(section(L10n.tr("SEARCH & SPAWN BY NAME", "SEARCH & SPAWN BY NAME")));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        final EditText editText = new EditText(this);
        editText.setHint(L10n.tr("model (t20, kuruma...)", "model (t20, kuruma...)"));
        editText.setHintTextColor(Glass.TEXT_3);
        editText.setTextColor(-1);
        editText.setTextSize(11.0f);
        editText.setSingleLine(true);
        editText.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(6.0f));
        editText.setImeOptions(2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1375731712);
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setStroke(dp(1.0f), 872415231);
        NSRedStyle.input(editText);
        if (this.vehSearchQuery != null && !this.vehSearchQuery.isEmpty()) {
            editText.setText(this.vehSearchQuery);
            editText.setSelection(this.vehSearchQuery.length());
        }
        editText.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda27
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean lambda$pageVehicle$14;
                lambda$pageVehicle$14 = NSMenuService.this.lambda$pageVehicle$14(editText, view, motionEvent);
                return lambda$pageVehicle$14;
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda28
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                boolean lambda$pageVehicle$15;
                lambda$pageVehicle$15 = NSMenuService.this.lambda$pageVehicle$15(editText, textView, i, keyEvent);
                return lambda$pageVehicle$15;
            }
        });
        linearLayout.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip = chip(L10n.tr("SPAWN", "SPAWN"), -50373, new Runnable(editText) { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda29
            public final /* synthetic */ EditText f$1;

            {
                this.f$1 = editText;
                new Handler(Looper.getMainLooper()).post(new AutoEnterInstall(editText));
            }

            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageVehicle$16(this.f$1);
            }
        });
        chip.setTextSize(10.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(4.0f);
        linearLayout.addView(chip, layoutParams);
        this.page.addView(linearLayout);
        editText.addTextChangedListener(new TextWatcher() { // from class: com.openiv.gtavloader.NSMenuService.2
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                NSMenuService.this.vehSearchQuery = editable.toString().trim().toLowerCase();
                NSMenuService.this.renderVehicleBody();
            }
        });
        this.vehContainer = new LinearLayout(this);
        this.vehContainer.setOrientation(1);
        this.page.addView(this.vehContainer);
        renderVehicleBody();
        this.page.addView(section(L10n.tr("CURRENT VEHICLE", "CURRENT VEHICLE")));
        this.page.addView(row(chip(L10n.tr("REPAIR", "REPAIR"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageVehicle$17();
            }
        }), chip(L10n.tr("FLIP", "UPRIGHT"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageVehicle$18();
            }
        })));
        this.page.addView(row(chip(L10n.tr("DELETE", "DELETE"), Glass.BAD, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageVehicle$19();
            }
        }), chip(L10n.tr("DESTROY", "DESTROY"), Glass.BAD, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageVehicle$20();
            }
        })));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$pageVehicle$14(EditText editText, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            enableInputFocus(editText);
            return false;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageVehicle$17() {
        send("vehfix");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageVehicle$18() {
        send("vehupright");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageVehicle$19() {
        send("vehdelete");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageVehicle$20() {
        send("vehkill");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private String getCategoryName(String str) {
        if (L10n.isSlavic()) {
            return str;
        }
        switch (str) {
            case "СУПЕР":
                break;
            case "СПОРТ":
                break;
            case "КЛАССИКА":
                break;
            case "МАСЛ":
                break;
            case "СЕДАНЫ":
                break;
            case "КУПЕ":
                break;
            case "ВНЕДОРОЖНИКИ":
                break;
            case "КОМПАКТЫ":
                break;
            case "МОТОЦИКЛЫ":
                break;
            case "ВЕРТОЛЕТЫ":
                break;
            case "САМОЛЕТЫ":
                break;
            case "ВОЕННЫЕ":
                break;
            case "СЛУЖЕБНЫЕ":
                break;
            case "ЛОДКИ":
                break;
            case "ГРУЗОВЫЕ":
                break;
            default:
                if (!str.equals("КРОССОВЕРЫ")) {
                    if (!str.equals("ВЕРТОЛЁТЫ")) {
                        if (str.equals("САМОЛЁТЫ")) {
                        }
                    }
                }
                break;
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderVehicleBody() {
        int i;
        if (this.vehContainer == null) {
            return;
        }
        this.vehContainer.removeAllViews();
        int i2 = 58;
        int i3 = 1;
        if (this.vehSearchQuery != null && !this.vehSearchQuery.isEmpty()) {
            this.vehContainer.addView(section(L10n.tr("FOUND IN DATABASE", "FOUND IN DATABASE")));
            int i4 = 0;
            LinearLayout linearLayout = null;
            for (final CustomVehicle customVehicle : this.customVehicles) {
                if (customVehicle.model.toLowerCase().contains(this.vehSearchQuery) || customVehicle.title.toLowerCase().contains(this.vehSearchQuery)) {
                    i4++;
                    TextView chip = chip("⭐ " + customVehicle.title, -50373, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda19
                        @Override // java.lang.Runnable
                        public final void run() {
                            NSMenuService.this.lambda$renderVehicleBody$21(customVehicle);
                        }
                    });
                    chip.setTextSize(10.0f);
                    if (linearLayout == null) {
                        linearLayout = row(new View[0]);
                        linearLayout.addView(chip, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    } else {
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams.leftMargin = dp(8.0f);
                        linearLayout.addView(chip, layoutParams);
                        this.vehContainer.addView(linearLayout);
                        linearLayout = null;
                    }
                }
            }
            String[][] strArr = VEH_CATEGORIES;
            int length = strArr.length;
            int i5 = 0;
            while (i5 < length) {
                String[] strArr2 = strArr[i5];
                int i6 = 1;
                while (true) {
                    if (i6 >= strArr2.length) {
                        i = 40;
                        break;
                    }
                    String str = strArr2[i6];
                    int indexOf = str.indexOf(i2);
                    String substring = str.substring(0, indexOf);
                    String substring2 = str.substring(indexOf + i3);
                    if (substring2.contains(this.vehSearchQuery) || substring.toLowerCase().contains(this.vehSearchQuery)) {
                        i4++;
                        TextView chip2 = chip(substring, -1, new NSMenuService$$ExternalSyntheticLambda20(this, substring2));
                        chip2.setTextSize(10.0f);
                        if (linearLayout == null) {
                            LinearLayout row = row(new View[0]);
                            row.addView(chip2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                            linearLayout = row;
                        } else {
                            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                            layoutParams2.leftMargin = dp(8.0f);
                            linearLayout.addView(chip2, layoutParams2);
                            this.vehContainer.addView(linearLayout);
                            linearLayout = null;
                        }
                    }
                    i = 40;
                    if (i4 >= 40) {
                        break;
                    }
                    i6++;
                    i2 = 58;
                    i3 = 1;
                }
                if (i4 >= i) {
                    break;
                }
                i5++;
                i2 = 58;
                i3 = 1;
            }
            if (linearLayout != null) {
                this.vehContainer.addView(linearLayout);
            }
            if (i4 == 0) {
                TextView textView = new TextView(this);
                textView.setText(L10n.tr("Tap [SPAWN] to call the model directly: ", "Tap [SPAWN] to spawn model directly: ") + this.vehSearchQuery);
                textView.setTextColor(Glass.TEXT_2);
                textView.setTextSize(10.0f);
                textView.setPadding(0, dp(4.0f), 0, dp(4.0f));
                this.vehContainer.addView(textView);
                return;
            }
            return;
        }
        if (this.currentVehCategory == -2) {
            renderCustomVehiclesPage();
            return;
        }
        if (this.currentVehCategory < 0 || this.currentVehCategory >= VEH_CATEGORIES.length) {
            this.vehContainer.addView(section(L10n.tr("⭐ MY VEHICLES (ADD-ON)", "⭐ MY ADD-ON CARS")));
            TextView chip3 = chip(L10n.tr("➕ MANAGE VEHICLE LIST (" + this.customVehicles.size() + ")", "➕ MANAGE CAR LIST (" + this.customVehicles.size() + ")"), -50373, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    NSMenuService.this.lambda$renderVehicleBody$25();
                }
            });
            chip3.setTextSize(10.0f);
            this.vehContainer.addView(chip3);
            if (!this.customVehicles.isEmpty()) {
                LinearLayout linearLayout2 = null;
                for (final CustomVehicle customVehicle2 : this.customVehicles) {
                    TextView chip4 = chip("🚗 " + customVehicle2.title, -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda24
                        @Override // java.lang.Runnable
                        public final void run() {
                            NSMenuService.this.lambda$renderVehicleBody$26(customVehicle2);
                        }
                    });
                    chip4.setTextSize(10.0f);
                    if (linearLayout2 == null) {
                        linearLayout2 = row(new View[0]);
                        linearLayout2.addView(chip4, new LinearLayout.LayoutParams(0, -2, 1.0f));
                    } else {
                        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams3.leftMargin = dp(8.0f);
                        linearLayout2.addView(chip4, layoutParams3);
                        this.vehContainer.addView(linearLayout2);
                        linearLayout2 = null;
                    }
                }
                if (linearLayout2 != null) {
                    this.vehContainer.addView(linearLayout2);
                }
            }
            this.vehContainer.addView(section(L10n.tr("VEHICLE CATEGORIES", "VEHICLE CATEGORIES")));
            LinearLayout linearLayout3 = null;
            for (final int i7 = 0; i7 < VEH_CATEGORIES.length; i7++) {
                TextView chip5 = chip(getCategoryName(VEH_CATEGORIES[i7][0]) + " (" + (VEH_CATEGORIES[i7].length - 1) + ")", -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda25
                    @Override // java.lang.Runnable
                    public final void run() {
                        NSMenuService.this.lambda$renderVehicleBody$27(i7);
                    }
                });
                chip5.setTextSize(10.0f);
                if (linearLayout3 == null) {
                    linearLayout3 = row(new View[0]);
                    linearLayout3.addView(chip5, new LinearLayout.LayoutParams(0, -2, 1.0f));
                } else {
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams4.leftMargin = dp(8.0f);
                    linearLayout3.addView(chip5, layoutParams4);
                    this.vehContainer.addView(linearLayout3);
                    linearLayout3 = null;
                }
            }
            if (linearLayout3 != null) {
                this.vehContainer.addView(linearLayout3);
                return;
            }
            return;
        }
        this.vehContainer.addView(section(getCategoryName(VEH_CATEGORIES[this.currentVehCategory][0])));
        TextView chip6 = chip(L10n.tr("← ALL CATEGORIES", "← ALL CATEGORIES"), -50373, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$renderVehicleBody$23();
            }
        });
        chip6.setTextSize(10.0f);
        this.vehContainer.addView(chip6);
        String[] strArr3 = VEH_CATEGORIES[this.currentVehCategory];
        LinearLayout linearLayout4 = null;
        for (int i8 = 1; i8 < strArr3.length; i8++) {
            String str2 = strArr3[i8];
            int indexOf2 = str2.indexOf(58);
            String substring3 = str2.substring(0, indexOf2);
            final String substring4 = str2.substring(indexOf2 + 1);
            TextView chip7 = chip(substring3, -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda22
                @Override // java.lang.Runnable
                public final void run() {
                    NSMenuService.this.lambda$renderVehicleBody$24(substring4);
                }
            });
            chip7.setTextSize(10.0f);
            if (linearLayout4 == null) {
                linearLayout4 = row(new View[0]);
                linearLayout4.addView(chip7, new LinearLayout.LayoutParams(0, -2, 1.0f));
            } else {
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                layoutParams5.leftMargin = dp(8.0f);
                linearLayout4.addView(chip7, layoutParams5);
                this.vehContainer.addView(linearLayout4);
                linearLayout4 = null;
            }
        }
        if (linearLayout4 != null) {
            this.vehContainer.addView(linearLayout4);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderVehicleBody$23() {
        this.currentVehCategory = -1;
        renderVehicleBody();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderVehicleBody$24(String str) {
        send("veh " + str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderVehicleBody$25() {
        this.currentVehCategory = -2;
        renderVehicleBody();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderVehicleBody$27(int i) {
        this.currentVehCategory = i;
        renderVehicleBody();
    }

    private void renderCustomVehiclesPage() {
        this.vehContainer.removeAllViews();
        TextView chip = chip(L10n.tr("← ALL CATEGORIES", "← ALL CATEGORIES"), -50373, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$renderCustomVehiclesPage$28();
            }
        });
        chip.setTextSize(10.0f);
        this.vehContainer.addView(chip);
        this.vehContainer.addView(section(L10n.tr("ADD YOUR VEHICLE TO THE LIST", "ADD CUSTOM CAR TO LIST")));
        final EditText editText = new EditText(this);
        editText.setHint(L10n.tr("Name (e.g. Lada Vesta)", "Title (e.g. Lada Vesta)"));
        editText.setHintTextColor(Glass.TEXT_3);
        editText.setTextColor(-1);
        editText.setTextSize(11.0f);
        editText.setSingleLine(true);
        editText.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(1375731712);
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setStroke(dp(1.0f), 872415231);
        NSRedStyle.input(editText);
        editText.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda41
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean lambda$renderCustomVehiclesPage$29;
                lambda$renderCustomVehiclesPage$29 = NSMenuService.this.lambda$renderCustomVehiclesPage$29(editText, view, motionEvent);
                return lambda$renderCustomVehiclesPage$29;
            }
        });
        this.vehContainer.addView(editText);
        this.vehContainer.addView(new View(this), new LinearLayout.LayoutParams(-1, dp(4.0f)));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        final EditText editText2 = new EditText(this);
        editText2.setHint(L10n.tr("Model code (e.g. vesta)", "Model code (e.g. vesta)"));
        editText2.setHintTextColor(Glass.TEXT_3);
        editText2.setTextColor(-1);
        editText2.setTextSize(11.0f);
        editText2.setSingleLine(true);
        editText2.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(6.0f));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(1375731712);
        gradientDrawable2.setCornerRadius(dp(6.0f));
        gradientDrawable2.setStroke(dp(1.0f), 872415231);
        NSRedStyle.input(editText2);
        editText2.setOnTouchListener(new View.OnTouchListener() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda42
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean lambda$renderCustomVehiclesPage$30;
                lambda$renderCustomVehiclesPage$30 = NSMenuService.this.lambda$renderCustomVehiclesPage$30(editText2, view, motionEvent);
                return lambda$renderCustomVehiclesPage$30;
            }
        });
        linearLayout.addView(editText2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView chip2 = chip(L10n.tr("➕ ADD", "➕ ADD"), -50373, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$renderCustomVehiclesPage$31(editText, editText2);
            }
        });
        chip2.setTextSize(10.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(4.0f);
        linearLayout.addView(chip2, layoutParams);
        this.vehContainer.addView(linearLayout);
        this.vehContainer.addView(section(L10n.tr("SAVED VEHICLES (" + this.customVehicles.size() + ")", "SAVED CARS (" + this.customVehicles.size() + ")")));
        if (this.customVehicles.isEmpty()) {
            TextView textView = new TextView(this);
            textView.setText(L10n.tr("List is empty. Enter a model above and tap [ADD].", "List is empty. Enter model above and tap [ADD]."));
            textView.setTextColor(Glass.TEXT_2);
            textView.setTextSize(10.0f);
            textView.setPadding(0, dp(6.0f), 0, dp(6.0f));
            this.vehContainer.addView(textView);
        } else {
            for (final int i = 0; i < this.customVehicles.size(); i++) {
                final CustomVehicle customVehicle = this.customVehicles.get(i);
                LinearLayout linearLayout2 = new LinearLayout(this);
                linearLayout2.setOrientation(0);
                linearLayout2.setGravity(16);
                linearLayout2.setPadding(0, dp(2.0f), 0, dp(2.0f));
                TextView chip3 = chip("🚗 " + customVehicle.title + " (" + customVehicle.model + ")", -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda44
                    @Override // java.lang.Runnable
                    public final void run() {
                        NSMenuService.this.lambda$renderCustomVehiclesPage$32(customVehicle);
                    }
                });
                chip3.setTextSize(10.0f);
                chip3.setGravity(19);
                chip3.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(6.0f));
                linearLayout2.addView(chip3, new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView chip4 = chip("✕", Glass.BAD, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda45
                    @Override // java.lang.Runnable
                    public final void run() {
                        NSMenuService.this.lambda$renderCustomVehiclesPage$33(i);
                    }
                });
                chip4.setTextSize(11.0f);
                chip4.setPadding(dp(10.0f), dp(6.0f), dp(10.0f), dp(6.0f));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams2.leftMargin = dp(4.0f);
                linearLayout2.addView(chip4, layoutParams2);
                this.vehContainer.addView(linearLayout2);
            }
        }
        this.vehContainer.addView(section(L10n.tr("RESET", "RESET")));
        TextView chip5 = chip(L10n.tr("🔄 RESTORE DEFAULT ADD-ONS", "🔄 RESTORE DEFAULT ADD-ON CARS"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda46
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$renderCustomVehiclesPage$34();
            }
        });
        chip5.setTextSize(10.0f);
        this.vehContainer.addView(chip5);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderCustomVehiclesPage$28() {
        disableInputFocus(this.root);
        this.currentVehCategory = -1;
        renderVehicleBody();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$renderCustomVehiclesPage$29(EditText editText, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            enableInputFocus(editText);
            return false;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$renderCustomVehiclesPage$30(EditText editText, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 1) {
            enableInputFocus(editText);
            return false;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderCustomVehiclesPage$31(EditText editText, EditText editText2) {
        String trim = editText.getText().toString().trim();
        String lowerCase = editText2.getText().toString().trim().toLowerCase();
        if (lowerCase.isEmpty()) {
            return;
        }
        if (trim.isEmpty()) {
            trim = lowerCase;
        }
        disableInputFocus(editText);
        disableInputFocus(editText2);
        this.customVehicles.add(0, new CustomVehicle(trim, lowerCase));
        saveCustomVehicles();
        renderVehicleBody();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderCustomVehiclesPage$33(int i) {
        this.customVehicles.remove(i);
        saveCustomVehicles();
        renderVehicleBody();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$renderCustomVehiclesPage$34() {
        initDefaultCustomVehicles();
        saveCustomVehicles();
        renderVehicleBody();
    }

    private void pageWorld() {
        this.page.addView(section(L10n.tr("WEATHER", "WEATHER")));
        this.page.addView(row(chip(L10n.tr("CLEAR", "CLEAR"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$35();
            }
        }), chip(L10n.tr("CLOUDY", "CLOUDS"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda60
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$36();
            }
        })));
        this.page.addView(row(chip(L10n.tr("RAIN", "RAIN"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda61
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$37();
            }
        }), chip(L10n.tr("FOG", "FOGGY"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$38();
            }
        })));
        this.page.addView(row(chip(L10n.tr("THUNDERSTORM", "THUNDERSTORM"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda67
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$thunder();
            }
        }), chip(L10n.tr("SNOW", "SNOW"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$snow();
            }
        })));
        this.page.addView(row(chip(L10n.tr("LIGHT SNOW", "LIGHT SNOW"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda69
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$snowlight();
            }
        }), chip(L10n.tr("BLIZZARD", "BLIZZARD"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda74
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wblizzard();
            }
        })));
        this.page.addView(row(chip(L10n.tr("SUNNY", "SUNNY"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda70
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wsunny();
            }
        }), chip(L10n.tr("OVERCAST", "OVERCAST"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda71
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wovercast();
            }
        })));
        this.page.addView(row(chip(L10n.tr("CLEARING", "CLEARING"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda72
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wclearing();
            }
        }), chip(L10n.tr("SMOG", "SMOG"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda73
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wsmog();
            }
        })));
        this.page.addView(row(chip(L10n.tr("NEUTRAL", "NEUTRAL"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$wneutral();
            }
        }), chip(L10n.tr("HALLOWEEN", "HALLOWEEN"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda76
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$whalloween();
            }
        })));
        this.page.addView(section(L10n.tr("TIME", "TIME")));
        LinearLayout linearLayout = this.page;
        linearLayout.addView(row(chip(L10n.tr("MORNING", "MORNING"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda63
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$39();
            }
        }), chip(L10n.tr("DAY", "NOON"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda64
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$40();
            }
        }), chip(L10n.tr("NIGHT", "NIGHT"), -1, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda65
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$41();
            }
        })));
        linearLayout.addView(row(chip("SUNRISE", -1, new TimePreset(this, "time 6")), chip("SUNSET", -1, new TimePreset(this, "time 18"))));
        this.page.addView(section(L10n.tr("EXPLODE", "DETONATE")));
        this.page.addView(row(chip(L10n.tr("CLEAR VEHICLES", "CLEAR CARS"), Glass.BAD, new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda66
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$pageWorld$42();
            }
        })));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$35() {
        send("weather clear");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$36() {
        send("weather clouds");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$37() {
        send("weather rain");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$38() {
        send("weather foggy");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$39() {
        send("time 8");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$40() {
        send("time 13");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$41() {
        send("time 23");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageWorld$42() {
        send("boom");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$51() {
        send("tpwaypoint");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$52() {
        send("ground");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$53() {
        send("savepos");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$pageTeleport$54() {
        send("loadpos");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(f * getResources().getDisplayMetrics().density);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tick() {
        checkVisibilityAndStateAsync();
        this.main.postDelayed(new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda39
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.tick();
            }
        }, !this.open ? 5000L : !this.mEngineOk ? 1000L : 2000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$57() {
        this.mEngineOk = false;
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$59(final String str) {
        this.main.post(new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$checkVisibilityAndStateAsync$58(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$58(String str) {
        int indexOf;
        nsWantedReply(str);
        boolean z = str != null && str.startsWith("ok");
        this.mEngineOk = z;
        if (z && (indexOf = str.indexOf("id=")) >= 0) {
            int indexOf2 = str.indexOf(32, indexOf);
            try {
                this.mLastPlayerId = Integer.parseInt((indexOf2 > indexOf ? str.substring(indexOf + 3, indexOf2) : str.substring(indexOf + 3)).trim());
            } catch (Throwable th) {
            }
        }
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$61(final String str) {
        this.main.post(new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$checkVisibilityAndStateAsync$60(str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkVisibilityAndStateAsync$60(String str) {
        int indexOf;
        nsWantedReply(str);
        boolean z = str != null && str.startsWith("ok");
        this.mEngineOk = z;
        lambda$checkVisibilityAndStateAsync$56(z);
        if (z && (indexOf = str.indexOf("id=")) >= 0) {
            int indexOf2 = str.indexOf(32, indexOf);
            try {
                this.mLastPlayerId = Integer.parseInt((indexOf2 > indexOf ? str.substring(indexOf + 3, indexOf2) : str.substring(indexOf + 3)).trim());
            } catch (Throwable th) {
            }
        }
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void send(final String str) {
        if (!this.nsRecoveryUi && nsCamAllow(str)) {
            if ("fcmt".equals(str) || "fcm0".equals(str)) {
                this.nsCameraRecoveryNeeded = true;
            }
            this.log.setText("→ " + str);
            if (!this.mEngineOk) {
                ShellExecutor.ensureAgentAttached(this);
            }
            Bridge.send(str, new Bridge.Callback() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda15
                @Override // com.openiv.gtavloader.Bridge.Callback
                public final void onResult(String str2) {
                    NSMenuService.this.lambda$send$64(str, str2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$send$64(final String str, final String str2) {
        this.main.post(new Runnable() { // from class: com.openiv.gtavloader.NSMenuService$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                NSMenuService.this.lambda$send$63(str2, str);
            }
        });
    }

    private void refresh() {
        String str;
        String str2;
        String str3;
        if (this.open) {
            if (this.status != null) {
                if (this.mEngineOk) {
                    str = "engine: ok";
                    str2 = "engine: ok";
                } else {
                    str = "engine: waiting…";
                    str2 = "engine: waiting…";
                }
                String tr = L10n.tr(str, str2);
                if (this.mLastPlayerId >= 0) {
                    str3 = L10n.tr("  player: ", "  player: ") + this.mLastPlayerId;
                } else {
                    str3 = "";
                }
                this.status.setText(tr + str3);
            }
            nsRefreshBridgeLabel();
        }
    }
}
