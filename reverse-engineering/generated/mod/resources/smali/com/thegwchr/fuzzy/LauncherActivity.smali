.class public final Lcom/thegwchr/fuzzy/LauncherActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field private static final CACHE_DIRS:[Ljava/lang/String;

.field private static final CUSTOM_GFX:[Ljava/lang/String;

.field static final EXTRA_CRASHED:Ljava/lang/String; = "crashed"

.field static final EXTRA_FROM_GAME:Ljava/lang/String; = "fromGame"

.field private static final GREEN:I = -0xc13092

.field private static final ONLINE_DEBUG_ARGS:Ljava/lang/String; = "-netMpSkipCloudFileRequirements -netGameTransactionsNoToken -netshoptransactionnull -nocatalog -networkAssetIgnoreAll -netSessionIgnoreAssets -netSessionIgnoreDataHash"

.field private static final ORANGE:I = -0xd29147

.field private static final ORANGE_DARK:I = -0xd29147

.field private static final PANEL:I = -0x60000000

.field private static final PANEL_SOLID:I = -0x38000000

.field private static final PC_DISTANCE_GFX:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "launcher"

.field private static final REQUEST_DRIVER:I = 0x6472

.field private static final TEXT_DIM:I = -0x474748


# instance fields
.field private accountAvatar:Landroid/widget/TextView;

.field private accountDetail:Landroid/widget/TextView;

.field private accountName:Landroid/widget/TextView;

.field private achievementCount:I

.field private addFriendField:Landroid/widget/EditText;

.field private approvalNoticeShown:Z

.field private avatarView:Landroid/widget/TextView;

.field private backgroundIndex:I

.field private backgrounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private benchmarkRequest:Ljava/io/File;

.field private benchmarks:Ljava/io/File;

.field bottomLine:Landroid/widget/TextView;

.field private commandLineFile:Ljava/io/File;

.field private compact:Z

.field private coverView:Landroid/widget/ImageView;

.field private crashChecking:Z

.field private crashWaitUntil:J

.field private detailView:Landroid/widget/TextView;

.field private driverImportRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field private driverRemoveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

.field private emailField:Landroid/widget/EditText;

.field private friendsButton:Landroid/widget/Button;

.field private friendsDetail:Ljava/lang/String;

.field private friendsList:Landroid/widget/LinearLayout;

.field private friendsOpen:Z

.field private friendsPanel:Landroid/view/View;

.field private final friendsTick:Ljava/lang/Runnable;

.field private friendsTitle:Landroid/widget/TextView;

.field private gameDir:Ljava/io/File;

.field private gwsc:Lcom/thegwchr/fuzzy/GwscClient;

.field private gwscState:I

.field private final handler:Landroid/os/Handler;

.field private heroBody:Landroid/widget/TextView;

.field private heroHeading:Landroid/widget/TextView;

.field private landingCard:Landroid/view/View;

.field private final landingChrome:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private landingPage:Landroid/view/ViewGroup;

.field private landingRoot:Landroid/view/View;

.field private launchTicketPending:Z

.field private launching:Z

.field private layers:[Landroid/widget/ImageView;

.field private final nextBackground:Ljava/lang/Runnable;

.field private nicknameView:Landroid/widget/TextView;

.field private nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

.field private nsManagerBack:Landroid/view/View;

.field private nsSandbox:Z

.field private nsSandboxBackgrounds:Ljava/util/List;

.field private nsSandboxCover:Landroid/graphics/Bitmap;

.field private nsSandboxSelected:Z

.field private nsSandboxTab:Landroid/widget/TextView;

.field private online:Z

.field private final onlineBackgrounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private onlineCover:Landroid/graphics/Bitmap;

.field private onlinePanel:Landroid/view/View;

.field private onlinePlayButton:Landroid/widget/Button;

.field private onlineStatus:Landroid/widget/TextView;

.field private onlineTab:Landroid/widget/TextView;

.field private passwordField:Landroid/widget/EditText;

.field private playAnywayHint:Landroid/widget/TextView;

.field private playButton:Landroid/widget/Button;

.field private prefs:Landroid/content/SharedPreferences;

.field private final settingKeys:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final settingRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ">;"
        }
    .end annotation
.end field

.field private settingsPanel:Landroid/view/View;

.field private settingsTab:Landroid/widget/TextView;

.field private signInButton:Landroid/widget/Button;

.field private signInHeading:Landroid/widget/TextView;

.field private signedInPanel:Landroid/view/View;

.field private signedOutPanel:Landroid/view/View;

.field private socialHint:Landroid/widget/TextView;

.field private status:Landroid/widget/TextView;

.field private final storyBackgrounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private storyCover:Landroid/graphics/Bitmap;

.field private storyPanel:Landroid/view/View;

.field private storyTab:Landroid/widget/TextView;

.field private title:Landroid/widget/TextView;

.field private userDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const-string v0, "shader-cache"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/LauncherActivity;->CACHE_DIRS:[Ljava/lang/String;

    const-string v14, "fog"

    const-string v15, "aniso"

    const-string v1, "shadows"

    const-string v2, "softShadows"

    const-string v3, "hiresShadows"

    const-string v4, "longShadows"

    const-string v5, "shadowDistance"

    const-string v6, "reflections"

    const-string v7, "ssao"

    const-string v8, "fxaa"

    const-string v9, "grass"

    const-string v10, "particles"

    const-string v11, "water"

    const-string v12, "postfx"

    const-string v13, "motionBlur"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/LauncherActivity;->CUSTOM_GFX:[Ljava/lang/String;

    const-string v0, "popDensity"

    const-string v1, "popVariety"

    const-string v2, "extendedDistance"

    const-string v3, "distanceScaling"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/LauncherActivity;->PC_DISTANCE_GFX:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineBackgrounds:Ljava/util/List;

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwscState:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingKeys:Ljava/util/Map;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$61;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$61;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nextBackground:Ljava/lang/Runnable;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$81;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$81;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsTick:Ljava/lang/Runnable;

    const-string v1, ""

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsDetail:Ljava/lang/String;

    iput v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementCount:I

    return-void
.end method

.method static synthetic access$000(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->showFinishedBenchmark()V

    return-void
.end method

.method static synthetic access$100(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->checkCrash()V

    return-void
.end method

.method static synthetic access$1000(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->social()V

    return-void
.end method

.method static synthetic access$1100(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->playAnyway()V

    return-void
.end method

.method static synthetic access$1200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDialog()V

    return-void
.end method

.method static synthetic access$1400(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signInPage()V

    return-void
.end method

.method static synthetic access$1500(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintLanding()V

    return-void
.end method

.method static synthetic access$1600(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->locationChanged()V

    return-void
.end method

.method static synthetic access$1700(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->hasAllFilesAccess()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->requestAllFilesAccess()V

    return-void
.end method

.method static synthetic access$1900(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chooseStorageVolume()V

    return-void
.end method

.method static synthetic access$2000(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->browseGameLocation(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$202(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashChecking:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->gameLocationProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2302(Lcom/thegwchr/fuzzy/LauncherActivity;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwscState:I

    return p1
.end method

.method static synthetic access$2400(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshOnline()V

    return-void
.end method

.method static synthetic access$2500(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineAvailable()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2600(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->createAccountDialog()V

    return-void
.end method

.method static synthetic access$2700(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signIn()V

    return-void
.end method

.method static synthetic access$2800(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->editCommandLine()V

    return-void
.end method

.method static synthetic access$2900(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->confirmClearCache()V

    return-void
.end method

.method static synthetic access$300(Lcom/thegwchr/fuzzy/LauncherActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashWaitUntil:J

    return-wide v0
.end method

.method static synthetic access$3000(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverDialog()V

    return-void
.end method

.method static synthetic access$302(Lcom/thegwchr/fuzzy/LauncherActivity;J)J
    .locals 0

    iput-wide p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashWaitUntil:J

    return-wide p1
.end method

.method static synthetic access$3100(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->confirmBenchmark()V

    return-void
.end method

.method static synthetic access$3200(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/BenchmarkResults;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->showBenchmarkResults(Lcom/thegwchr/fuzzy/BenchmarkResults;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshState()V

    return-void
.end method

.method static synthetic access$3400(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->hideSystemBars()V

    return-void
.end method

.method static synthetic access$3500(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingDescription(Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chooseGameLocation()V

    return-void
.end method

.method static synthetic access$3700(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->pickDriver()V

    return-void
.end method

.method static synthetic access$3800(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->removeDriverDialog()V

    return-void
.end method

.method static synthetic access$3900(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$400(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/CrashReport$Found;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->showCrash(Lcom/thegwchr/fuzzy/CrashReport$Found;)V

    return-void
.end method

.method static synthetic access$4000(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->pcDistance(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4100(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startStory()V

    return-void
.end method

.method static synthetic access$4200(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startOnline()V

    return-void
.end method

.method static synthetic access$4300(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    return p0
.end method

.method static synthetic access$4400(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->setFriendsOpen(Z)V

    return-void
.end method

.method static synthetic access$4500(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signOut()V

    return-void
.end method

.method static synthetic access$4600(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->addFriend()V

    return-void
.end method

.method static synthetic access$4700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4800(Lcom/thegwchr/fuzzy/LauncherActivity;)I
    .locals 0

    iget p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgroundIndex:I

    return p0
.end method

.method static synthetic access$4802(Lcom/thegwchr/fuzzy/LauncherActivity;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgroundIndex:I

    return p1
.end method

.method static synthetic access$4900(Lcom/thegwchr/fuzzy/LauncherActivity;)[Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->layers:[Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$5000(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->drift(Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$5100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->sessionEnded(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5200(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->approvalNoticeShown:Z

    return p0
.end method

.method static synthetic access$5202(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->approvalNoticeShown:Z

    return p1
.end method

.method static synthetic access$5300(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->approvalNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->saveSession(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->showAccountState()V

    return-void
.end method

.method static synthetic access$5600(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$5700(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5800(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5900(Lcom/thegwchr/fuzzy/LauncherActivity;)Lcom/thegwchr/fuzzy/GwscClient;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    return-object p0
.end method

.method static synthetic access$600(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    return p0
.end method

.method static synthetic access$6000(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chosenServer()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6100(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInHeading:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$6200(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$6300(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$6400(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->applyServer()V

    return-void
.end method

.method static synthetic access$6500(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementsPage()V

    return-void
.end method

.method static synthetic access$6600(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nicknameDialog()V

    return-void
.end method

.method static synthetic access$6700(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordDialog()V

    return-void
.end method

.method static synthetic access$6800(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->confirmSignOutEverywhere()V

    return-void
.end method

.method static synthetic access$6900(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriends()V

    return-void
.end method

.method static synthetic access$700(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectTab(Z)V

    return-void
.end method

.method static synthetic access$7000(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriendCount()V

    return-void
.end method

.method static synthetic access$7100(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->showFriendCount(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$7200(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsTick:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$7302(Lcom/thegwchr/fuzzy/LauncherActivity;I)I
    .locals 0

    iput p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementCount:I

    return p1
.end method

.method static synthetic access$7400(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAccountDetail()V

    return-void
.end method

.method static synthetic access$7500(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsList:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$7600(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7700(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$7800(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7900(Lcom/thegwchr/fuzzy/LauncherActivity;Lorg/json/JSONObject;I)Landroid/view/View;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->friendRow(Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->select()V

    return-void
.end method

.method static synthetic access$8000(Lcom/thegwchr/fuzzy/LauncherActivity;F)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$8100(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->friendAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8200(Lcom/thegwchr/fuzzy/LauncherActivity;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->friendAchievements(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$8300(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->addFriendField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$8400(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$8502(Lcom/thegwchr/fuzzy/LauncherActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launchTicketPending:Z

    return p1
.end method

.method static synthetic access$8600(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->storyOffline(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8700(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverSelfSigned()Z

    move-result p0

    return p0
.end method

.method static synthetic access$8800(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineWorkarounds()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$8900(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectSettings()V

    return-void
.end method

.method static synthetic access$9000(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(Z)V

    return-void
.end method

.method static synthetic access$9100(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->commandLineFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$9200(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->writeFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$9300()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherActivity;->CACHE_DIRS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$9400(Lcom/thegwchr/fuzzy/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$9500(Ljava/io/File;)Z
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->deleteTree(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private accountDialog()V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->ACHIEVEMENTS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$71;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$71;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CHANGE_NICKNAME:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$72;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$72;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CHANGE_PASSWORD:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$73;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$73;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/GwscClient;->webUrl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chosenServer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->OPEN_WEBSITE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$74;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$74;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SERVER_SETTINGS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$75;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$75;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SIGN_OUT_EVERYWHERE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$76;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$76;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ACCOUNT:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "nickname"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$77;

    invoke-direct {v3, p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$77;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {v2, v0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private achievementsPage()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "rockstarId"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$84;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$84;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-static {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/Achievements;->sync(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;JLcom/thegwchr/fuzzy/Achievements$Synced;)V

    return-void
.end method

.method private addFriend()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->addFriendField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "nickname"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$94;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$94;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    const-string p0, "POST"

    const-string v0, "/friends"

    invoke-virtual {v2, p0, v0, v1, v3}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    :goto_0
    return-void
.end method

.method private applyServer()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverSelfSigned()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/thegwchr/fuzzy/GwscClient;->configure(Ljava/lang/String;Z)V

    return-void
.end method

.method private approvalNotice(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->APPROVAL_PENDING:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string v1, "boosty.to/holoiso"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->VIEW_BOOSTY:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$66;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$66;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, p1, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    :cond_0
    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private browseGameLocation(Ljava/io/File;)V
    .locals 9

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    array-length v4, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_3

    aget-object v7, v1, v6

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->canRead()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$19;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$19;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-static {v3, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v3, v1, [Ljava/lang/String;

    :goto_1
    if-ge v5, v1, :cond_5

    if-ge v5, v2, :cond_4

    const-string v4, ".."

    goto :goto_2

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    aput-object v4, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SPECIFY_DATA:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$21;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$21;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {v1, v3, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SELECT_THIS_FOLDER:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$20;

    invoke-direct {v2, p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity$20;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_6
    :goto_3
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->STORAGE_UNAVAILABLE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :catch_0
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DATA_UNAVAILABLE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method private buildAccountChip()Landroid/view/View;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800005

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-static {p0, v3, v4, v5, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountName:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v2, 0x41300000    # 11.0f

    const v4, -0x474748

    invoke-static {p0, v3, v2, v4, v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountName:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/16 v1, 0x1e

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeAvatar(I)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$14;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$14;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private buildCustomGraphics()Landroid/widget/LinearLayout;
    .locals 28

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->LOW_UPPER:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->NORMAL_UPPER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->HIGH_UPPER:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->ULTRA_UPPER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->ON_UPPER:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->OFF_UPPER:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v13, "1.25"

    const-string v14, "1.5"

    const-string v9, "0.5"

    const-string v10, ""

    const-string v11, "0.8"

    const-string v12, "1.0"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->LOD_DISTANCE:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v13, "\u00d71.25"

    const-string v14, "\u00d71.5"

    const-string v9, "\u00d70.5"

    const-string v10, "\u00d70.65"

    const-string v11, "\u00d70.8"

    const-string v12, "\u00d71.0"

    filled-new-array/range {v9 .. v14}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "gfx_lod"

    invoke-direct {v0, v5, v9, v4, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "0%"

    const-string v10, "25%"

    const-string v11, "50%"

    const-string v12, "75%"

    const-string v13, "100%"

    filled-new-array {v2, v10, v11, v12, v13}, [Ljava/lang/String;

    move-result-object v2

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->EXTENDED_DISTANCE:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v14, ""

    const-string v15, "0.25"

    move-object/from16 v16, v10

    const-string v10, "0.5"

    move-object/from16 v17, v11

    const-string v11, "0.75"

    move-object/from16 v18, v13

    const-string v13, "1"

    move-object/from16 v19, v7

    filled-new-array {v14, v15, v10, v11, v13}, [Ljava/lang/String;

    move-result-object v7

    move-object/from16 v20, v8

    const-string v8, "gfx_extendedDistance"

    invoke-direct {v0, v12, v8, v7, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->DISTANCE_SCALING:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "0"

    filled-new-array {v8, v15, v10, v11, v14}, [Ljava/lang/String;

    move-result-object v12

    move-object/from16 v21, v3

    const-string v3, "gfx_distanceScaling"

    invoke-direct {v0, v7, v3, v12, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->POP_DENSITY:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "gfx_popDensity"

    filled-new-array {v8, v15, v10, v11, v14}, [Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v3, v7, v11, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->POP_VARIETY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v26, ""

    const-string v27, "1"

    const-string v22, "0"

    const-string v23, "0.2"

    const-string v24, "0.4"

    const-string v25, "0.6"

    filled-new-array/range {v22 .. v27}, [Ljava/lang/String;

    move-result-object v3

    const-string v26, "80%"

    const-string v27, "100%"

    const-string v22, "0%"

    const-string v23, "20%"

    const-string v24, "40%"

    const-string v25, "60%"

    filled-new-array/range {v22 .. v27}, [Ljava/lang/String;

    move-result-object v7

    const-string v11, "gfx_popVariety"

    invoke-direct {v0, v2, v11, v3, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, v9, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->pcDistance(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v6, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v5, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$43;

    invoke-direct {v3, v0, v2, v6, v4}, Lcom/thegwchr/fuzzy/LauncherActivity$43;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;Landroid/widget/LinearLayout;[Ljava/lang/String;)V

    iput-object v3, v5, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SHADOW_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_shadows"

    const-string v4, "3"

    move-object/from16 v6, v21

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsShadowQualityRow(Ljava/lang/String;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SOFT_SHADOWS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_softShadows"

    const-string v5, "2"

    filled-new-array {v14, v13, v5, v4}, [Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v2, v3, v7, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->HIRES_SHADOWS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, v19

    move-object/from16 v9, v20

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v11

    const-string v12, "gfx_hiresShadows"

    invoke-direct {v0, v2, v12, v3, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->LONG_SHADOWS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v11

    const-string v12, "gfx_longShadows"

    invoke-direct {v0, v2, v12, v3, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SHADOW_DISTANCE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1.5"

    filled-new-array {v14, v3, v5, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "\u00d72"

    const-string v12, "\u00d73"

    move-object/from16 v19, v10

    const-string v10, "\u00d71"

    move-object/from16 v20, v15

    const-string v15, "\u00d71.5"

    filled-new-array {v10, v15, v11, v12}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "gfx_shadowDistance"

    invoke-direct {v0, v2, v11, v3, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->REFLECTION_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_reflections"

    filled-new-array {v8, v13, v14, v4}, [Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v2, v3, v10, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->AMBIENT_OCCLUSION:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_ssao"

    filled-new-array {v8, v13, v14, v4}, [Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v2, v3, v10, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->FXAA:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "gfx_fxaa"

    invoke-direct {v0, v2, v11, v3, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->GRASS_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_grass"

    filled-new-array {v8, v13, v14, v4}, [Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v2, v3, v10, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->PARTICLE_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_particles"

    filled-new-array {v8, v13, v14, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->WATER_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v4

    const-string v10, "gfx_water"

    invoke-direct {v0, v2, v10, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->POST_FX:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gfx_postfx"

    filled-new-array {v8, v13, v5, v14}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->MOTION_BLUR:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v4, v19

    move-object/from16 v3, v20

    filled-new-array {v14, v3, v4, v13}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v16

    move-object/from16 v6, v17

    move-object/from16 v10, v18

    filled-new-array {v9, v4, v6, v10}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "gfx_motionBlur"

    invoke-direct {v0, v2, v6, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->FOG_VOLUMES:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "gfx_fog"

    invoke-direct {v0, v2, v6, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->ANISO:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "8"

    const-string v4, "16"

    const-string v6, "4"

    filled-new-array {v14, v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "8\u00d7"

    const-string v5, "16\u00d7"

    const-string v6, "2\u00d7"

    const-string v7, "4\u00d7"

    filled-new-array {v9, v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "gfx_aniso"

    invoke-direct {v0, v2, v5, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private buildFriendsPanel()Landroid/view/View;
    .locals 12

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v0, v3, v5, v6, v8}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, -0x38000000    # -131072.0f

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    const v8, 0x30ffffff

    invoke-virtual {v3, v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setElevation(F)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_UPPER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x41700000    # 15.0f

    const/4 v8, -0x1

    invoke-direct {p0, v4, v6, v8, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsTitle:Landroid/widget/TextView;

    const v6, 0x3df5c28f    # 0.12f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsTitle:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, 0x0

    invoke-direct {v6, v10, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "\u2715"

    const v6, -0x474748

    invoke-direct {p0, v4, v2, v6, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v4, v9, v11, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$57;

    invoke-direct {v4, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$57;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v10, v3, v10, v6}, Landroid/view/View;->setPadding(IIII)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ADD_BY_NICKNAME:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v6, 0x80001

    invoke-direct {p0, v3, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeField(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->addFriendField:Landroid/widget/EditText;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v6, v10, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->ADD:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$58;

    invoke-direct {v6, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$58;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42800000    # 64.0f

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v7

    invoke-direct {v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v2, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildOnlinePanel()Landroid/widget/LinearLayout;
    .locals 15

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iput-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signedOutPanel:Landroid/view/View;

    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x474748

    const/4 v6, 0x0

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInHeading:Landroid/widget/TextView;

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    iget-boolean v9, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v11, 0x41000000    # 8.0f

    if-eqz v9, :cond_0

    move v9, v11

    goto :goto_0

    :cond_0
    move v9, v10

    :goto_0
    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-virtual {v7, v6, v8, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInHeading:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->EMAIL:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x21

    invoke-direct {p0, v7, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeField(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    iput-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->PASSWORD:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x81

    invoke-direct {p0, v7, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeField(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    iput-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordField:Landroid/widget/EditText;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "email"

    invoke-interface {v8, v9, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    iget-object v8, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordField:Landroid/widget/EditText;

    filled-new-array {v7, v8}, [Landroid/widget/EditText;

    move-result-object v7

    move v8, v6

    :goto_1
    const/high16 v9, 0x43960000    # 300.0f

    const/4 v12, 0x2

    if-ge v8, v12, :cond_2

    aget-object v12, v7, v8

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    iget-boolean v14, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v14, :cond_1

    const/high16 v14, 0x42200000    # 40.0f

    goto :goto_2

    :cond_1
    const/high16 v14, 0x42300000    # 44.0f

    :goto_2
    invoke-direct {p0, v14}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v13, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    iput v9, v13, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v12, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v7

    iput-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInButton:Landroid/widget/Button;

    new-instance v8, Lcom/thegwchr/fuzzy/LauncherActivity$50;

    invoke-direct {v8, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$50;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->playParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v11, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInButton:Landroid/widget/Button;

    invoke-virtual {v2, v11, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->CREATE_ACCOUNT:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v7

    new-instance v11, Lcom/thegwchr/fuzzy/LauncherActivity$51;

    invoke-direct {v11, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$51;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v7, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v11, Lcom/thegwchr/fuzzy/Tr;->SERVER:[Ljava/lang/String;

    invoke-static {v11}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v11

    new-instance v12, Lcom/thegwchr/fuzzy/LauncherActivity$52;

    invoke-direct {v12, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$52;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    filled-new-array {v7, v11}, [Landroid/widget/Button;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->toolRow([Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v7

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iput-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signedInPanel:Landroid/view/View;

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    iget-boolean v11, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v11, :cond_3

    const/high16 v11, 0x41200000    # 10.0f

    goto :goto_3

    :cond_3
    const/high16 v11, 0x41800000    # 16.0f

    :goto_3
    invoke-direct {p0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    invoke-virtual {v7, v6, v8, v6, v11}, Landroid/view/View;->setPadding(IIII)V

    const/16 v8, 0x2e

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeAvatar(I)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->avatarView:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v8, v4, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v4, 0x41a00000    # 20.0f

    const/4 v11, -0x1

    invoke-direct {p0, v3, v4, v11, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nicknameView:Landroid/widget/TextView;

    invoke-direct {p0, v3, v10, v5, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->detailView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nicknameView:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->detailView:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->PLAY_ONLINE:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePlayButton:Landroid/widget/Button;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$53;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$53;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePlayButton:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->playParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->FRIENDS:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsButton:Landroid/widget/Button;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$54;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$54;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ACCOUNT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$55;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$55;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->SIGN_OUT:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$56;

    invoke-direct {v4, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$56;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsButton:Landroid/widget/Button;

    filled-new-array {v4, v1, v3}, [Landroid/widget/Button;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->toolRow([Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {v3, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeStatus()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineStatus:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->statusParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildSettingsPanel()Landroid/widget/LinearLayout;
    .locals 25

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSLanguage;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-result-object v3

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherLanguage;->addRow(Landroid/content/Context;Landroid/widget/LinearLayout;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$37;

    invoke-direct {v4, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$37;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->SECTION_DISPLAY:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v4, v3, Landroid/graphics/Point;->x:I

    iget v5, v3, Landroid/graphics/Point;->y:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v5, -0x2

    and-int/2addr v4, v5

    iget v6, v3, Landroid/graphics/Point;->x:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    and-int/2addr v3, v5

    const/4 v6, 0x3

    const/4 v7, 0x5

    filled-new-array {v6, v7}, [I

    move-result-object v8

    const/4 v9, 0x2

    filled-new-array {v9, v6}, [I

    move-result-object v9

    const/4 v10, 0x4

    filled-new-array {v6, v10}, [I

    move-result-object v6

    const/4 v10, 0x6

    filled-new-array {v7, v10}, [I

    move-result-object v11

    filled-new-array {v2, v2}, [I

    move-result-object v12

    filled-new-array {v8, v9, v6, v11, v12}, [[I

    move-result-object v6

    const/16 v10, 0xc

    new-array v8, v10, [Ljava/lang/String;

    new-array v9, v10, [Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, ""

    aput-object v11, v8, v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/thegwchr/fuzzy/Tr;->DEFAULT_UPPER:[Ljava/lang/String;

    invoke-static {v13}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "  "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->defaultResolution()Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0x78

    move/from16 v16, v2

    const/16 v2, 0xd7

    invoke-virtual {v14, v15, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v9, v10

    move v12, v10

    :goto_0
    if-ge v12, v7, :cond_1

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v17, v6, v12

    aget v18, v17, v10

    mul-int v18, v18, v4

    aget v17, v17, v16

    div-int v18, v18, v17

    and-int/lit8 v7, v18, -0x2

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "x"

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v6, v12

    aget v18, v7, v10

    mul-int v18, v18, v3

    aget v7, v7, v16

    div-int v18, v18, v7

    and-int/lit8 v7, v18, -0x2

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v14, v12, 0x1

    aput-object v7, v8, v14

    move/from16 v18, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v6, v12

    aget v12, v7, v18

    aget v7, v7, v16

    if-ne v12, v7, :cond_0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->NATIVE:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_0
    move-object v7, v11

    :goto_1
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v9, v14

    move v12, v14

    move/from16 v10, v18

    const/4 v7, 0x5

    goto :goto_0

    :cond_1
    move/from16 v18, v10

    const/4 v2, 0x6

    const-string v3, "640x360"

    aput-object v3, v8, v2

    const-string v3, "640\u00d7360"

    aput-object v3, v9, v2

    const/4 v2, 0x7

    const-string v3, "854x480"

    aput-object v3, v8, v2

    const-string v3, "854\u00d7480"

    aput-object v3, v9, v2

    goto/32 :goto_6

    nop

    nop

    nop

    :goto_2
    const-string v3, "resolution"

    invoke-direct {v0, v2, v3, v8, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResolutionRows(Landroid/widget/LinearLayout;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->VSYNC:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "off"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->ON_UPPER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->OFF_UPPER:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "vsync"

    invoke-direct {v0, v2, v8, v3, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->TARGET_FPS:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v23, "120"

    const-string v24, "off"

    const-string v19, "30"

    const-string v20, "45"

    const-string v21, ""

    const-string v22, "90"

    filled-new-array/range {v19 .. v24}, [Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->UNLIMITED:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v19, "30"

    const-string v20, "45"

    const-string v21, "60"

    const-string v22, "90"

    const-string v23, "120"

    filled-new-array/range {v19 .. v24}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "fpsTarget"

    invoke-direct {v0, v2, v8, v3, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SECTION_PERFORMANCE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->performance(Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->THREAD_PINNING:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "on"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "threadPinning2"

    invoke-direct {v0, v2, v6, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsGameconfigRow(Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsLowRamRow(Landroid/widget/LinearLayout;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->installed(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    aput-object v11, v3, v18

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->SYSTEM_DRIVER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v18

    move/from16 v6, v18

    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    add-int/lit8 v7, v6, 0x1

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;

    iget-object v8, v8, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->folder:Ljava/lang/String;

    aput-object v8, v3, v7

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->label()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v7

    move v6, v7

    goto :goto_3

    :cond_2
    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->VULKAN_DRIVER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "vulkanDriver"

    invoke-direct {v0, v6, v7, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->IMPORT_DRIVER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iput-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->driverImportRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$38;

    invoke-direct {v4, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$38;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    new-instance v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->REMOVE_DRIVER:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->driverRemoveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$39;

    invoke-direct {v3, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$39;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildCustomGraphics()Landroid/widget/LinearLayout;

    move-result-object v2

    const-string v4, "low"

    const-string v6, "ultra"

    const-string v7, "custom"

    const-string v9, "potato"

    filled-new-array {v4, v11, v6, v7, v9}, [Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/thegwchr/fuzzy/Tr;->LOW_UPPER:[Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->DEFAULT_UPPER:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->ULTRA_UPPER:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v12, Lcom/thegwchr/fuzzy/Tr;->CUSTOM_UPPER:[Ljava/lang/String;

    invoke-static {v12}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v6, "PERFORMANCE"

    invoke-static/range {v6 .. v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "BALANCED"

    invoke-static/range {v9 .. v9}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "QUALITY"

    invoke-static/range {v10 .. v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v3, "POTATO"

    filled-new-array {v6, v9, v10, v12, v3}, [Ljava/lang/String;

    move-result-object v6

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->GRAPHICS_PRESET:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v9, "quality"

    invoke-direct {v0, v3, v9, v4, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v3

    iget-object v4, v3, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$40;

    invoke-direct {v6, v0, v4, v2}, Lcom/thegwchr/fuzzy/LauncherActivity$40;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;Landroid/widget/LinearLayout;)V

    iput-object v6, v3, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v9, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    move/from16 v10, v18

    goto :goto_4

    :cond_4
    const/16 v10, 0x8

    :goto_4
    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SECTION_GRAPHICS:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->graphics(Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    const-string v3, "1"

    if-nez v2, :cond_5

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->TEXTURE_QUALITY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "0"

    const-string v6, "2"

    filled-new-array {v11, v4, v3, v6}, [Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->VERY_HIGH_UPPER:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/thegwchr/fuzzy/Tr;->NORMAL_UPPER:[Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/thegwchr/fuzzy/Tr;->HIGH_UPPER:[Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v6, v8, v9, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v2, "TEXTURE QUALITY"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "textureQuality"

    invoke-direct {v0, v2, v7, v4, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_5
    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->population(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsPopulationRows(Landroid/widget/LinearLayout;)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->isBankRelease()Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v2, "Renderer diagnostics"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "OFF"

    const-string v6, "ON"

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO SUN SHADOWS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoShadowReveal"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO DEPTH BOUNDS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoDepthBounds"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO PASS MERGE"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoPassMerge"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO RECORD PASS MERGE"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoRecordMerge"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO REPLAY PASS MERGE"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoReplayMerge"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "ALLOW ADRENO SHADOW MERGE"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagAllowShadowMerge"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO RENDER PASS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoRenderPass"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "EXACT FRAMEBUFFER PASS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagExactFramebufferPass"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "EMULATE CLIP DISTANCE"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagEmulateClipDistance"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "FULL BARRIERS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagFullBarriers"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "NO LOCAL LIGHTS"

    invoke-static/range {v8 .. v8}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "vkDiagNoLocalLights"

    invoke-direct {v0, v8, v9, v2, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "NO AMBIENT VOLUMES"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "vkDiagNoAmbientVolumes"

    invoke-direct {v0, v4, v6, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v2, "BankRelease only. Changes the image or performance.\nTest one switch at a time; restart the game after each change."

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v4, :cond_6

    const/high16 v4, 0x43b40000    # 360.0f

    goto :goto_5

    :cond_6
    const/high16 v4, 0x43e60000    # 460.0f

    :goto_5
    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v0

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->organize(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->reorderRows(Landroid/view/ViewGroup;Ljava/util/List;)V

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResetDefaultRow(Landroid/widget/LinearLayout;)V

    return-object v1

    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0x1aa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xf0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v8, v4

    aput-object v3, v9, v4

    const/16 v2, 0x9

    const-string v3, "480x270"

    aput-object v3, v8, v2

    const-string v3, "480\u00d7270"

    aput-object v3, v9, v2

    const/16 v2, 0xa

    const-string v3, "568x320"

    aput-object v3, v8, v2

    const-string v3, "568\u00d7320"

    aput-object v3, v9, v2

    const/16 v2, 0xb

    const-string v3, "custom"

    aput-object v3, v8, v2

    const-string v3, "CUSTOM"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v9, v2

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->RESOLUTION:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto/32 :goto_2
.end method

.method private buildStoryPanel()Landroid/widget/LinearLayout;
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->PLAY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->playButton:Landroid/widget/Button;

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$45;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$45;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->playParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$46;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$46;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43960000    # 300.0f

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BENCHMARK:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$47;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$47;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->COMMAND_LINE:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    new-instance v5, Lcom/thegwchr/fuzzy/LauncherActivity$48;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$48;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->CLEAR_CACHE:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    new-instance v5, Lcom/thegwchr/fuzzy/LauncherActivity$49;

    invoke-direct {v5, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$49;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    filled-new-array {v1, v3, v2}, [Landroid/widget/Button;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->toolRow([Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeStatus()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->statusParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private buildUi()Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    const/16 v3, 0x258

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ge v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    iput-boolean v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    const-string v3, "launcher/background"

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineBackgrounds:Ljava/util/List;

    const-string v3, "launcher/online/background"

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V

    const-string v2, "launcher/cover.png"

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyCover:Landroid/graphics/Bitmap;

    const-string v2, "launcher/online/cover.png"

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineCover:Landroid/graphics/Bitmap;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxBackgrounds:Ljava/util/List;

    const-string v3, "launcher/sandbox/background"

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V

    const-string v2, "launcher/sandbox/cover.png"

    invoke-direct {v0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxCover:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v3, :cond_1

    const/high16 v3, 0x41e00000    # 28.0f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x42300000    # 44.0f

    :goto_1
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iget-boolean v8, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v9, 0x41200000    # 10.0f

    if-eqz v8, :cond_2

    move v8, v9

    goto :goto_2

    :cond_2
    const/high16 v8, 0x41800000    # 16.0f

    :goto_2
    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    iget-boolean v10, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v10, :cond_3

    const/high16 v10, 0x41e00000    # 28.0f

    goto :goto_3

    :cond_3
    const/high16 v10, 0x42300000    # 44.0f

    :goto_3
    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v10

    iget-boolean v11, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v11, :cond_4

    const/high16 v11, 0x41000000    # 8.0f

    goto :goto_4

    :cond_4
    const/high16 v11, 0x41600000    # 14.0f

    :goto_4
    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    invoke-virtual {v2, v3, v8, v10, v11}, Landroid/view/View;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v8, 0x10

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v10, Lcom/thegwchr/fuzzy/LauncherActivity$5;

    invoke-direct {v10, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$5;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v11, "L1"

    invoke-direct {v0, v11, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->bumper(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->TAB_ONLINE:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineTab:Landroid/widget/TextView;

    sget-object v10, Lcom/thegwchr/fuzzy/Tr;->TAB_STORY:[Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyTab:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v10, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v12, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineTab:Landroid/widget/TextView;

    nop

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v11, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyTab:Landroid/widget/TextView;

    invoke-virtual {v3, v11, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v11, "SANDBOX"

    invoke-direct {v0, v11, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxTab:Landroid/widget/TextView;

    new-instance v12, Lcom/thegwchr/fuzzy/NSSandboxClick;

    invoke-direct {v12, v0}, Lcom/thegwchr/fuzzy/NSSandboxClick;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {v3, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    iput v9, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v9, Lcom/thegwchr/fuzzy/LauncherActivity$6;

    invoke-direct {v9, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$6;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v11, "R1"

    invoke-direct {v0, v11, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->bumper(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v3, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildAccountChip()Landroid/view/View;

    move-result-object v9

    nop

    iget-object v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v10, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v10, :cond_5

    const/high16 v10, 0x42300000    # 44.0f

    goto :goto_5

    :cond_5
    const/high16 v10, 0x42500000    # 52.0f

    :goto_5
    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v10

    const/4 v14, -0x1

    invoke-direct {v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v9, -0xeeeeef

    invoke-virtual {v3, v9}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v9, 0x2

    new-array v10, v9, [Landroid/widget/ImageView;

    iput-object v10, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->layers:[Landroid/widget/ImageView;

    move v10, v5

    :goto_6
    const/4 v15, 0x0

    if-ge v10, v9, :cond_7

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    if-nez v10, :cond_6

    move v15, v11

    :cond_6
    invoke-virtual {v6, v15}, Landroid/view/View;->setAlpha(F)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->layers:[Landroid/widget/ImageView;

    aput-object v6, v7, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_7
    iget-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    iget-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->layers:[Landroid/widget/ImageView;

    aget-object v6, v6, v5

    iget-object v7, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_8
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->BL_TR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v10, -0x20000000

    const/high16 v12, 0x60000000

    filled-new-array {v10, v12, v5}, [I

    move-result-object v10

    invoke-direct {v7, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyCover:Landroid/graphics/Bitmap;

    const/high16 v7, 0x41a00000    # 20.0f

    if-eqz v6, :cond_a

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->coverView:Landroid/widget/ImageView;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyCover:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->coverView:Landroid/widget/ImageView;

    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v9, :cond_9

    const/high16 v9, 0x42dc0000    # 110.0f

    goto :goto_7

    :cond_9
    const/high16 v9, 0x43160000    # 150.0f

    :goto_7
    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    const v10, 0x800033

    invoke-direct {v6, v9, v13, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v10

    invoke-virtual {v6, v9, v10, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->coverView:Landroid/widget/ImageView;

    invoke-virtual {v3, v9, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v6, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    iget-object v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->coverView:Landroid/widget/ImageView;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v9, :cond_b

    const/high16 v9, 0x41b00000    # 22.0f

    goto :goto_8

    :cond_b
    const/high16 v9, 0x41e00000    # 28.0f

    :goto_8
    const-string v10, ""

    invoke-static {v0, v10, v9, v14, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v7, -0x40000000    # -2.0f

    invoke-virtual {v9, v4, v15, v8, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v8, 0x41500000    # 13.0f

    if-eqz v4, :cond_c

    move v4, v8

    goto :goto_9

    :cond_c
    const/high16 v4, 0x41700000    # 15.0f

    :goto_9
    invoke-static {v0, v10, v4, v14, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    const v9, 0x3f933333    # 1.15f

    invoke-virtual {v4, v15, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    const/high16 v9, 0x43d20000    # 420.0f

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v4, v9, v15, v12, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    invoke-virtual {v4, v5, v9, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v9, 0x800053

    invoke-direct {v4, v13, v13, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v9, 0x41a00000    # 20.0f

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v9

    iget-boolean v15, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v15, :cond_d

    const/high16 v15, 0x41400000    # 12.0f

    goto :goto_a

    :cond_d
    const/high16 v15, 0x41900000    # 18.0f

    :goto_a
    invoke-direct {v0, v15}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v15

    invoke-virtual {v4, v12, v5, v9, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v6, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$7;

    invoke-direct {v4, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$7;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsReplaceLanding(Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingPage:Landroid/view/ViewGroup;

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v0, v10, v8, v14, v5}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->TAB_SETTINGS:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$8;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$8;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v7, "\u2261"

    invoke-direct {v0, v4, v7, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$9;

    invoke-direct {v4, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$9;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v6, "Social Club"

    const-string v7, "Y"

    invoke-direct {v0, v6, v7, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->socialHint:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->PLAY_ANYWAY:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$10;

    invoke-direct {v6, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$10;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v7, "X"

    invoke-direct {v0, v4, v7, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->playAnywayHint:Landroid/widget/TextView;

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->playAnywayHint:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    const-string v4, "EXIT GAME"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lcom/thegwchr/fuzzy/NSSplitExit;

    invoke-direct {v7, v0}, Lcom/thegwchr/fuzzy/NSSplitExit;-><init>(Landroid/app/Activity;)V

    const-string v8, "B"

    invoke-direct {v0, v4, v8, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v7, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v7, :cond_e

    const/high16 v12, 0x42300000    # 44.0f

    goto :goto_b

    :cond_e
    const/high16 v12, 0x42500000    # 52.0f

    :goto_b
    invoke-direct {v0, v12}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v7

    invoke-direct {v4, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->title:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsTab:Landroid/widget/TextView;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildStoryPanel()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyPanel:Landroid/view/View;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildOnlinePanel()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePanel:Landroid/view/View;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildSettingsPanel()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->status:Landroid/widget/TextView;

    invoke-direct {v0, v2, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->mirror(Landroid/widget/TextView;Z)V

    iget-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineStatus:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->mirror(Landroid/widget/TextView;Z)V

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildFriendsPanel()Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v3, :cond_f

    const/high16 v3, 0x43a00000    # 320.0f

    goto :goto_c

    :cond_f
    const/high16 v3, 0x43b40000    # 360.0f

    :goto_c
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    const v4, 0x800005

    invoke-direct {v2, v3, v14, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v3, :cond_10

    const/high16 v3, 0x42600000    # 56.0f

    goto :goto_d

    :cond_10
    const/high16 v3, 0x428c0000    # 70.0f

    :goto_d
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v3, :cond_11

    const/high16 v3, 0x42300000    # 44.0f

    goto :goto_e

    :cond_11
    const/high16 v3, 0x42680000    # 58.0f

    :goto_e
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-boolean v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v3, :cond_12

    const/high16 v3, 0x41e00000    # 28.0f

    goto :goto_f

    :cond_12
    const/high16 v3, 0x42300000    # 44.0f

    :goto_f
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    invoke-virtual {v1, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    return-object v1
.end method

.method private bumper(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0xd5d5d6

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pad:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p1, Lcom/thegwchr/fuzzy/LauncherActivity$12;

    invoke-direct {p1, p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity$12;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private cacheBytes()J
    .locals 8

    sget-object v0, Lcom/thegwchr/fuzzy/LauncherActivity;->CACHE_DIRS:[Ljava/lang/String;

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v5, v0, v4

    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->sizeOf(Ljava/io/File;)J

    move-result-wide v5

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-wide v2
.end method

.method private checkCrash()V
    .locals 3

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashChecking:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashChecking:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$3;

    invoke-direct {v2, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$3;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/io/File;)V

    const-string p0, "crash-report"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private chooseGameLocation()V
    .locals 4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->accessible(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->gameLocationProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ALL_FILES_NEEDED:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v2

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->APPLICATION_DATA:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SPECIFY_DATA:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$16;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$16;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private chooseStorageVolume()V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "storage"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/storage/StorageManager;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageVolume;

    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mounted"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "mounted_ro"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getDirectory()Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3, p0}, Landroid/os/storage/StorageVolume;->getDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->INTERNAL_STORAGE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CHOOSE_STORAGE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$18;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$18;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {v2, v1, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private chosenServer()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "server"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GwscClient;->defaultHost:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v2

    :cond_0
    return-object v0
.end method

.method private confirmBenchmark()V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->RUN_BENCHMARK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BENCHMARK_MESSAGE:[Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarks:Ljava/io/File;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->RUN:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$100;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$100;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private confirmClearCache()V
    .locals 6

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CLEAR_TITLE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CLEAR_MESSAGE:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->cacheBytes()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CLEAR:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$102;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$102;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private confirmSignOutEverywhere()V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SIGN_OUT_EVERYWHERE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_OUT_ALL_MESSAGE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_OUT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$80;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$80;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private createAccountDialog()V
    .locals 10

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogForm()Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->EMAIL:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x21

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v7

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->NICKNAME_HINT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v8

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->PASSWORD_HINT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x81

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v5

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CONFIRM_PASSWORD:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v6

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CREATE_TITLE:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CREATE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    move-result-object v9

    const/4 v0, -0x1

    invoke-virtual {v9, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Shown;->getButton(I)Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$68;

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/thegwchr/fuzzy/LauncherActivity$68;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/thegwchr/fuzzy/GtaFrontend$Shown;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private debugScriptsSelected()Z
    .locals 8

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".bank"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->commandLineFile:Ljava/io/File;

    if-nez p0, :cond_0

    goto :goto_4

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\s+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_4

    aget-object v6, v3, v5

    const-string v7, "#"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_3

    :cond_1
    const-string v7, "-androidUseDebugScripts"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "\"-androidUseDebugScripts\""

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_4
    return v1
.end method

.method private defaultResolution()Ljava/lang/String;
    .locals 7

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-lez p0, :cond_2

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-double v1, p0

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v1, v3

    int-to-double v5, v0

    div-double/2addr v5, v3

    const-wide v3, 0x4082c00000000000L    # 600.0

    cmpg-double p0, v5, v3

    if-gez p0, :cond_1

    div-double v5, v3, v5

    mul-double/2addr v1, v5

    move-wide v5, v3

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    and-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    and-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .locals 7

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    array-length v3, v0

    move v4, v1

    move v5, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v6, v0, v4

    invoke-static {v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->deleteTree(Ljava/io/File;)Z

    move-result v6

    and-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    move v5, v2

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    if-eqz v5, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method private dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;
    .locals 1

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 1

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setInputType(I)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private dialogForm()Landroid/widget/LinearLayout;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v3, p0, v1}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private drift(Landroid/widget/ImageView;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8a3d71    # 1.08f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x2710

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private editCommandLine()V
    .locals 5

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->commandLineFile:Ljava/io/File;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinLines(I)V

    const v1, 0x800033

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0xa0001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setInputType(I)V

    const-string v1, "-argument -other=value\n# a comment line"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->COMMAND_LINE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->COMMAND_LINE_MESSAGE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SAVE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$101;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$101;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private explainOnline()V
    .locals 3

    iget v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwscState:I

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ReleaseCheck;->online(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "GTA Online"

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    if-eqz v0, :cond_0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANT_REACH:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->NO_INTERNET:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v1, p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signInPage()V

    return-void
.end method

.method private static firstLine(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-object p0

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private friendAchievements(ILjava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/users/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/achievements"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$85;

    invoke-direct {v1, p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity$85;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    const-string p0, "GET"

    const/4 p2, 0x0

    invoke-virtual {v0, p0, p1, p2, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private friendAction(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$93;

    invoke-direct {v1, p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity$93;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p1, p2, p0, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private friendRow(Lorg/json/JSONObject;I)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v1}, Landroid/view/View;->setPadding(IIII)V

    const-string v1, "nickname"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "rockstarId"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/16 v4, 0x22

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeAvatar(I)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {p0, v4, v1, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAvatar(Landroid/widget/TextView;Ljava/lang/String;Z)V

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v4, v7, v3, v8, v3}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v7, 0x41700000    # 15.0f

    const/4 v8, -0x1

    invoke-direct {p0, v1, v7, v8, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v7, "online"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v7, :cond_0

    const-string v9, "\u25cf "

    goto :goto_0

    :cond_0
    const-string v9, "\u25cb "

    :goto_0
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->seenText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz v7, :cond_1

    const v7, -0xc13092

    goto :goto_1

    :cond_1
    const v7, -0x474748

    :goto_1
    invoke-direct {p0, p1, v6, v7, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-ne p2, v5, :cond_2

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->ACCEPT:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$87;

    invoke-direct {p2, p0, v2, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$87;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ILjava/lang/String;)V

    invoke-direct {p0, p1, v5, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DECLINE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$88;

    invoke-direct {p2, p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity$88;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    invoke-direct {p0, p1, v3, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0

    :cond_2
    const/4 p1, 0x2

    if-ne p2, p1, :cond_3

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$89;

    invoke-direct {p2, p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity$89;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;I)V

    invoke-direct {p0, p1, v3, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0

    :cond_3
    new-instance p1, Lcom/thegwchr/fuzzy/LauncherActivity$90;

    invoke-direct {p1, p0, v2, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$90;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ILjava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/thegwchr/fuzzy/LauncherActivity$91;

    invoke-direct {p1, p0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity$91;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method private gameLocationProblem(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/LocalGameData;->pathTooLong(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DATA_PATH_TOO_LONG:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/LocalGameData;->missing(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->DATA_MISSING_ITEMS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-static {v0, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private gameProcessRunning()Z
    .locals 5

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":game"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method

.method private hasAllFilesAccess()Z
    .locals 0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private hideSystemBars()V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private hint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, p2}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v1

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "B"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$13;

    invoke-direct {p2, p0, p1, p3}, Lcom/thegwchr/fuzzy/LauncherActivity$13;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private isBankRelease()Z
    .locals 1

    const-string v0, "com.thegwchr.fuzzy.bank"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private isLowRamOptimized()Z
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "low_ram_optimizer"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->lowRam()Z

    move-result v0

    return v0
.end method

.method private lastBenchmark()Ljava/lang/String;
    .locals 10

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarks:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    move-object v4, v0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, p0, v3

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Benchmark-"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v4, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    :cond_1
    move-object v4, v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v4, :cond_4

    return-object v0

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_1
    if-ge v2, v3, :cond_9

    aget-object v5, v1, v2

    const-string v6, "Frames Per Second"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    const/4 v4, 0x1

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_8

    const-string v6, "Pass"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_3

    :cond_6
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x4

    if-lt v6, v7, :cond_8

    const/4 v6, 0x3

    :try_start_0
    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_7

    const-string v7, " / "

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    const-string v7, "%.1f"

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_8
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_9
    :goto_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_4

    :cond_a
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->LAST_BENCHMARK:[Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_4
    return-object v0
.end method

.method private loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private loadBackgrounds(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->loadAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private locationChanged()V
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshState()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintLanding()V

    return-void
.end method

.method private lowRam()Z
    .locals 6

    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v2, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_1

    const-wide v4, 0x251c00000L

    cmp-long p0, v2, v4

    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private makeAvatar(I)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p1

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeButton(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 8

    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$60;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$60;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 p1, -0x1000000

    const/4 v1, -0x1

    if-eqz p2, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    if-eqz p2, :cond_1

    const/high16 v2, 0x41b00000    # 22.0f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x41600000    # 14.0f

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_2

    const v2, 0x3f5c28f6    # 0.86f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextScaleX(F)V

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v2, p0, v2}, Landroid/view/View;->setPadding(IIII)V

    if-nez p2, :cond_3

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v3, 0xd

    const/4 v4, 0x2

    const/16 v5, 0x9

    invoke-virtual {v0, v5, v3, p0, v4}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    :cond_3
    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v3, 0x10100a7

    filled-new-array {v3}, [I

    move-result-object v4

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    if-eqz p2, :cond_4

    const v6, -0x2f2f30

    goto :goto_2

    :cond_4
    move v6, v1

    :goto_2
    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v4, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v4, 0x101009c

    filled-new-array {v4}, [I

    move-result-object v5

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    if-eqz p2, :cond_5

    const v7, -0x474748

    goto :goto_3

    :cond_5
    move v7, v1

    :goto_3
    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v5, v2, [I

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    if-eqz p2, :cond_6

    move v7, v1

    goto :goto_4

    :cond_6
    const/high16 v7, -0x60000000

    :goto_4
    invoke-direct {v6, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-nez p2, :cond_7

    new-instance p0, Landroid/content/res/ColorStateList;

    filled-new-array {v3}, [I

    move-result-object p2

    filled-new-array {v4}, [I

    move-result-object v3

    new-array v2, v2, [I

    filled-new-array {p2, v3, v2}, [[I

    move-result-object p2

    filled-new-array {p1, p1, v1}, [I

    move-result-object p1

    invoke-direct {p0, p2, p1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_7
    return-object v0
.end method

.method private makeCheckBox(Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .locals 1

    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    return-object v0
.end method

.method private makeField(Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 2

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setInputType(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const p1, -0x7f7f80

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHintTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p2

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p2, v1, p1, v1}, Landroid/view/View;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const p2, -0xf5f5f6

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const p2, -0x7f000001

    invoke-virtual {p1, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private makeStatus()Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v1, -0x474748

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x41600000    # 14.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41b00000    # 22.0f

    :goto_0
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeTab(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance p1, Lcom/thegwchr/fuzzy/LauncherActivity$59;

    invoke-direct {p1, p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity$59;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-object v0
.end method

.method private mirror(Landroid/widget/TextView;Z)V
    .locals 1

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$15;

    invoke-direct {v0, p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity$15;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Z)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method private nicknameDialog()V
    .locals 5

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogForm()Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->NICKNAME_HINT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "nickname"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->CHANGE_NICKNAME:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->NICKNAME_MESSAGE:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SAVE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$78;

    invoke-direct {v3, p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$78;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private nsApplyTab(Z)V
    .locals 6

    const/4 p1, 0x0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    const/4 v1, 0x0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->title:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "online"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyTab:Landroid/widget/TextView;

    xor-int/lit8 v3, p1, 0x1

    invoke-direct {p0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintTab(Landroid/widget/TextView;Z)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineTab:Landroid/widget/TextView;

    invoke-direct {p0, v2, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintTab(Landroid/widget/TextView;Z)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->title:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string v3, "Grand Theft Auto Online"

    goto :goto_2

    :cond_2
    const-string v3, "Grand Theft Auto V"

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyPanel:Landroid/view/View;

    const/16 v3, 0x8

    if-eqz p1, :cond_3

    move v4, v3

    goto :goto_3

    :cond_3
    move v4, v1

    :goto_3
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePanel:Landroid/view/View;

    if-eqz p1, :cond_4

    move v4, v1

    goto :goto_4

    :cond_4
    move v4, v3

    :goto_4
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_6

    if-eqz p1, :cond_5

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePanel:Landroid/view/View;

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyPanel:Landroid/view/View;

    :goto_5
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v4, 0xa0

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_6
    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->coverView:Landroid/widget/ImageView;

    if-eqz v2, :cond_a

    if-eqz p1, :cond_7

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineCover:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_7

    goto :goto_6

    :cond_7
    iget-boolean v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v4, :cond_8

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxCover:Landroid/graphics/Bitmap;

    if-nez v4, :cond_9

    :cond_8
    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyCover:Landroid/graphics/Bitmap;

    :cond_9
    :goto_6
    if-eqz v4, :cond_a

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSizeCover(Landroid/widget/ImageView;)V

    :cond_a
    if-eqz p1, :cond_b

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineBackgrounds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineBackgrounds:Ljava/util/List;

    goto :goto_7

    :cond_b
    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxBackgrounds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    :cond_c
    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    :cond_d
    :goto_7
    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    if-eq v2, v4, :cond_e

    iput-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    const/4 v2, 0x0

    iput v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->backgroundIndex:I

    :cond_e
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    if-eqz v2, :cond_f

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_8

    :cond_f
    move v1, v3

    :goto_8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintLanding()V

    if-eqz p1, :cond_10

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshOnline()V

    :cond_10
    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherMusic;->play(Landroid/content/Context;)V

    return-void
.end method

.method private nsAutoResetRow(Landroid/widget/LinearLayout;)V
    .locals 3

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "Reset Auto Driver"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/thegwchr/fuzzy/NSAutoResetClick;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSAutoResetClick;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsGameconfigRow(Landroid/widget/LinearLayout;)V
    .locals 4

    const/4 v0, 0x5

    new-array v2, v0, [Ljava/lang/String;

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "default"

    aput-object v1, v2, v0

    const-string v1, "Default (Update RPF)"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "balanced"

    aput-object v1, v2, v0

    const-string v1, "Balanced"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "custom_ns"

    aput-object v1, v2, v0

    const-string v1, "Custom NS"

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, "balanced_plus"

    aput-object v1, v2, v0

    const-string v1, "Balanced Plus"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    const/4 v0, 0x4

    const-string v1, "extreme"

    aput-object v1, v2, v0

    const-string v1, "Extreme"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    const-string v0, "GAMECONFIG PROFILE (SANDBOX)"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ns_gameconfig_profile"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsLowRamRow(Landroid/widget/LinearLayout;)V
    .locals 6

    const-string v0, "RAM OPTIMIZER"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "low_ram_optimizer"

    const-string v2, ""

    const-string v3, "on"

    const-string v4, "off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "AUTO"

    const-string v4, "ON"

    const-string v5, "OFF"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsPaintTabs()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintTab(Landroid/widget/TextView;Z)V

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    or-int/2addr v1, v2

    xor-int/lit8 v1, v1, 0x1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyTab:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintTab(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private nsPassAspect(Landroid/content/Intent;)V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ns_aspect"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method private nsPassPopulation(Landroid/content/Intent;)V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ns_ped_density"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "ns_vehicle_density"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method private nsPopulationRows(Landroid/widget/LinearLayout;)V
    .locals 7

    const-string v0, ""

    const-string v1, "0"

    const-string v2, "1"

    const-string v3, "2"

    const-string v4, "3"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "DEFAULT"

    const-string v1, "OFF"

    const-string v2, "LOW (25%)"

    invoke-static/range {v2 .. v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "MEDIUM (50%)"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "HIGH (100%)"

    invoke-static/range {v4 .. v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "PEDESTRIAN DENSITY"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ns_ped_density"

    invoke-direct {p0, v0, v1, v5, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "VEHICLE DENSITY"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ns_vehicle_density"

    invoke-direct {p0, v0, v1, v5, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsReplaceLanding(Landroid/widget/FrameLayout;)V
    .locals 4

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    new-instance v0, Lcom/thegwchr/fuzzy/NSSplitLanding;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->storyBackgrounds:Ljava/util/List;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxBackgrounds:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2}, Lcom/thegwchr/fuzzy/NSSplitLanding;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Ljava/util/List;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsResetDefaultRow(Landroid/widget/LinearLayout;)V
    .locals 3

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "RESET DEFAULT"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    const-string v1, "ns_r4_reset"

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lcom/thegwchr/fuzzy/NSResetDefaultClick;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/NSResetDefaultClick;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private nsResolutionRows(Landroid/widget/LinearLayout;)V
    .locals 10

    const/4 v0, 0x7

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, ""

    aput-object v1, v2, v0

    const/4 v0, 0x1

    const-string v1, "40"

    aput-object v1, v2, v0

    const/4 v0, 0x2

    const-string v1, "50"

    aput-object v1, v2, v0

    const/4 v0, 0x3

    const-string v1, "60"

    aput-object v1, v2, v0

    const/4 v0, 0x4

    const-string v1, "75"

    aput-object v1, v2, v0

    const/4 v0, 0x5

    const-string v1, "85"

    aput-object v1, v2, v0

    const/4 v0, 0x6

    const-string v1, "100"

    aput-object v1, v2, v0

    const/4 v0, 0x7

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Use resolution"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "40%"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "50%"

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, "60%"

    aput-object v1, v3, v0

    const/4 v0, 0x4

    const-string v1, "75%"

    aput-object v1, v3, v0

    const/4 v0, 0x5

    const-string v1, "85%"

    aput-object v1, v3, v0

    const/4 v0, 0x6

    const-string v1, "100%"

    aput-object v1, v3, v0

    const-string v0, "RENDER SCALE"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ns_render_scale"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x5

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, ""

    aput-object v1, v2, v0

    const/4 v0, 0x1

    const-string v1, "16:9"

    aput-object v1, v2, v0

    const/4 v0, 0x2

    const-string v1, "18:9"

    aput-object v1, v2, v0

    const/4 v0, 0x3

    const-string v1, "20:9"

    aput-object v1, v2, v0

    const/4 v0, 0x4

    const-string v1, "4:3"

    aput-object v1, v2, v0

    const/4 v0, 0x5

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Auto"

    aput-object v1, v3, v0

    const/4 v0, 0x1

    const-string v1, "16:9"

    aput-object v1, v3, v0

    const/4 v0, 0x2

    const-string v1, "18:9"

    aput-object v1, v3, v0

    const/4 v0, 0x3

    const-string v1, "20:9"

    aput-object v1, v3, v0

    const/4 v0, 0x4

    const-string v1, "4:3"

    aput-object v1, v3, v0

    const-string v0, "ASPECT RATIO"

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ns_aspect"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "CUSTOM RESOLUTION"

    invoke-static/range {v1 .. v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Lcom/thegwchr/fuzzy/NSResolutionDialog;

    invoke-direct {v2, p0, v1}, Lcom/thegwchr/fuzzy/NSResolutionDialog;-><init>(Landroid/app/Activity;Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsResolveResolution(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "custom"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "ns_custom_res"

    const-string v2, "1280x720"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSResolutionSave;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "x"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v2, 0x1

    aget-object v4, v1, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const-string v1, "ns_render_scale"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x28

    if-lt v1, v2, :cond_1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_1

    mul-int/2addr v3, v1

    mul-int/2addr v4, v1

    div-int/2addr v3, v2

    div-int/2addr v4, v2

    :cond_1
    and-int/lit8 v3, v3, -0x2

    and-int/lit8 v4, v4, -0x2

    if-lez v3, :cond_2

    if-lez v4, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->defaultResolution()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private nsShadowQualityRow(Ljava/lang/String;Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;
    .locals 6

    const-string v0, ""

    const-string v1, "0"

    const-string v2, "1"

    const-string v3, "2"

    const-string v4, "3"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->DEFAULT_UPPER:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->OFF_UPPER:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->LOW_UPPER:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->NORMAL_UPPER:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->HIGH_UPPER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v5, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    move-result-object v0

    return-object v0
.end method

.method private nsSizeCover(Landroid/widget/ImageView;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    const/high16 v3, 0x41a00000    # 20.0f

    if-nez v2, :cond_0

    const/high16 v4, 0x43160000    # 150.0f

    if-eqz v1, :cond_1

    const/high16 v4, 0x42dc0000    # 110.0f

    goto :goto_0

    :cond_0
    const/high16 v4, 0x43160000    # 150.0f

    const/high16 v3, 0x41a00000    # 20.0f

    if-eqz v1, :cond_1

    const/high16 v4, 0x42dc0000    # 110.0f

    const/high16 v3, 0x41a00000    # 20.0f

    :cond_1
    :goto_0
    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v1, v4, :cond_2

    return-void

    :cond_2
    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private officialBuildAllowed()Z
    .locals 5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/a;->a(Landroid/content/Context;)Lcom/thegwchr/fuzzy/a;

    move-result-object v0

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/a;->a:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/high16 v0, 0x41980000    # 19.0f

    const/4 v2, -0x1

    const-string v3, "t.me/thegooneralwheelchair"

    const/4 v4, 0x0

    invoke-static {p0, v3, v0, v2, v4}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/lit8 v2, v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$64;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$64;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BUILD_WARNING_TITLE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BUILD_WARNING_BODY:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->DONE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return v4
.end method

.method private onlineAvailable()Z
    .locals 1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwscState:I

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private onlineWorkarounds()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "workarounds"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, " -netMpSkipCloudFileRequirements -netGameTransactionsNoToken -netshoptransactionnull -nocatalog -networkAssetIgnoreAll -netSessionIgnoreAssets -netSessionIgnoreDataHash"

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private paintAccountChip()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountName:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "nickname"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountName:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAvatar(Landroid/widget/TextView;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountName:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v1, -0xd5d5d6

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    const v2, -0x7f000001

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountAvatar:Landroid/widget/TextView;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private paintAccountDetail()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementCount:I

    const-string v1, ""

    if-gez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2605 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Achievements;->count(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x4d

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsDetail:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsDetail:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "   "

    :cond_3
    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->accountDetail:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private paintAvatar(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_0

    mul-int/lit8 v3, v3, 0x1f

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v2, v0

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    rem-int/lit16 v3, v3, 0x168

    add-int/lit16 v3, v3, 0x168

    rem-int/lit16 v3, v3, 0x168

    int-to-float v3, v3

    const/4 v4, 0x3

    new-array v4, v4, [F

    aput v3, v4, v1

    const v3, 0x3f0ccccd    # 0.55f

    aput v3, v4, v0

    const v3, 0x3f733333    # 0.95f

    const/4 v5, 0x2

    aput v3, v4, v5

    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p3, :cond_1

    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const p3, -0xd29147

    invoke-virtual {v2, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "?"

    goto :goto_1

    :cond_2
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private paintLanding()V
    .locals 6

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsPaintTabs()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintOnlineTab()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->playAnywayHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LocalGameData;->ready(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DATA_UNAVAILABLE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SELECT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAccountChip()V

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->PLAY_ONLINE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nickname"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u2022  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInHeading:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineStatus:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->firstLine(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->socialHint:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroHeading:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v3, :cond_4

    const-string v3, "SANDBOX"

    goto :goto_1

    :cond_4
    const-string v3, "STORY MODE"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->heroBody:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v3, :cond_5

    const-string v3, "Explore Los Santos freely with a 100% save, full trainer features, and support for custom mods."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_5
    const-string v3, "Play the original campaign, complete missions, and continue your story progress with mods disabled."

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->firstLine(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->socialHint:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v3

    if-eqz v3, :cond_6

    move v1, v2

    :cond_6
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAccountChip()V

    return-void
.end method

.method private paintOnlineTab()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineTab:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const v1, 0x3eb33333    # 0.35f

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineAvailable()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$23;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$23;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private paintTab(Landroid/widget/TextView;Z)V
    .locals 1

    const/4 p0, -0x1

    if-eqz p2, :cond_0

    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_0
    move v0, p0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private passwordDialog()V
    .locals 6

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogForm()Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CURRENT_PASSWORD:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x81

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->NEW_PASSWORD:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->CONFIRM_NEW:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v2

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->CHANGE_PASSWORD:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->PASSWORD_MESSAGE:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->CHANGE:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/LauncherActivity$79;

    invoke-direct {v5, p0, v3, v2, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$79;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v0, v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private static pcDistance(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v1

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method private pickDriver()V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "application/x-zip-compressed"

    const-string v2, "application/octet-stream"

    const-string v3, "application/zip"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x6472

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private playAnyway()V
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LocalGameData;->ready(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chooseGameLocation()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startStory()V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startOnline()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signInPage()V

    return-void
.end method

.method private playParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43960000    # 300.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v1

    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v2, :cond_0

    const/high16 v2, 0x42600000    # 56.0f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x42800000    # 64.0f

    :goto_0
    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_1

    :cond_1
    const/high16 v1, 0x41600000    # 14.0f

    :goto_1
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_1
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v1
.end method

.method private refreshAchievements()V
    .locals 4

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "rockstarId"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-long v1, v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$83;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$83;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-static {p0, v0, v1, v2, v3}, Lcom/thegwchr/fuzzy/Achievements;->sync(Landroid/content/Context;Lcom/thegwchr/fuzzy/GwscClient;JLcom/thegwchr/fuzzy/Achievements$Synced;)V

    return-void
.end method

.method private refreshFriendCount()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$82;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$82;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string p0, "GET"

    const-string v2, "/friends"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private refreshFriends()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$86;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$86;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string p0, "GET"

    const-string v2, "/friends"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private refreshOnline()V
    .locals 5

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshServerInfo()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$62;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$62;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v2, "GET"

    const-string v3, "/me"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/thegwchr/fuzzy/GwscClient;->callWithApproval(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriends()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriendCount()V

    :goto_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshAchievements()V

    return-void
.end method

.method private refreshServerInfo()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineStatus:Landroid/widget/TextView;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CHECKING:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$63;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$63;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string p0, "GET"

    const-string v2, "/info"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private refreshState()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->playButton:Landroid/widget/Button;

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->PLAY:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->playButton:Landroid/widget/Button;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePlayButton:Landroid/widget/Button;

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->PLAY_ONLINE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->onlinePlayButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LocalGameData;->ready(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->debugScriptsSelected()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DEBUG_SCRIPT_MODE:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->GAME_READY:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DATA_NOT_FOUND:[Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gameDir:Ljava/io/File;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->cacheBytes()J

    move-result-wide v2

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SHADER_CACHE:[Ljava/lang/String;

    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    if-lez v5, :cond_2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    long-to-double v2, v2

    const-wide/high16 v6, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f MB"

    invoke-static {v5, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->EMPTY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->commandLineFile:Ljava/io/File;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\s+"

    const-string v4, " "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->COMMAND_LINE_STATUS:[Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->NONE:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_3
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->lastBenchmark()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private removeDriverDialog()V
    .locals 5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->installed(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/VulkanDrivers$Driver;->label()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->REMOVE_DRIVER:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$41;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$41;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private requestAllFilesAccess()V
    .locals 3

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GAME_LOCATION:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->ALL_FILES_NEEDED:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SELECT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$17;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$17;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private requestGameLaunch(Z)V
    .locals 5

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launchTicketPending:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->officialBuildAllowed()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN_FIRST:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :cond_2
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(Z)V

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz p1, :cond_4

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->NO_SERVER:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :cond_4
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->NO_SERVER:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->storyOffline(Ljava/lang/String;)V

    return-void

    :cond_5
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/b;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/a;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iput-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launchTicketPending:Z

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$98;

    invoke-direct {v3, p0, p1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$98;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;)V

    const-string p0, "POST"

    const-string p1, "/game-launch"

    invoke-virtual {v1, p0, p1, v2, v3}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    :catch_0
    :cond_6
    :goto_0
    return-void
.end method

.method private saveSession(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 5

    const-string v0, "profile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "token"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    const-string p1, "email"

    if-eqz p2, :cond_1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_1
    const-string p2, "password"

    invoke-interface {v1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p2, ""

    if-eqz v0, :cond_2

    const-string v3, "nickname"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "rockstarId"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0, v2, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/thegwchr/fuzzy/GwscClient;->setToken(Ljava/lang/String;)V

    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x474748

    const/4 v1, 0x1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3df5c28f    # 0.12f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private static seenText(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 6

    const-string v0, "online"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->ONLINE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "lastSeen"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    div-long/2addr v0, v2

    const-wide/16 v2, 0x3c

    cmp-long p0, v0, v2

    if-gez p0, :cond_2

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SEEN_MIN:[Ljava/lang/String;

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-wide/16 v4, 0x5a0

    cmp-long p0, v0, v4

    if-gez p0, :cond_3

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SEEN_HOURS:[Ljava/lang/String;

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SEEN_DAYS:[Ljava/lang/String;

    div-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->OFFLINE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->NEVER_PLAYED:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private select()V
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LocalGameData;->ready(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chooseGameLocation()V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->playAnyway()V

    return-void
.end method

.method private selectRows(Ljava/util/List;Landroid/widget/TextView;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            ">;",
            "Landroid/widget/TextView;",
            "Ljava/util/Map<",
            "Lcom/thegwchr/fuzzy/GtaFrontend$Row;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$36;

    move-object v3, p0

    move-object v5, p1

    move-object v7, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/thegwchr/fuzzy/LauncherActivity$36;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Ljava/util/List;Ljava/util/Map;Landroid/widget/TextView;)V

    iput-object v2, v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private selectSettings()V
    .locals 0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPage()V

    return-void
.end method

.method private selectTab(Z)V
    .locals 1

    const/4 p1, 0x0

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->onlineAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->explainOnline()V

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsApplyTab(Z)V

    return-void
.end method

.method private serverDialog()V
    .locals 8

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogForm()Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SERVER_HINT:[Ljava/lang/String;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/GwscClient;->defaultHost:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x11

    invoke-direct {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogField(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chosenServer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SELF_SIGNED:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverSelfSigned()Z

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeCheckBox(Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v2

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->WORKAROUNDS:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "workarounds"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeCheckBox(Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v3

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SERVER:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->SERVER_MESSAGE:[Ljava/lang/String;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v7, v6, Lcom/thegwchr/fuzzy/GwscClient;->defaultName:Ljava/lang/String;

    iget-object v6, v6, Lcom/thegwchr/fuzzy/GwscClient;->defaultHost:Ljava/lang/String;

    filled-new-array {v7, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SAVE:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/thegwchr/fuzzy/LauncherActivity$70;

    invoke-direct {v5, p0, v1, v2, v3}, Lcom/thegwchr/fuzzy/LauncherActivity$70;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/EditText;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v4, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->DEFAULT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$69;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$69;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNeutralButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private serverHost()Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chosenServer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GwscClient;->defaultHost:Ljava/lang/String;

    return-object p0

    :cond_0
    return-object v0
.end method

.method private serverName()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chosenServer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GwscClient;->defaultName:Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverHost()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private serverSelfSigned()Z
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-boolean p0, p0, Lcom/thegwchr/fuzzy/GwscClient;->defaultSelfSigned:Z

    const-string v1, "selfSigned"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private sessionEnded(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "token"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "password"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/Achievements;->signedOut(Landroid/content/Context;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->achievementCount:I

    const-string v0, ""

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsDetail:Ljava/lang/String;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GwscClient;->setToken(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->showAccountState()V

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    :cond_0
    return-void
.end method

.method private setFriendsOpen(Z)V
    .locals 2

    iput-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshFriends()V

    :cond_1
    return-void
.end method

.method private settingDescription(Lcom/thegwchr/fuzzy/GtaFrontend$Row;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->driverImportRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne p1, v0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_IMPORT:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->driverRemoveRow:Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    if-ne p1, v0, :cond_1

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_REMOVE_DRIVER:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingKeys:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_2

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p1, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "vulkanDriver"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "quality"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x5

    goto :goto_0

    :sswitch_2
    const-string v0, "vsync"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "fpsTarget"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 p1, 0x3

    goto :goto_0

    :sswitch_4
    const-string v0, "threadPinning2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 p1, 0x2

    goto :goto_0

    :sswitch_5
    const-string v0, "textureQuality"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 p1, 0x1

    goto :goto_0

    :sswitch_6
    const-string v0, "resolution"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 p1, 0x0

    :goto_0
    packed-switch p1, :pswitch_data_0

    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_DRIVER:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_PRESET:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_VSYNC:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_FPS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_PINNING:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_TEXTURES:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    sget-object p0, Lcom/thegwchr/fuzzy/Tr;->DESC_RESOLUTION:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5f5e8754 -> :sswitch_6
        -0x48fe609c -> :sswitch_5
        -0x319fb64d -> :sswitch_4
        -0x21e82826 -> :sswitch_3
        0x6b4f011 -> :sswitch_2
        0x26d0c0ff -> :sswitch_1
        0x31bf0533 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private settingRow(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p3

    if-ge v1, v3, :cond_1

    aget-object v3, p3, v1

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    invoke-direct {v0, p0, p1, p4, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;[Ljava/lang/String;I)V

    new-instance p1, Lcom/thegwchr/fuzzy/LauncherActivity$44;

    invoke-direct {p1, p0, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity$44;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object p1, v0, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p1, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingKeys:Ljava/util/Map;

    invoke-interface {p0, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private settingsArgs(Ljava/lang/String;)Ljava/lang/String;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, ""

    const-string v4, "quality"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v15, "potato"

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    invoke-static {v4, v15}, Lcom/thegwchr/fuzzy/NSGraphicsRestore;->prepare(Ljava/io/File;Z)V

    const-string v4, "resolution"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->defaultResolution()Ljava/lang/String;

    move-result-object v3

    :cond_0
    invoke-direct {v0, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsResolveResolution(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v6, 0x0

    if-nez v4, :cond_1

    const-string v4, "-width"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const-string v4, "-width="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v3, v6

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " -height="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "vsync"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "off"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, " -androidNoVSync"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "fpsTarget"

    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, " -androidFpsTarget="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "60"

    :cond_3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "quality"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "custom"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v7, "-globalLOD"

    if-eqz v15, :cond_5

    const-string v3, " -androidQuality=low -androidGfx=shadows:0;softShadows:0;hiresShadows:0;longShadows:0;reflections:0;ssao:0;fxaa:0;grass:0;particles:0;water:0;postfx:0;motionBlur:0;fog:0;aniso:0;extendedDistance:0;distanceScaling:0;popDensity:0;popVariety:0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, " -globalLOD=0.5"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    :cond_5
    if-eqz v4, :cond_b

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "gfx_lod"

    invoke-interface {v4, v8, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/util/ArrayList;

    sget-object v9, Lcom/thegwchr/fuzzy/LauncherActivity;->CUSTOM_GFX:[Ljava/lang/String;

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->pcDistance(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    sget-object v9, Lcom/thegwchr/fuzzy/LauncherActivity;->PC_DISTANCE_GFX:[Ljava/lang/String;

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_6
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v10, v6

    :cond_7
    :goto_0
    if-ge v10, v9, :cond_9

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ljava/lang/String;

    iget-object v12, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "gfx_"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-lez v13, :cond_8

    const-string v13, ";"

    goto :goto_1

    :cond_8
    move-object v13, v5

    :goto_1
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v11, 0x3a

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_9
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_a

    const-string v8, " -androidGfx="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_a
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, " -globalLOD="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_b
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    const-string v4, " -androidQuality="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ultra"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, " -globalLOD=1.0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    :goto_2
    if-nez v15, :cond_d

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->isLowRamOptimized()Z

    move-result v3

    if-eqz v3, :cond_e

    :cond_d
    const-string v3, "0"

    goto :goto_3

    :cond_e
    iget-object v3, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "textureQuality"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f

    const-string v4, "-textureQuality"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, " -textureQuality="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    iget-object v1, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "threadPinning2"

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "on"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, " -androidNoAffinity"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    invoke-direct {v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->isBankRelease()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v17, "vkDiagNoLocalLights"

    const-string v18, "vkDiagNoAmbientVolumes"

    const-string v7, "vkDiagNoShadowReveal"

    const-string v8, "vkDiagNoDepthBounds"

    const-string v9, "vkDiagNoPassMerge"

    const-string v10, "vkDiagNoRecordMerge"

    const-string v11, "vkDiagNoReplayMerge"

    const-string v12, "vkDiagAllowShadowMerge"

    const-string v13, "vkDiagNoRenderPass"

    const-string v14, "vkDiagExactFramebufferPass"

    const-string v15, "vkDiagEmulateClipDistance"

    const-string v16, "vkDiagFullBarriers"

    filled-new-array/range {v7 .. v18}, [Ljava/lang/String;

    move-result-object v1

    :goto_4
    const/16 v3, 0xc

    if-ge v6, v3, :cond_12

    aget-object v3, v1, v6

    iget-object v4, v0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "1"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const-string v4, " -"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_12
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private settingsPage()V
    .locals 26

    move-object/from16 v1, p0

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    new-array v12, v11, [Landroid/app/Dialog;

    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v2, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    const/4 v14, -0x1

    if-eqz v2, :cond_1

    iget v3, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->backgroundIndex:I

    if-ltz v3, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_1

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v3, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->backgrounds:Ljava/util/List;

    iget v4, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->backgroundIndex:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v3, v4, :cond_0

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v1, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v1, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v4, v3, v5}, Lcom/thegwchr/fuzzy/v;->a(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/w;->a(Landroid/widget/ImageView;Landroid/graphics/RenderEffect;)V

    :cond_0
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x60000000

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v3, 0x42900000    # 72.0f

    const/high16 v4, 0x41c00000    # 24.0f

    if-eqz v2, :cond_2

    move v2, v4

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    invoke-direct {v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v2

    iget-boolean v5, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v6, 0x41400000    # 12.0f

    if-eqz v5, :cond_3

    move v5, v6

    goto :goto_1

    :cond_3
    const/high16 v5, 0x41e00000    # 28.0f

    :goto_1
    invoke-direct {v1, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    iget-boolean v7, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v7, :cond_4

    move v3, v4

    :cond_4
    invoke-direct {v1, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iget-boolean v4, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v7, 0x41900000    # 18.0f

    if-eqz v4, :cond_5

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_2

    :cond_5
    move v4, v7

    :goto_2
    invoke-direct {v1, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v15, v2, v5, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v2, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->online:Z

    if-eqz v2, :cond_6

    const-string v2, "Grand Theft Auto Online"

    goto :goto_3

    :cond_6
    const-string v2, "Grand Theft Auto V"

    :goto_3
    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->title(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-boolean v5, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/high16 v8, 0x40c00000    # 6.0f

    if-eqz v5, :cond_7

    move v6, v8

    :cond_7
    invoke-direct {v1, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-direct {v1, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->TAB_SETTINGS:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41700000    # 15.0f

    const/high16 v0, -0x1000000

    invoke-static {v1, v5, v6, v0, v10}, Lcom/thegwchr/fuzzy/GtaFrontend;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    invoke-direct {v1, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v0, 0x40e00000    # 7.0f

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v0

    invoke-direct {v1, v7}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v8}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v0, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/LayerDrawable;

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    new-instance v7, Landroid/graphics/drawable/ColorDrawable;

    const v8, -0xd38131

    invoke-direct {v7, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    new-array v8, v9, [Landroid/graphics/drawable/Drawable;

    aput-object v6, v8, v10

    aput-object v7, v8, v11

    invoke-direct {v0, v8}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v1, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v11, v6}, Landroid/graphics/drawable/LayerDrawable;->setLayerHeight(II)V

    const/16 v6, 0x30

    invoke-virtual {v0, v11, v6}, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V

    invoke-virtual {v5, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v10, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v7, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    move/from16 v18, v9

    const/high16 v9, 0x40800000    # 4.0f

    if-eqz v7, :cond_8

    const/high16 v7, 0x40000000    # 2.0f

    goto :goto_4

    :cond_8
    move v7, v9

    :goto_4
    invoke-direct {v5, v10, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v15, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->padColumn(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3eae147b    # 0.34f

    invoke-direct {v3, v10, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3f28f5c3    # 0.66f

    invoke-direct {v5, v10, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v1, v9}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->cacheBytes()J

    move-result-wide v8

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u00b7  Android "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SHADER_CACHE:[Ljava/lang/String;

    const-wide/16 v19, 0x0

    cmp-long v19, v8, v19

    if-lez v19, :cond_9

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    long-to-double v8, v8

    const-wide/high16 v20, 0x4130000000000000L    # 1048576.0

    div-double v8, v8, v20

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "%.1f MB"

    invoke-static {v5, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    :cond_9
    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->EMPTY:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_5
    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x67000000

    invoke-virtual {v7, v0}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->padColumn(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/LinearLayout;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v1, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_NOTE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->description(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v8

    iget-boolean v0, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    if-eqz v0, :cond_a

    move/from16 v0, v18

    goto :goto_6

    :cond_a
    const/4 v0, 0x3

    :goto_6
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setMinLines(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v1, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_b

    iget-object v0, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    iget-object v0, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsPanel:Landroid/view/View;

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SECTION_TOOLS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->COMMAND_LINE:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Clear Shader Cache"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->SERVER:[Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v0, v3, v5}, [Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$26;

    invoke-direct {v3, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$26;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    new-instance v5, Lcom/thegwchr/fuzzy/LauncherActivity$27;

    invoke-direct {v5, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$27;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    move/from16 v19, v10

    new-instance v10, Lcom/thegwchr/fuzzy/LauncherActivity$28;

    invoke-direct {v10, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$28;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    move/from16 v20, v11

    const/4 v11, 0x3

    new-array v4, v11, [Ljava/lang/Runnable;

    aput-object v3, v4, v19

    aput-object v5, v4, v20

    aput-object v10, v4, v18

    new-instance v10, Ljava/util/ArrayList;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->settingRows:Ljava/util/List;

    invoke-direct {v10, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move/from16 v3, v19

    :goto_7
    if-ge v3, v11, :cond_c

    new-instance v5, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    aget-object v11, v0, v3

    invoke-direct {v5, v1, v11}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v11, Lcom/thegwchr/fuzzy/LauncherActivity$29;

    invoke-direct {v11, v1, v4, v3}, Lcom/thegwchr/fuzzy/LauncherActivity$29;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;I)V

    invoke-virtual {v5, v11}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v22, v0

    const/4 v0, -0x2

    invoke-direct {v11, v14, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {v1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v22

    const/4 v11, 0x3

    const/4 v14, -0x1

    goto :goto_7

    :cond_c
    invoke-static {v10, v6}, Lcom/thegwchr/fuzzy/NSSettingsOrder;->placeReset(Ljava/util/List;Landroid/widget/LinearLayout;)V

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/NSManualRepair;->rows(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v9, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move/from16 v0, v20

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->RUN_BENCHMARK:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v4, Lcom/thegwchr/fuzzy/LauncherActivity$30;

    invoke-direct {v4, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$30;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v3, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->DESC_RUN:[Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->SECTION_RUNS:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->sectionHeader(Landroid/content/Context;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, v1, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarks:Ljava/io/File;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/BenchmarkResults;->runs(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    new-instance v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v14, Lcom/thegwchr/fuzzy/Tr;->NO_RUNS:[Ljava/lang/String;

    invoke-static {v14}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v4, v1, v14}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    move/from16 v14, v19

    invoke-virtual {v4, v14}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setEnabled(Z)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v4, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d
    const/4 v14, 0x0

    :goto_8
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge v14, v4, :cond_f

    const/16 v4, 0x28

    if-ge v14, v4, :cond_f

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/BenchmarkResults;->read(Ljava/io/File;)Lcom/thegwchr/fuzzy/BenchmarkResults;

    move-result-object v4

    move-object/from16 v21, v3

    new-instance v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-object/from16 v22, v6

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/BenchmarkResults;->when()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v1, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/BenchmarkResults;->averageFps()F

    move-result v6

    move/from16 v23, v6

    iget-object v6, v3, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const/16 v24, 0x0

    cmpl-float v24, v23, v24

    if-ltz v24, :cond_e

    move-object/from16 v24, v7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v23

    move/from16 v25, v14

    filled-new-array/range {v23 .. v23}, [Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v23, v13

    const-string v13, "%.1f fps"

    invoke-static {v7, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    goto :goto_9

    :cond_e
    move-object/from16 v24, v7

    move-object/from16 v23, v13

    move/from16 v25, v14

    const-string v7, "--"

    :goto_9
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$31;

    invoke-direct {v6, v1, v4}, Lcom/thegwchr/fuzzy/LauncherActivity$31;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/BenchmarkResults;)V

    invoke-virtual {v3, v6}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/BenchmarkResults;->details()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v20, 0x1

    add-int/lit8 v14, v25, 0x1

    move-object/from16 v3, v21

    move-object/from16 v6, v22

    move-object/from16 v13, v23

    move-object/from16 v7, v24

    goto :goto_8

    :cond_f
    move-object/from16 v22, v6

    move-object/from16 v24, v7

    move-object/from16 v23, v13

    const/16 v3, 0x8

    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v13, 0x0

    invoke-direct {v1, v10, v8, v13}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectRows(Ljava/util/List;Landroid/widget/TextView;Ljava/util/Map;)V

    invoke-direct {v1, v11, v8, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectRows(Ljava/util/List;Landroid/widget/TextView;Ljava/util/Map;)V

    new-instance v14, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->SETTINGS_ROOT:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v14, v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v4, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BENCHMARK_RUNS:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v14, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->fullWidthRow()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1, v2, v9, v14, v4}, Lcom/thegwchr/fuzzy/NSSavePage;->install(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)[Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-result-object v3

    invoke-static {v1, v9, v8}, Lcom/thegwchr/fuzzy/NSSavePage;->setup(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    array-length v6, v3

    const/4 v0, 0x0

    :goto_a
    if-ge v0, v6, :cond_10

    move-object v7, v2

    aget-object v2, v3, v0

    move/from16 v18, v0

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$32;

    move/from16 v17, v6

    move-object/from16 v16, v7

    move-object/from16 v6, v22

    move-object/from16 v7, v24

    invoke-direct/range {v0 .. v8}, Lcom/thegwchr/fuzzy/LauncherActivity$32;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;[Lcom/thegwchr/fuzzy/GtaFrontend$Row;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;Landroid/widget/TextView;)V

    move-object v1, v0

    move-object v0, v4

    move-object v4, v8

    iput-object v1, v2, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->onSelect:Ljava/lang/Runnable;

    const/4 v1, 0x1

    add-int/lit8 v2, v18, 0x1

    move-object/from16 v1, p0

    move/from16 v6, v17

    move-object v4, v0

    move v0, v2

    move-object/from16 v2, v16

    goto :goto_a

    :cond_10
    move-object/from16 v16, v2

    move-object v4, v8

    const/4 v1, 0x1

    invoke-virtual {v14, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setSelectedRow(Z)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v3, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {v3, v9}, Lcom/thegwchr/fuzzy/NSSavePage;->append(Ljava/util/List;Landroid/widget/LinearLayout;)V

    new-instance v0, Lcom/thegwchr/fuzzy/LauncherActivity$33;

    move-object/from16 v1, p0

    move-object v2, v9

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/LauncherActivity$33;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/GtaFrontend;->onColumnFocus(Landroid/view/View;Ljava/lang/Runnable;)V

    const v0, 0x3f0ccccd    # 0.55f

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-static/range {v16 .. v16}, Lcom/thegwchr/fuzzy/GtaFrontend;->setActiveColumn(Landroid/view/View;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/GtaFrontend;->pillBar(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$34;

    invoke-direct {v3, v1, v12}, Lcom/thegwchr/fuzzy/LauncherActivity$34;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Landroid/app/Dialog;)V

    const-string v4, "B"

    invoke-static {v1, v4, v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->SELECT:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "A"

    invoke-static {v1, v3, v2, v13}, Lcom/thegwchr/fuzzy/GtaFrontend;->pill(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->addPill(Landroid/widget/LinearLayout;Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v1, v3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v15, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v23

    const/high16 v2, -0x1000000

    invoke-static {v1, v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend;->screen(Landroid/app/Activity;Landroid/view/View;I)Landroid/app/Dialog;

    move-result-object v0

    const/16 v19, 0x0

    aput-object v0, v12, v19

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$35;

    invoke-direct {v2, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$35;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    aget-object v0, v12, v19

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showAccountState()V
    .locals 8

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signedOutPanel:Landroid/view/View;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signedInPanel:Landroid/view/View;

    if-eqz v0, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInHeading:Landroid/widget/TextView;

    sget-object v4, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN_TO:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nickname"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->avatarView:Landroid/widget/TextView;

    const/4 v6, 0x1

    invoke-direct {p0, v4, v1, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAvatar(Landroid/widget/TextView;Ljava/lang/String;Z)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nicknameView:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->detailView:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Rockstar ID "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "rockstarId"

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  \u2022  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "email"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    if-eqz v0, :cond_3

    move v2, v3

    :cond_3
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintLanding()V

    return-void
.end method

.method private showBenchmarkResults(Lcom/thegwchr/fuzzy/BenchmarkResults;)V
    .locals 8

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/BenchmarkResults;->averageFps()F

    move-result v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->BENCHMARK_RESULTS:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/BenchmarkResults;->when()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "%.1f fps  \u00b7  %s\n\n"

    invoke-static {v2, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/BenchmarkResults;->details()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->DONE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    const-string p1, "A"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showCrash(Lcom/thegwchr/fuzzy/CrashReport$Found;)V
    .locals 8

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/CrashReport$Found;->lowMemory()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GAME_CLOSED_MEMORY:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->GAME_CRASHED:[Ljava/lang/String;

    :goto_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p1, Lcom/thegwchr/fuzzy/CrashReport$Found;->shared:Landroid/net/Uri;

    if-nez v0, :cond_1

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CRASH_NOT_SAVED:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v3, v0

    goto :goto_3

    :cond_1
    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/CrashReport$Found;->lowMemory()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CRASH_LOW_MEMORY:[Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CRASH_SAVED:[Ljava/lang/String;

    :goto_2
    iget-object v1, p1, Lcom/thegwchr/fuzzy/CrashReport$Found;->sharedName:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :goto_3
    iget-object v0, p1, Lcom/thegwchr/fuzzy/CrashReport$Found;->shared:Landroid/net/Uri;

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    move v0, v4

    goto :goto_4

    :cond_3
    move v0, v1

    :goto_4
    const/4 v5, 0x2

    if-eqz v0, :cond_4

    new-array v6, v5, [Ljava/lang/String;

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->SHARE:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->DONE:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    goto :goto_5

    :cond_4
    new-array v6, v4, [Ljava/lang/String;

    sget-object v7, Lcom/thegwchr/fuzzy/Tr;->DONE:[Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    :goto_5
    const-string v7, "A"

    if-eqz v0, :cond_5

    new-array v5, v5, [Ljava/lang/String;

    aput-object v7, v5, v1

    const-string v1, "B"

    aput-object v1, v5, v4

    :goto_6
    move-object v4, v6

    goto :goto_7

    :cond_5
    new-array v5, v4, [Ljava/lang/String;

    aput-object v7, v5, v1

    goto :goto_6

    :goto_7
    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$4;

    invoke-direct {v6, p0, v0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity$4;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;ZLcom/thegwchr/fuzzy/CrashReport$Found;)V

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showFinishedBenchmark()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "benchmarkStarted"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->gameProcessRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarks:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/BenchmarkResults;->runs(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    const-wide/16 v6, 0x1388

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/BenchmarkResults;->read(Ljava/io/File;)Lcom/thegwchr/fuzzy/BenchmarkResults;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->showBenchmarkResults(Lcom/thegwchr/fuzzy/BenchmarkResults;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showFriendCount(Lorg/json/JSONObject;)V
    .locals 8

    const-string v0, "friends"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "incoming"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "online"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez p1, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    :goto_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsButton:Landroid/widget/Button;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/thegwchr/fuzzy/Tr;->FRIENDS_COUNT:[Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    if-nez v0, :cond_3

    move v7, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    :goto_2
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ""

    if-lez p1, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  +"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_4
    move-object v6, v5

    :goto_3
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u25cf "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez p1, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "   +"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_6
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsDetail:Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintAccountDetail()V

    return-void
.end method

.method private signIn()V
    .locals 6

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->officialBuildAllowed()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "email"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "password"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v4, "client"

    const-string v5, "launcher"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {}, Lcom/thegwchr/fuzzy/b;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/a;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInButton:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->signInButton:Landroid/widget/Button;

    sget-object v3, Lcom/thegwchr/fuzzy/Tr;->SIGNING_IN:[Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v3, Lcom/thegwchr/fuzzy/LauncherActivity$65;

    invoke-direct {v3, p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity$65;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    const-string p0, "POST"

    const-string v0, "/login"

    invoke-virtual {v1, p0, v0, v2, v3}, Lcom/thegwchr/fuzzy/GwscClient;->callWithApproval(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$ApprovalCallback;)V

    :catch_0
    :goto_0
    return-void

    :cond_2
    :goto_1
    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->ENTER_EMAIL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method private signInPage()V
    .locals 7

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialogForm()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->emailField:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->passwordField:Landroid/widget/EditText;

    filled-new-array {v1, v2}, [Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {p0, v5}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN_TO:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setView(Landroid/view/View;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->SIGN_IN:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$25;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$25;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v0

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->CREATE_ACCOUNT:[Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$24;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$24;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNeutralButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->CANCEL:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method private signOut()V
    .locals 5

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$67;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$67;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string v2, "POST"

    const-string v3, "/logout"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->sessionEnded(Ljava/lang/String;)V

    return-void
.end method

.method private signedIn()Z
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "token"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static sizeOf(Ljava/io/File;)J
    .locals 6

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    invoke-static {v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->sizeOf(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method private smallButton(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->makeButton(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAutoSizeTextTypeWithDefaults(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_0

    const p2, -0xd29147

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$92;

    invoke-direct {p2, p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity$92;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42080000    # 34.0f

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p3

    const/4 v1, -0x2

    invoke-direct {p2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinWidth(I)V

    const/high16 p2, 0x42800000    # 64.0f

    invoke-direct {p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setMinimumWidth(I)V

    return-object p1
.end method

.method private social()V
    .locals 1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsOpen:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->setFriendsOpen(Z)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signInPage()V

    return-void
.end method

.method private startChecks()V
    .locals 4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ReleaseCheck;->online(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwscState:I

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->paintLanding()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$22;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$22;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const-string p0, "GET"

    const-string v2, "/info"

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3, v1}, Lcom/thegwchr/fuzzy/GwscClient;->call(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/thegwchr/fuzzy/GwscClient$Callback;)V

    return-void
.end method

.method private startGame(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(ZLjava/lang/String;)V

    return-void
.end method

.method private startGame(ZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private startGame(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 9

    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSAutoGpu;->startIfNeeded(Lcom/thegwchr/fuzzy/LauncherActivity;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "launcher-only"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    :try_start_1
    sget-object v2, Lcom/thegwchr/fuzzy/Tr;->LAUNCHER_ONLY:[Ljava/lang/String;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_13

    .line 5
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_1

    .line 6
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 7
    :catch_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/LocalGameData;->ready(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->chooseGameLocation()V

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 8
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "benchmarkStarted"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_3
    if-eqz p1, :cond_4

    .line 9
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarkRequest:Ljava/io/File;

    const-string v2, "enabled=1\nframe_times=1\niterations=1\npass=-1\n"

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->writeFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 10
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->WRITE_FAILED:[Ljava/lang/String;

    iget-object p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarkRequest:Ljava/io/File;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    .line 11
    :cond_4
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 12
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/content/Intent;)Landroid/content/Intent;

    .line 13
    :cond_5
    iget-boolean v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandbox:Z

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/LaunchProfiles;->setSandbox(Landroid/content/Intent;Z)V

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/LaunchProfiles;->setGameconfigProfile(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsPassAspect(Landroid/content/Intent;)V

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsPassPopulation(Landroid/content/Intent;)V

    const-string v2, "gwscLaunchToken"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    const-string v3, "gwscLaunchEmail"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 14
    const-string v4, ""

    if-eqz p3, :cond_6

    .line 15
    invoke-virtual {v1, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 16
    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "email"

    invoke-interface {p3, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 17
    :cond_6
    const-string p3, " "

    const-string v2, "args"

    if-eqz p2, :cond_9

    .line 18
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 19
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_1

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_8
    :goto_1
    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 20
    :cond_9
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 21
    const-string v3, "play"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_a

    move-object v6, v4

    goto :goto_3

    :cond_a
    if-nez p2, :cond_b

    move-object v6, v4

    goto :goto_2

    :cond_b
    move-object v6, p2

    :goto_2
    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/LauncherActivity;->settingsArgs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 22
    :goto_3
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e

    if-eqz p2, :cond_d

    .line 23
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_4

    :cond_c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_d
    :goto_4
    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 24
    :cond_e
    const-string p2, "vulkanDriver"

    invoke-virtual {v1, p2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 25
    :try_start_5
    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3, p2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/thegwchr/fuzzy/VulkanDrivers;->environment(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_f

    .line 26
    invoke-virtual {v1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/NSAutoGpu;->markIntent(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_5

    :catch_1
    move-exception p1

    goto/16 :goto_8

    .line 27
    :cond_f
    nop
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    :goto_5
    if-nez p3, :cond_10

    .line 28
    invoke-static {p0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->systemHas13(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_10

    .line 29
    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->VULKAN_REQUIRED:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dialog(Ljava/lang/String;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p1

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->VULKAN_OLD_DRIVER:[Ljava/lang/String;

    .line 30
    invoke-static {p0}, Lcom/thegwchr/fuzzy/VulkanDrivers;->systemVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p1

    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->IMPORT_DRIVER:[Ljava/lang/String;

    .line 31
    invoke-static {p2}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lcom/thegwchr/fuzzy/LauncherActivity$95;

    invoke-direct {p3, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$95;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {p1, p2, p3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    .line 32
    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_10
    iget-boolean p2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandbox:Z

    nop

    nop

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object p3

    invoke-static {p0, p3, p2}, Lcom/thegwchr/fuzzy/LaunchProfiles;->prepare(Landroid/app/Activity;Ljava/io/File;Z)Z

    move-result p2

    if-nez p2, :cond_11

    return-void

    :cond_11
    const/high16 p2, 0x24000000

    .line 33
    invoke-virtual {v1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 34
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->stop()V

    .line 35
    new-instance p2, Lcom/thegwchr/fuzzy/LauncherActivity$96;

    invoke-direct {p2, p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity$96;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/content/Intent;)V

    .line 36
    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    if-eqz p3, :cond_18

    if-nez p1, :cond_18

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v3, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_12

    goto/16 :goto_7

    .line 37
    :cond_12
    iget-boolean p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    if-eqz p1, :cond_14

    :cond_13
    return-void

    .line 38
    :cond_14
    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    .line 39
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    const/4 p3, 0x0

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 40
    :cond_15
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 41
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_6

    .line 42
    :cond_16
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    if-lez p1, :cond_17

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez p1, :cond_17

    .line 43
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingPage:Landroid/view/ViewGroup;

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 44
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingPage:Landroid/view/ViewGroup;

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    const/4 p1, 0x2

    .line 45
    new-array p3, p1, [I

    new-array p1, p1, [I

    .line 46
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v1, p3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 47
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 48
    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 49
    iget-object v3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v6, v3, v1

    div-float v7, v4, v2

    .line 50
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 51
    aget v7, p1, v5

    int-to-float v7, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v3, v8

    add-float/2addr v7, v3

    aget v3, p3, v5

    int-to-float v3, v3

    div-float/2addr v1, v8

    add-float/2addr v3, v1

    sub-float/2addr v7, v3

    .line 52
    aget p1, p1, v0

    int-to-float p1, p1

    div-float/2addr v4, v8

    add-float/2addr p1, v4

    aget p3, p3, v0

    int-to-float p3, p3

    div-float/2addr v2, v8

    add-float/2addr p3, v2

    sub-float/2addr p1, p3

    .line 53
    iget-object p3, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v6}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, v7}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1f4

    .line 54
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p3, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x3fcccccd    # 1.6f

    invoke-direct {p3, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 55
    :cond_17
    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/thegwchr/fuzzy/LauncherActivity$97;

    invoke-direct {p3, p0, p2}, Lcom/thegwchr/fuzzy/LauncherActivity$97;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x352

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 56
    :cond_18
    :goto_7
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 57
    :goto_8
    sget-object p2, Lcom/thegwchr/fuzzy/Tr;->DRIVER_IMPORT_FAILED:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method private startOnline()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->requestGameLaunch(Z)V

    return-void
.end method

.method private startSlideshow()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nextBackground:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startStory()V
    .locals 2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsStartSandbox()V

    return-void

    :cond_0
    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->signedIn()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/a;->a(Landroid/content/Context;)Lcom/thegwchr/fuzzy/a;

    move-result-object v0

    iget-boolean v0, v0, Lcom/thegwchr/fuzzy/a;->a:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->requestGameLaunch(Z)V

    return-void

    :cond_2
    :goto_0
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(Z)V

    return-void
.end method

.method private statusParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->compact:Z

    const/4 v2, -0x2

    if-eqz v1, :cond_0

    const/high16 v1, 0x43aa0000    # 340.0f

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    invoke-direct {v0, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private storyOffline(Ljava/lang/String;)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/thegwchr/fuzzy/Tr;->KEEP_OFFLINE:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->serverName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/NSLauncherID;->f([Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object p1, Lcom/thegwchr/fuzzy/Tr;->CONTINUE_OFFLINE:[Ljava/lang/String;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/thegwchr/fuzzy/Tr;->BACK:[Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->t([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v4

    const-string p1, "A"

    const-string v0, "B"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/thegwchr/fuzzy/LauncherActivity$99;

    invoke-direct {v6, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$99;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    const/4 v2, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/thegwchr/fuzzy/GtaFrontend;->warning(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/String;Lcom/thegwchr/fuzzy/GtaFrontend$Choice;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private varargs toolRow([Landroid/widget/Button;)Landroid/widget/LinearLayout;
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v2, v1

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_0

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/thegwchr/fuzzy/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_0
    aget-object v4, p1, v2

    invoke-virtual {v0, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static writeFile(Ljava/io/File;Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p0, 0x1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dispatchMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    add-int/lit16 v0, v0, -0x61

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsCloseModManager()V

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->dispatchKey(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/thegwchr/fuzzy/GtaFrontend;->touched()V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public nsCloseModManager()V
    .locals 4

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->canLeave()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "Please wait until the current mod operation finishes."

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->close()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManagerBack:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingPage:Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManagerBack:Landroid/view/View;

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method nsMoveTab(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSelectSandbox()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectTab(Z)V

    :cond_1
    return-void
.end method

.method public nsOpenModManager()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->gameProcessRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Exit the game to manage Sandbox mods."

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingPage:Landroid/view/ViewGroup;

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    if-ltz v2, :cond_1

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->bottomLine:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p0, v0, v2}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->open(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Lcom/thegwchr/fuzzy/NSLauncherModManager;

    move-result-object v1

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "BACK"

    invoke-static/range {v3 .. v3}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "B"

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/GtaFrontend;->stylePill(Landroid/widget/TextView;Ljava/lang/String;)V

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GtaFrontend;->uiScale(Landroid/content/Context;)F

    move-result v5

    mul-float/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v3, Lcom/thegwchr/fuzzy/NSModBackClick;

    invoke-direct {v3, p0}, Lcom/thegwchr/fuzzy/NSModBackClick;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManagerBack:Landroid/view/View;

    :cond_1
    return-void
.end method

.method public nsPlaySplit(Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSelectSandbox()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectTab(Z)V

    :goto_0
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->select()V

    return-void
.end method

.method public nsResetGraphicsDefaults()V
    .locals 8

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->settingKeys:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_0

    const-string v4, "fpsTarget"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_aniso"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_distanceScaling"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_extendedDistance"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_fog"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_fxaa"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_hiresShadows"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_lod"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_longShadows"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_motionBlur"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_popVariety"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_shadowDistance"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_water"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ns_aspect"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ns_gameconfig_profile"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ns_ped_density"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ns_render_scale"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ns_vehicle_density"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "quality"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "resolution"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "textureQuality"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagAllowShadowMerge"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagEmulateClipDistance"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagExactFramebufferPass"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagFullBarriers"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoAmbientVolumes"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoDepthBounds"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoLocalLights"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoPassMerge"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoRecordMerge"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoRenderPass"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoReplayMerge"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vkDiagNoShadowReveal"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vsync"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "vulkanDriver"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_grass"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_particles"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_popDensity"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_postfx"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_reflections"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_shadows"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_softShadows"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "gfx_ssao"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "low_ram_optimizer"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "threadPinning2"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    if-eqz v4, :cond_4

    check-cast v2, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;

    const/4 v5, 0x0

    const-string v4, "quality"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v5, 0x1

    iget-object v6, v2, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->listener:Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;

    if-eqz v6, :cond_3

    invoke-interface {v6, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow$Listener;->changed(I)V

    goto :goto_1

    :cond_2
    const-string v4, "fpsTarget"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v5, 0x2

    :cond_3
    :goto_1
    invoke-virtual {v2, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$OptionRow;->setIndex(I)V

    :cond_4
    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    :cond_5
    const-string v3, "fpsTarget"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_aniso"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_distanceScaling"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_extendedDistance"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_fog"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_fxaa"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_grass"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_hiresShadows"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_lod"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_longShadows"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_motionBlur"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_particles"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_popDensity"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_popVariety"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_postfx"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_reflections"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_shadowDistance"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_shadows"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_softShadows"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_ssao"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "gfx_water"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "low_ram_optimizer"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_aspect"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_gameconfig_profile"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_ped_density"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_render_scale"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_vehicle_density"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "quality"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "resolution"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "textureQuality"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "threadPinning2"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagAllowShadowMerge"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagEmulateClipDistance"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagExactFramebufferPass"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagFullBarriers"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoAmbientVolumes"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoDepthBounds"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoLocalLights"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoPassMerge"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoRecordMerge"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoRenderPass"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoReplayMerge"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vkDiagNoShadowReveal"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vsync"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "vulkanDriver"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v3, "ns_custom_res"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/NSGraphicsRestore;->requestReset(Ljava/io/File;)V

    const-string v0, "Settings reset to default. Applies on next Play."

    invoke-static/range {v0 .. v0}, Lcom/thegwchr/fuzzy/NSLauncherID;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/thegwchr/fuzzy/NSBanner;->show(Landroid/content/Context;Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public nsResumeAutoLaunch(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method nsSelectSandbox()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandboxSelected:Z

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsApplyTab(Z)V

    return-void
.end method

.method nsStartSandbox()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandbox:Z

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(Z)V

    iput-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsSandbox:Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x7045

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2, p3}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->receiveZip(ILandroid/content/Intent;)V

    :cond_0
    return-void

    :cond_1
    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/NSSaveBackup;->result(Lcom/thegwchr/fuzzy/LauncherActivity;IILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/16 v0, 0x6472

    if-ne p1, v0, :cond_4

    const/4 p1, -0x1

    if-ne p2, p1, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/thegwchr/fuzzy/LauncherActivity$42;

    invoke-direct {p3, p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity$42;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/net/Uri;)V

    const-string p0, "driver-import"

    invoke-direct {p2, p3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_4
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->nsCloseModManager()V

    return-void

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSLauncherID;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSAutoGpu;->normalizeManual(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/UiSounds;->init(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "fromGame"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->gameProcessRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x24000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->user(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    const-string v2, "commandline.txt"

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->commandLineFile:Ljava/io/File;

    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    const-string v2, "benchmark.cfg"

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarkRequest:Ljava/io/File;

    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->userDir:Ljava/io/File;

    const-string v2, "Benchmarks"

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->benchmarks:Ljava/io/File;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    const-string p1, "launcher"

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "password"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    new-instance p1, Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p1, p0}, Lcom/thegwchr/fuzzy/GwscClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->applyServer()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->gwsc:Lcom/thegwchr/fuzzy/GwscClient;

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "token"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/thegwchr/fuzzy/GwscClient;->setToken(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/GtaFrontend;->padFocus(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->hideSystemBars()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "online"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectTab(Z)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->showAccountState()V

    invoke-static {}, Lcom/thegwchr/fuzzy/NSLauncherID;->consumeSettings()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->selectSettings()V

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startOnline()V

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "play"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "args"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    invoke-direct {p0, v1}, Lcom/thegwchr/fuzzy/LauncherActivity;->startGame(Z)V

    :cond_5
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/NSLauncherModManager;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->nsManager:Lcom/thegwchr/fuzzy/NSLauncherModManager;

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->pause()V

    return-void
.end method

.method protected onResume()V
    .locals 7

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    nop

    nop

    nop

    invoke-static {p0}, Lcom/thegwchr/fuzzy/NSFileAccess;->apply(Landroid/content/Context;)V

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iput-boolean v1, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->launching:Z

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingRoot:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleY(F)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingCard:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationY(F)V

    :cond_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->landingChrome:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->friendsPanel:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->hideSystemBars()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->refreshState()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startSlideshow()V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/LauncherMusic;->play(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startChecks()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/thegwchr/fuzzy/LauncherActivity$1;

    invoke-direct {v2, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$1;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "crashed"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v5, 0x3a98

    add-long/2addr v0, v5

    goto :goto_1

    :cond_4
    move-wide v0, v3

    :goto_1
    iput-wide v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashWaitUntil:J

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/thegwchr/fuzzy/LauncherActivity$2;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/LauncherActivity$2;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    iget-wide v5, p0, Lcom/thegwchr/fuzzy/LauncherActivity;->crashWaitUntil:J

    cmp-long p0, v5, v3

    if-eqz p0, :cond_5

    const-wide/16 v2, 0x320

    goto :goto_2

    :cond_5
    const-wide/16 v2, 0x5dc

    :goto_2
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->hideSystemBars()V

    :cond_0
    return-void
.end method
