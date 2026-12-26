.class public Lcom/openiv/gtavloader/NSMenuService;
.super Landroid/app/Service;
.source "NSMenuService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;
    }
.end annotation


# static fields
.field private static final COLOR_ACCENT:I = -0x4fc6

.field private static final COLOR_ACCENT_SOFT:I = -0x3b95

.field private static final COLOR_CHIP:I = -0xdcdcd5

.field private static COLOR_CHIP_ON:I = 0x0

.field private static final COLOR_DANGER:I = -0x81d9da

.field private static final COLOR_DIM:I = -0x919188

.field private static final COLOR_MUTED:I = -0x75756c

.field private static final CUSTOM_VEH_FILE:Ljava/lang/String; = "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/custom_vehicles.txt"

.field private static final KEY_CUSTOM_VEHICLES:Ljava/lang/String; = "custom_vehicles_list"

.field private static NOTIFICATION_ID:I = 0xca

.field private static final PREF_NAME:Ljava/lang/String; = "bhai_trainer"

.field private static final VEH_CATEGORIES:[[Ljava/lang/String;

.field private static final WINDOW_FLAGS:I = 0x328

.field private static volatile nsGameVisible:Z

.field private static nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

.field private static nsSuperEnabled:Z

.field private static nsVehicleEnabled:Z


# instance fields
.field private attached:Z

.field private currentPage:I

.field private currentVehCategory:I

.field private final customVehicles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;",
            ">;"
        }
    .end annotation
.end field

.field private invincible:Z

.field private knob:Landroid/widget/TextView;

.field private knobX:I

.field private knobY:I

.field private log:Landroid/widget/TextView;

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private mEngineOk:Z

.field private mLastPlayerId:I

.field private final main:Landroid/os/Handler;

.field private neverWanted:Z

.field private nsAutoCamOpenPending:Z

.field private nsBridgeLabel:Landroid/widget/TextView;

.field private nsCamPending:Z

.field private nsCamPhotoBusy:Z

.field private nsCamResetQueued:Z

.field private nsCameraHud:Landroid/widget/LinearLayout;

.field private nsCameraRecoveryNeeded:Z

.field private nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

.field private nsHudLast:J

.field private nsPhotoNotice:Landroid/view/View;

.field private nsPhotoNoticeTimer:Ljava/lang/Runnable;

.field private nsPhotoPoll:Ljava/lang/Runnable;

.field private nsR2CachedMode:I

.field private nsR2LastPoll:J

.field private nsR2PageCached:Z

.field private nsRecoveryUi:Z

.field private nsSpeed:Z

.field private nsSpeedLabel:Landroid/widget/TextView;

.field private nsSpeedPending:Z

.field private nsSpeedTick:Ljava/lang/Runnable;

.field private nsWantedEnabled:Z

.field private nsWantedLast:J

.field private nsWantedPoll:Ljava/lang/Runnable;

.field private nsWantedView:Lcom/openiv/gtavloader/NSWantedLight;

.field private open:Z

.field private overlayVisible:Z

.field private page:Landroid/widget/LinearLayout;

.field private pageScroll:Landroid/widget/ScrollView;

.field private panel:Landroid/widget/LinearLayout;

.field private root:Landroid/widget/FrameLayout;

.field private status:Landroid/widget/TextView;

.field private vehContainer:Landroid/widget/LinearLayout;

.field private vehSearchQuery:Ljava/lang/String;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$2um7x_cL7jYTRPGxKgjYXxxQzyw(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$49()V

    return-void
.end method

.method public static synthetic $r8$lambda$3PBsd01bJvF2V4rqE5k3OzJobag(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$33(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4iv0i9Xl7XvIs2tSjE_QqR069Ks(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$37()V

    return-void
.end method

.method public static synthetic $r8$lambda$82VkgV9aQgK_fpZUyJK-N00H9O0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$8()V

    return-void
.end method

.method public static synthetic $r8$lambda$8NgwF1muvaRN5Y-nOpURq6_-6rk(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$8VJu3l4WJQd6thpxTsT2RnQ5-P0(Lcom/openiv/gtavloader/NSMenuService;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$buildPanel$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9yFRhlJKibIhvUrOHptd2kLoPM4(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$AIulOafZBWt8q1CwurBVa8OwOeo(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$9(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$AjX_erWAIcpIooyvL8xEBjZqOMA(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$58(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D4idfZVg-b9EimIfJQ-nfGBHAeM(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$39()V

    return-void
.end method

.method public static synthetic $r8$lambda$DLJGBgVr7U1hChSzuI3joE7BMEs(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$40()V

    return-void
.end method

.method public static synthetic $r8$lambda$EpzkjbTfW0DjCMIro1iPbw8hFvk(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$16(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GYBqDLkqC0YgLjcDOWgc5GJrvdU(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$48()V

    return-void
.end method

.method public static synthetic $r8$lambda$IlsaLLVB3Ag0xdnJjLdQQE4yxHE(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$18()V

    return-void
.end method

.method public static synthetic $r8$lambda$K8clzG2Q9P5OBUnT8JKake0uUMs(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$51()V

    return-void
.end method

.method public static synthetic $r8$lambda$LJwGWw-nbjs_Q-5zTsmNbdSqnrQ(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$6()V

    return-void
.end method

.method public static synthetic $r8$lambda$M6q0k09MFoJZqrthsD98Om9YkjU(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$17()V

    return-void
.end method

.method public static synthetic $r8$lambda$O7kjYd9lkUanV_qQ48x1Jj1fsjE(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$43()V

    return-void
.end method

.method public static synthetic $r8$lambda$Pf925rB2duLbKyOyPlFq-lX0H4s(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$46()V

    return-void
.end method

.method public static synthetic $r8$lambda$QMplU2DrOSAB6WcZ77Ec8d28sBA(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$14(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$SO9hRibX-k7jjSRm4Ni3X4GHqDI(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->lambda$send$64(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$T0ckFiNvE7FGhCZ-yMPo0ZL4eZ8(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$12()V

    return-void
.end method

.method public static synthetic $r8$lambda$TZgbmjneemzOM-Qty746G8SGRm4(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$29(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$UnAzD5iWtbQeEr38WJzkokzjFFc(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$UnPzZjgv4HmjUPryVIjZckY-COE(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$41()V

    return-void
.end method

.method public static synthetic $r8$lambda$WGhmpeBr7XWd9pQROwvd4bDaSz4(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$15(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$WQORNUDAaOyz9RYATgTEmvvohgs(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$WuHUsPW3utL94NcdTN1or5AkEQ0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$28()V

    return-void
.end method

.method public static synthetic $r8$lambda$XnBIyaNIDgmJTdoDq09IPDYEFBM(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$34()V

    return-void
.end method

.method public static synthetic $r8$lambda$XnM0ITlR013fjS2zSIA4WQdh-Ag(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$54()V

    return-void
.end method

.method public static synthetic $r8$lambda$Y0Jen4S2pbiEtDcKsda5F4H0L0g(Lcom/openiv/gtavloader/NSMenuService;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$56(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$YUefl23ZmsJ2Ige-4pc7sUVlwyY(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$23()V

    return-void
.end method

.method public static synthetic $r8$lambda$Yqyx8IyJ3W9UJRXyejMbqfIM8OM(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$24(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z-6OmPfNJhqVlpSAFbEHPgIvDjg(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$62()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZsLP6tN5His0RV_dscEOc3M0sv0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$38()V

    return-void
.end method

.method public static synthetic $r8$lambda$a4cdqHlmhBjiSGiQlN6c1948lpw(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$59(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bS_2pthMETUi3kR4I0M5gfsjNv4(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$53()V

    return-void
.end method

.method public static synthetic $r8$lambda$dDDt2QpJs6J98JzgYzwzBJ2MYws(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$dDU5uFaR0eolOcgOERByJh1Xros(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$buildTabs$2(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$etmMQJYreQVEIk--EjLCKft4MgY(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$31(Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$g882rASjnBwYXsnBh0dsbRc8U0o(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$25()V

    return-void
.end method

.method public static synthetic $r8$lambda$holChPorOqpzZbe6RGfyl_4B7HM(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$13()V

    return-void
.end method

.method public static synthetic $r8$lambda$k2EIXKBLH3Z3AN7T6X-PqCcRlzI(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$47()V

    return-void
.end method

.method public static synthetic $r8$lambda$kAgtXA1RCzbWZ-tHDzP4DrdYbJw(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$32(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kOYGWU46Nm4yEGjmdzhEO7T_yMk(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderCustomVehiclesPage$30(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$lA10EcO4IN2c-5Jvz5KqJLm06YI(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$61(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m7sCXjxgXht8YFzQPUvjKslm9RE(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$36()V

    return-void
.end method

.method public static synthetic $r8$lambda$n_55Xara33tqt6Np20SVZiYNMhY(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 1

    const-string v0, "tp -370.45 -129.90 38.70"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$22(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ogkjkeSynTg6av4DFzhVeUsdY90(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$26(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ooL_Zd7WHRnzelTq8JucZPHAtN0(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->lambda$send$63(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pZ0IRB0mEmCnVLo6JAfJXrUgcsE(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$enableInputFocus$1(Landroid/widget/EditText;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qBVTGBkOaDpl0GRGnYlkUpHoXNs(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->tick()V

    return-void
.end method

.method public static synthetic $r8$lambda$r1puHQV5VCESITTUChf_47Y5DvQ(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$42()V

    return-void
.end method

.method public static synthetic $r8$lambda$rfD7ZQ9KAwAysZg05X4NjEak0HE(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$52()V

    return-void
.end method

.method public static synthetic $r8$lambda$rmmy_w-aDtPdyJf7lUEeFjiBMI0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$50()V

    return-void
.end method

.method public static synthetic $r8$lambda$sT5qpQ-8flsJZfryUiovnh_HC9U(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$57()V

    return-void
.end method

.method public static synthetic $r8$lambda$sc7GLcHhVormvk1j9bo23obyhS0(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$35()V

    return-void
.end method

.method public static synthetic $r8$lambda$snowlightx(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$snowlight()V

    return-void
.end method

.method public static synthetic $r8$lambda$snowx(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$snow()V

    return-void
.end method

.method public static synthetic $r8$lambda$thunderstorm(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$thunder()V

    return-void
.end method

.method public static synthetic $r8$lambda$urK9VOxyVvqEs8kU7UHjYb9AkvA(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$45()V

    return-void
.end method

.method public static synthetic $r8$lambda$vC86qBqk33iK1WEUX3Dk7ocWHBk(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$21(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vmVDeVI1wI4xiZHfERCPC0BrR1o(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pagePlayer$10()V

    return-void
.end method

.method public static synthetic $r8$lambda$vtmtJcAX8On1mSBS5JjoLLEaun0(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$60(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wblizzard(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wblizzard()V

    return-void
.end method

.method public static synthetic $r8$lambda$wclearing(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wclearing()V

    return-void
.end method

.method public static synthetic $r8$lambda$whalloween(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$whalloween()V

    return-void
.end method

.method public static synthetic $r8$lambda$wmseW4DSUgWFfzHipJ7Ged4r8PA(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$27(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wneutral(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wneutral()V

    return-void
.end method

.method public static synthetic $r8$lambda$wovercast(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wovercast()V

    return-void
.end method

.method public static synthetic $r8$lambda$wsmog(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wsmog()V

    return-void
.end method

.method public static synthetic $r8$lambda$wsunny(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageWorld$wsunny()V

    return-void
.end method

.method public static synthetic $r8$lambda$x-_gZosu27x99gXxn7cHmUzI5SU(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$20()V

    return-void
.end method

.method public static synthetic $r8$lambda$xVdQZXkLq1hDIDFGBou4Nr2uoag(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageVehicle$19()V

    return-void
.end method

.method public static synthetic $r8$lambda$y07871fUbB9ky1-eDVusbNr8Rb8(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$pageTeleport$44()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetknobX(Lcom/openiv/gtavloader/NSMenuService;)I
    .locals 0

    iget p0, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetknobY(Lcom/openiv/gtavloader/NSMenuService;)I
    .locals 0

    iget p0, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlp(Lcom/openiv/gtavloader/NSMenuService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputknobX(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputknobY(Lcom/openiv/gtavloader/NSMenuService;I)V
    .locals 0

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvehSearchQuery(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/openiv/gtavloader/NSMenuService;F)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrenderVehicleBody(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msend(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msink(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggle(Lcom/openiv/gtavloader/NSMenuService;)V
    .locals 0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->toggle()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 26

    .line 65
    const/16 v0, 0x10

    new-array v1, v0, [[Ljava/lang/String;

    const/16 v2, 0x28

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u0421\u0423\u041f\u0415\u0420"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "Adder:adder"

    aput-object v5, v2, v4

    const/4 v5, 0x2

    const-string v6, "Autarch:autarch"

    aput-object v6, v2, v5

    const/4 v6, 0x3

    const-string v7, "Bullet:bullet"

    aput-object v7, v2, v6

    const/4 v7, 0x4

    const-string v8, "Champion:champion"

    aput-object v8, v2, v7

    const/4 v8, 0x5

    const-string v9, "Cheetah:cheetah"

    aput-object v9, v2, v8

    const/4 v9, 0x6

    const-string v10, "Deveste Eight:deveste"

    aput-object v10, v2, v9

    const/4 v10, 0x7

    const-string v11, "Emerus:emerus"

    aput-object v11, v2, v10

    const/16 v11, 0x8

    const-string v12, "Entity XF:entityxf"

    aput-object v12, v2, v11

    const/16 v12, 0x9

    const-string v13, "Entity XXR:entity2"

    aput-object v13, v2, v12

    const/16 v13, 0xa

    const-string v14, "FMJ:fmj"

    aput-object v14, v2, v13

    const/16 v14, 0xb

    const-string v15, "GP1:gp1"

    aput-object v15, v2, v14

    const/16 v15, 0xc

    const-string v16, "Ignus:ignus"

    aput-object v16, v2, v15

    const/16 v15, 0xd

    const-string v17, "Infernus:infernus"

    aput-object v17, v2, v15

    const/16 v17, 0xe

    const-string v18, "Itali GTB:italigtb"

    aput-object v18, v2, v17

    const/16 v18, 0xf

    const-string v19, "Itali GTB Custom:italigtb2"

    aput-object v19, v2, v18

    const-string v19, "Krieger:krieger"

    aput-object v19, v2, v0

    const/16 v19, 0x11

    const-string v20, "LM87:lm87"

    aput-object v20, v2, v19

    const/16 v0, 0x12

    const-string v21, "Nero:nero"

    aput-object v21, v2, v0

    const/16 v21, 0x13

    const-string v22, "Nero Custom:nero2"

    aput-object v22, v2, v21

    const/16 v22, 0x14

    const-string v23, "Osiris:osiris"

    aput-object v23, v2, v22

    const/16 v0, 0x15

    const-string v24, "Penetrator:penetrator"

    aput-object v24, v2, v0

    const-string v24, "Progen GP1:gp1"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Reaper:reaper"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "S80RR:s80"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "SC1:sc1"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "T20:t20"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Tempesta:tempesta"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "Tezeract:tezeract"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    const-string v24, "Thrax:thrax"

    const/16 v25, 0x1d

    aput-object v24, v2, v25

    const-string v24, "Tigon:tigon"

    const/16 v25, 0x1e

    aput-object v24, v2, v25

    const-string v24, "Torero XO:torero2"

    const/16 v25, 0x1f

    aput-object v24, v2, v25

    const-string v24, "Turismo R:turismor"

    const/16 v25, 0x20

    aput-object v24, v2, v25

    const-string v24, "Tyrant:tyrant"

    const/16 v25, 0x21

    aput-object v24, v2, v25

    const-string v24, "Vacca:vacca"

    const/16 v25, 0x22

    aput-object v24, v2, v25

    const-string v24, "Vagner:vagner"

    const/16 v25, 0x23

    aput-object v24, v2, v25

    const-string v24, "Visione:visione"

    const/16 v25, 0x24

    aput-object v24, v2, v25

    const-string v24, "XA-21:xa21"

    const/16 v25, 0x25

    aput-object v24, v2, v25

    const-string v24, "Zentorno:zentorno"

    const/16 v25, 0x26

    aput-object v24, v2, v25

    const-string v24, "Zorrusso:zorrusso"

    const/16 v25, 0x27

    aput-object v24, v2, v25

    aput-object v2, v1, v3

    const/16 v2, 0x31

    new-array v2, v2, [Ljava/lang/String;

    const-string v24, "\u0421\u041f\u041e\u0420\u0422"

    aput-object v24, v2, v3

    const-string v24, "9F:ninef"

    aput-object v24, v2, v4

    const-string v24, "9F Cabrio:ninef2"

    aput-object v24, v2, v5

    const-string v24, "Alpha:alpha"

    aput-object v24, v2, v6

    const-string v24, "Banshee:banshee"

    aput-object v24, v2, v7

    const-string v24, "Banshee 900R:banshee2"

    aput-object v24, v2, v8

    const-string v24, "Bestia GTS:bestiagts"

    aput-object v24, v2, v9

    const-string v24, "Calico GTF:calico"

    aput-object v24, v2, v10

    const-string v24, "Carbonizzare:carbonizzare"

    aput-object v24, v2, v11

    const-string v24, "Comet:comet2"

    aput-object v24, v2, v12

    const-string v24, "Comet Retro:comet3"

    aput-object v24, v2, v13

    const-string v24, "Comet S2:comet6"

    aput-object v24, v2, v14

    const-string v24, "Comet SR:comet4"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "Coquette:coquette"

    aput-object v24, v2, v15

    const-string v24, "Cypher:cypher"

    aput-object v24, v2, v17

    const-string v24, "Drafter:drafter"

    aput-object v24, v2, v18

    const-string v24, "Elegy Retro:elegy"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Elegy RH8:elegy2"

    aput-object v24, v2, v19

    const-string v24, "Feltzer:feltzer2"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Futo:futo"

    aput-object v24, v2, v21

    const-string v24, "Futo GTX:futo2"

    aput-object v24, v2, v22

    const-string v24, "Growler:growler"

    aput-object v24, v2, v0

    const-string v24, "Itali GTO:italigto"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Jester:jester"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "Jester Classic:jester3"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "Jester RR:jester4"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "Jugular:jugular"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Khamelion:khamelion"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "Kuruma:kuruma"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    const-string v24, "Kuruma (Armored):kuruma2"

    const/16 v25, 0x1d

    aput-object v24, v2, v25

    const-string v24, "Lynx:lynx"

    const/16 v25, 0x1e

    aput-object v24, v2, v25

    const-string v24, "Massacro:massacro"

    const/16 v25, 0x1f

    aput-object v24, v2, v25

    const-string v24, "Neon:neon"

    const/16 v25, 0x20

    aput-object v24, v2, v25

    const-string v24, "Paragon R:paragon"

    const/16 v25, 0x21

    aput-object v24, v2, v25

    const-string v24, "Paragon R (Armored):paragon2"

    const/16 v25, 0x22

    aput-object v24, v2, v25

    const-string v24, "Pariah:pariah"

    const/16 v25, 0x23

    aput-object v24, v2, v25

    const-string v24, "Penumbra:penumbra"

    const/16 v25, 0x24

    aput-object v24, v2, v25

    const-string v24, "Penumbra FF:penumbra2"

    const/16 v25, 0x25

    aput-object v24, v2, v25

    const-string v24, "Raiden:raiden"

    const/16 v25, 0x26

    aput-object v24, v2, v25

    const-string v24, "Rapid GT:rapidgt"

    const/16 v25, 0x27

    aput-object v24, v2, v25

    const-string v24, "Schafter V12:schafter3"

    const/16 v25, 0x28

    aput-object v24, v2, v25

    const-string v24, "Seven-70:seven70"

    const/16 v25, 0x29

    aput-object v24, v2, v25

    const-string v24, "Specter:specter"

    const/16 v25, 0x2a

    aput-object v24, v2, v25

    const-string v24, "Specter Custom:specter2"

    const/16 v25, 0x2b

    aput-object v24, v2, v25

    const-string v24, "Sultan:sultan"

    const/16 v25, 0x2c

    aput-object v24, v2, v25

    const-string v24, "Sultan RS:sultanrs"

    const/16 v25, 0x2d

    aput-object v24, v2, v25

    const-string v24, "Surano:surano"

    const/16 v25, 0x2e

    aput-object v24, v2, v25

    const-string v24, "Vectre:vectre"

    const/16 v25, 0x2f

    aput-object v24, v2, v25

    const-string v24, "ZR350:zr350"

    const/16 v25, 0x30

    aput-object v24, v2, v25

    aput-object v2, v1, v4

    const/16 v2, 0x26

    new-array v2, v2, [Ljava/lang/String;

    const-string v24, "\u041a\u041b\u0410\u0421\u0421\u0418\u041a\u0410"

    aput-object v24, v2, v3

    const-string v24, "190z:z190"

    aput-object v24, v2, v4

    const-string v24, "Broadway:broadway"

    aput-object v24, v2, v5

    const-string v24, "Casco:casco"

    aput-object v24, v2, v6

    const-string v24, "Cheetah Classic:cheetah2"

    aput-object v24, v2, v7

    const-string v24, "Coquette BlackFin:coquette3"

    aput-object v24, v2, v8

    const-string v24, "Coquette Classic:coquette2"

    aput-object v24, v2, v9

    const-string v24, "Dynasty:dynasty"

    aput-object v24, v2, v10

    const-string v24, "Fagaloa:fagaloa"

    aput-object v24, v2, v11

    const-string v24, "GT500:gt500"

    aput-object v24, v2, v12

    const-string v24, "Hermes:hermes"

    aput-object v24, v2, v13

    const-string v24, "Hustler:hustler"

    aput-object v24, v2, v14

    const-string v24, "Infernus Classic:infernus2"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "JB 700:jb700"

    aput-object v24, v2, v15

    const-string v24, "JB 700W:jb7002"

    aput-object v24, v2, v17

    const-string v24, "Mamba:mamba"

    aput-object v24, v2, v18

    const-string v24, "Manana:manana"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Michelli GT:michelli"

    aput-object v24, v2, v19

    const-string v24, "Monroe:monroe"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Nebula Turbo:nebula"

    aput-object v24, v2, v21

    const-string v24, "Peyote:peyote"

    aput-object v24, v2, v22

    const-string v24, "Peyote Gasser:peyote2"

    aput-object v24, v2, v0

    const-string v24, "Pigalle:pigalle"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Retinue:retinue"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "Retinue Mk II:retinue2"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "Roosevelt:btype"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "Roosevelt Valor:btype3"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Savestra:savestra"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "Stinger:stinger"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    const-string v24, "Stinger GT:stingergt"

    const/16 v25, 0x1d

    aput-object v24, v2, v25

    const-string v24, "Stirling GT:feltzer3"

    const/16 v25, 0x1e

    aput-object v24, v2, v25

    const-string v24, "Swinger:swinger"

    const/16 v25, 0x1f

    aput-object v24, v2, v25

    const-string v24, "Torero:torero"

    const/16 v25, 0x20

    aput-object v24, v2, v25

    const-string v24, "Tornado:tornado"

    const/16 v25, 0x21

    aput-object v24, v2, v25

    const-string v24, "Turismo Classic:turismo2"

    const/16 v25, 0x22

    aput-object v24, v2, v25

    const-string v24, "Viseris:viseris"

    const/16 v25, 0x23

    aput-object v24, v2, v25

    const-string v24, "Z-Type:ztype"

    const/16 v25, 0x24

    aput-object v24, v2, v25

    const-string v24, "Zion Classic:zion3"

    const/16 v25, 0x25

    aput-object v24, v2, v25

    aput-object v2, v1, v5

    const/16 v2, 0x27

    new-array v2, v2, [Ljava/lang/String;

    const-string v24, "\u041c\u0410\u0421\u041b"

    aput-object v24, v2, v3

    const-string v24, "Beater Dukes:dukes3"

    aput-object v24, v2, v4

    const-string v24, "Blade:blade"

    aput-object v24, v2, v5

    const-string v24, "Buccaneer:buccaneer"

    aput-object v24, v2, v6

    const-string v24, "Buccaneer Custom:buccaneer2"

    aput-object v24, v2, v7

    const-string v24, "Buffalo:buffalo"

    aput-object v24, v2, v8

    const-string v24, "Buffalo S:buffalo2"

    aput-object v24, v2, v9

    const-string v24, "Buffalo STX:buffalo4"

    aput-object v24, v2, v10

    const-string v24, "Clique:clique"

    aput-object v24, v2, v11

    const-string v24, "Deviant:deviant"

    aput-object v24, v2, v12

    const-string v24, "Dominator:dominator"

    aput-object v24, v2, v13

    const-string v24, "Dominator ASP:dominator7"

    aput-object v24, v2, v14

    const-string v24, "Dominator GTT:dominator8"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "Dominator GTX:dominator3"

    aput-object v24, v2, v15

    const-string v24, "Drift Tampa:tampa2"

    aput-object v24, v2, v17

    const-string v24, "Dukes:dukes"

    aput-object v24, v2, v18

    const-string v24, "Ellie:ellie"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Faction:faction"

    aput-object v24, v2, v19

    const-string v24, "Faction Donk:faction3"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Gauntlet:gauntlet"

    aput-object v24, v2, v21

    const-string v24, "Gauntlet Classic:gauntlet3"

    aput-object v24, v2, v22

    const-string v24, "Gauntlet Hellfire:gauntlet4"

    aput-object v24, v2, v0

    const-string v24, "Impaler:impaler"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Phoenix:phoenix"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "Picador:picador"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "Ruiner:ruiner"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "Ruiner 2000:ruiner2"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Sabre Custom:sabregt2"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "Sabre Turbo:sabregt"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    const-string v24, "Slamvan:slamvan"

    const/16 v25, 0x1d

    aput-object v24, v2, v25

    const-string v24, "Slamvan Custom:slamvan2"

    const/16 v25, 0x1e

    aput-object v24, v2, v25

    const-string v24, "Stallion:stallion"

    const/16 v25, 0x1f

    aput-object v24, v2, v25

    const-string v24, "Tampa:tampa"

    const/16 v25, 0x20

    aput-object v24, v2, v25

    const-string v24, "Tulip:tulip"

    const/16 v25, 0x21

    aput-object v24, v2, v25

    const-string v24, "Vamos:vamos"

    const/16 v25, 0x22

    aput-object v24, v2, v25

    const-string v24, "Vigero:vigero"

    const/16 v25, 0x23

    aput-object v24, v2, v25

    const-string v24, "Vigero ZX:vigero2"

    const/16 v25, 0x24

    aput-object v24, v2, v25

    const-string v24, "Weaponized Tampa:tampa3"

    const/16 v25, 0x25

    aput-object v24, v2, v25

    const-string v24, "Yosemite:yosemite"

    const/16 v25, 0x26

    aput-object v24, v2, v25

    aput-object v2, v1, v6

    new-array v2, v15, [Ljava/lang/String;

    const-string v24, "\u041a\u0423\u041f\u0415"

    aput-object v24, v2, v3

    const-string v24, "Cognoscenti Cabrio:cogcabrio"

    aput-object v24, v2, v4

    const-string v24, "Exemplar:exemplar"

    aput-object v24, v2, v5

    const-string v24, "F620:f620"

    aput-object v24, v2, v6

    const-string v24, "Felon:felon"

    aput-object v24, v2, v7

    const-string v24, "Felon GT:felon2"

    aput-object v24, v2, v8

    const-string v24, "Oracle:oracle"

    aput-object v24, v2, v9

    const-string v24, "Oracle XS:oracle2"

    aput-object v24, v2, v10

    const-string v24, "Previon:previon"

    aput-object v24, v2, v11

    const-string v24, "Windsor:windsor"

    aput-object v24, v2, v12

    const-string v24, "Windsor Drop:windsor2"

    aput-object v24, v2, v13

    const-string v24, "Zion:zion"

    aput-object v24, v2, v14

    const-string v24, "Zion Cabrio:zion2"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    aput-object v2, v1, v7

    new-array v2, v0, [Ljava/lang/String;

    const-string v24, "\u0421\u0415\u0414\u0410\u041d\u042b"

    aput-object v24, v2, v3

    const-string v24, "Asea:asea"

    aput-object v24, v2, v4

    const-string v24, "Asterope:asterope"

    aput-object v24, v2, v5

    const-string v24, "Cinquemila:cinquemila"

    aput-object v24, v2, v6

    const-string v24, "Cognoscenti:cognoscenti"

    aput-object v24, v2, v7

    const-string v24, "Cognoscenti 55:cog55"

    aput-object v24, v2, v8

    const-string v24, "Deity:deity"

    aput-object v24, v2, v9

    const-string v24, "Fugitive:fugitive"

    aput-object v24, v2, v10

    const-string v24, "Greenwood:greenwood"

    aput-object v24, v2, v11

    const-string v24, "Intruder:intruder"

    aput-object v24, v2, v12

    const-string v24, "Premier:premier"

    aput-object v24, v2, v13

    const-string v24, "Primo:primo"

    aput-object v24, v2, v14

    const-string v24, "Primo Custom:primo2"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "Regina:regina"

    aput-object v24, v2, v15

    const-string v24, "Rhinehart:rhinehart"

    aput-object v24, v2, v17

    const-string v24, "Schafter:schafter2"

    aput-object v24, v2, v18

    const-string v24, "Stanier:stanier"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Super Diamond:superd"

    aput-object v24, v2, v19

    const-string v24, "Tailgater:tailgater"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Tailgater S:tailgater2"

    aput-object v24, v2, v21

    const-string v24, "Washington:washington"

    aput-object v24, v2, v22

    aput-object v2, v1, v8

    const/16 v2, 0x1e

    new-array v2, v2, [Ljava/lang/String;

    const-string v24, "\u0412\u041d\u0415\u0414\u041e\u0420\u041e\u0416\u041d\u0418\u041a\u0418"

    aput-object v24, v2, v3

    const-string v24, "Bifta:bifta"

    aput-object v24, v2, v4

    const-string v24, "Blazer:blazer"

    aput-object v24, v2, v5

    const-string v24, "Blazer Aqua:blazer5"

    aput-object v24, v2, v6

    const-string v24, "Bodhi:bodhi2"

    aput-object v24, v2, v7

    const-string v24, "Brawler:brawler"

    aput-object v24, v2, v8

    const-string v24, "Caracara 4x4:caracara2"

    aput-object v24, v2, v9

    const-string v24, "Desert Raid:trophytruck2"

    aput-object v24, v2, v10

    const-string v24, "Draugur:draugur"

    aput-object v24, v2, v11

    const-string v24, "Dubsta:dubsta"

    aput-object v24, v2, v12

    const-string v24, "Dubsta 6x6:dubsta3"

    aput-object v24, v2, v13

    const-string v24, "Everon:everon"

    aput-object v24, v2, v14

    const-string v24, "Freecrawler:freecrawler"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "Hellion:hellion"

    aput-object v24, v2, v15

    const-string v24, "Insurgent:insurgent"

    aput-object v24, v2, v17

    const-string v24, "Insurgent Pick-Up:insurgent2"

    aput-object v24, v2, v18

    const-string v24, "Kalahari:kalahari"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Kamacho:kamacho"

    aput-object v24, v2, v19

    const-string v24, "Marshall:marshall"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Monster Truck:monster"

    aput-object v24, v2, v21

    const-string v24, "Outlaw:outlaw"

    aput-object v24, v2, v22

    const-string v24, "Rancher XL:rancherxl"

    aput-object v24, v2, v0

    const-string v24, "Rebel:rebel"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Riata:riata"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "Rusty Rebel:rebel2"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "Sandking SWB:sandking2"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "Sandking XL:sandking"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Trophy Truck:trophytruck"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "Vagrant:vagrant"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    const-string v24, "Winky:winky"

    const/16 v25, 0x1d

    aput-object v24, v2, v25

    aput-object v2, v1, v9

    const/16 v2, 0x1d

    new-array v2, v2, [Ljava/lang/String;

    const-string v24, "\u041a\u0420\u041e\u0421\u0421\u041e\u0412\u0415\u0420\u042b"

    aput-object v24, v2, v3

    const-string v24, "Astron:astron"

    aput-object v24, v2, v4

    const-string v24, "Astron Custom:astron2"

    aput-object v24, v2, v5

    const-string v24, "Baller:baller"

    aput-object v24, v2, v6

    const-string v24, "Baller II:baller2"

    aput-object v24, v2, v7

    const-string v24, "Baller LE:baller3"

    aput-object v24, v2, v8

    const-string v24, "Baller ST:baller7"

    aput-object v24, v2, v9

    const-string v24, "Cavalcade:cavalcade"

    aput-object v24, v2, v10

    const-string v24, "Cavalcade FXT:cavalcade2"

    aput-object v24, v2, v11

    const-string v24, "FQ 2:fq2"

    aput-object v24, v2, v12

    const-string v24, "Granger:granger"

    aput-object v24, v2, v13

    const-string v24, "Granger 3600LX:granger2"

    aput-object v24, v2, v14

    const-string v24, "Gresley:gresley"

    const/16 v16, 0xc

    aput-object v24, v2, v16

    const-string v24, "Habanero:habanero"

    aput-object v24, v2, v15

    const-string v24, "Huntley S:huntley"

    aput-object v24, v2, v17

    const-string v24, "Jubilee:jubilee"

    aput-object v24, v2, v18

    const-string v24, "Landstalker:landstalker"

    const/16 v20, 0x10

    aput-object v24, v2, v20

    const-string v24, "Landstalker XL:landstalker2"

    aput-object v24, v2, v19

    const-string v24, "Novak:novak"

    const/16 v23, 0x12

    aput-object v24, v2, v23

    const-string v24, "Patriot:patriot"

    aput-object v24, v2, v21

    const-string v24, "Patriot Mil-Spec:patriot3"

    aput-object v24, v2, v22

    const-string v24, "Radius:radi"

    aput-object v24, v2, v0

    const-string v24, "Rebla GTS:rebla"

    const/16 v25, 0x16

    aput-object v24, v2, v25

    const-string v24, "Rocoto:rocoto"

    const/16 v25, 0x17

    aput-object v24, v2, v25

    const-string v24, "Seminole:seminole"

    const/16 v25, 0x18

    aput-object v24, v2, v25

    const-string v24, "Seminole Frontier:seminole2"

    const/16 v25, 0x19

    aput-object v24, v2, v25

    const-string v24, "Serrano:serrano"

    const/16 v25, 0x1a

    aput-object v24, v2, v25

    const-string v24, "Toros:toros"

    const/16 v25, 0x1b

    aput-object v24, v2, v25

    const-string v24, "XLS:xls"

    const/16 v25, 0x1c

    aput-object v24, v2, v25

    aput-object v2, v1, v10

    const/16 v2, 0x10

    new-array v0, v2, [Ljava/lang/String;

    const-string v2, "\u041a\u041e\u041c\u041f\u0410\u041a\u0422\u042b"

    aput-object v2, v0, v3

    const-string v2, "Asbo:asbo"

    aput-object v2, v0, v4

    const-string v2, "Blista:blista"

    aput-object v2, v0, v5

    const-string v2, "Blista Compact:blista2"

    aput-object v2, v0, v6

    const-string v2, "Blista Kanjo:kanjo"

    aput-object v2, v0, v7

    const-string v2, "Brioso 300:brioso2"

    aput-object v2, v0, v8

    const-string v2, "Brioso R/A:brioso"

    aput-object v2, v0, v9

    const-string v2, "Club:club"

    aput-object v2, v0, v10

    const-string v2, "Dilettante:dilettante"

    aput-object v2, v0, v11

    const-string v2, "Issi:issi2"

    aput-object v2, v0, v12

    const-string v2, "Issi Classic:issi3"

    aput-object v2, v0, v13

    const-string v2, "Issi Sport:issi7"

    aput-object v2, v0, v14

    const-string v2, "Panto:panto"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Prairie:prairie"

    aput-object v2, v0, v15

    const-string v2, "Rhapsody:rhapsody"

    aput-object v2, v0, v17

    const-string v2, "Weevil:weevil"

    aput-object v2, v0, v18

    aput-object v0, v1, v11

    const/16 v0, 0x28

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u041c\u041e\u0422\u041e"

    aput-object v2, v0, v3

    const-string v2, "Akuma:akuma"

    aput-object v2, v0, v4

    const-string v2, "Avarus:avarus"

    aput-object v2, v0, v5

    const-string v2, "Bati 801:bati"

    aput-object v2, v0, v6

    const-string v2, "Bati 801RR:bati2"

    aput-object v2, v0, v7

    const-string v2, "BMX:bmx"

    aput-object v2, v0, v8

    const-string v2, "Carbon RS:carbonrs"

    aput-object v2, v0, v9

    const-string v2, "Chimera:chimera"

    aput-object v2, v0, v10

    const-string v2, "Cruiser:cruiser"

    aput-object v2, v0, v11

    const-string v2, "Deathbike:deathbike"

    aput-object v2, v0, v12

    const-string v2, "Defiler:defiler"

    aput-object v2, v0, v13

    const-string v2, "Diablous:diablous"

    aput-object v2, v0, v14

    const-string v2, "Diablous Custom:diablous2"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Double T:double"

    aput-object v2, v0, v15

    const-string v2, "Faggio:faggio"

    aput-object v2, v0, v17

    const-string v2, "Faggio Mod:faggio3"

    aput-object v2, v0, v18

    const-string v2, "Faggio Sport:faggio2"

    const/16 v20, 0x10

    aput-object v2, v0, v20

    const-string v2, "FCR 1000:fcr"

    aput-object v2, v0, v19

    const-string v2, "FCR 1000 Custom:fcr2"

    const/16 v23, 0x12

    aput-object v2, v0, v23

    const-string v2, "Gargoyle:gargoyle"

    aput-object v2, v0, v21

    const-string v2, "Hakuchou:hakuchou"

    aput-object v2, v0, v22

    const-string v2, "Hakuchou Drag:hakuchou2"

    const/16 v24, 0x15

    aput-object v2, v0, v24

    const-string v2, "Hexer:hexer"

    const/16 v25, 0x16

    aput-object v2, v0, v25

    const-string v2, "Innovation:innovation"

    const/16 v25, 0x17

    aput-object v2, v0, v25

    const-string v2, "Nemesis:nemesis"

    const/16 v25, 0x18

    aput-object v2, v0, v25

    const-string v2, "Nightblade:nightblade"

    const/16 v25, 0x19

    aput-object v2, v0, v25

    const-string v2, "Oppressor:oppressor"

    const/16 v25, 0x1a

    aput-object v2, v0, v25

    const-string v2, "Oppressor Mk II:oppressor2"

    const/16 v25, 0x1b

    aput-object v2, v0, v25

    const-string v2, "PCJ-600:pcj"

    const/16 v25, 0x1c

    aput-object v2, v0, v25

    const-string v2, "Reever:reever"

    const/16 v25, 0x1d

    aput-object v2, v0, v25

    const-string v2, "Ruffian:ruffian"

    const/16 v25, 0x1e

    aput-object v2, v0, v25

    const-string v2, "Sanchez:sanchez"

    const/16 v25, 0x1f

    aput-object v2, v0, v25

    const-string v2, "Sanchez (Livery):sanchez2"

    const/16 v25, 0x20

    aput-object v2, v0, v25

    const-string v2, "Scorcher:scorcher"

    const/16 v25, 0x21

    aput-object v2, v0, v25

    const-string v2, "Shinobi:shinobi"

    const/16 v25, 0x22

    aput-object v2, v0, v25

    const-string v2, "Shotaro:shotaro"

    const/16 v25, 0x23

    aput-object v2, v0, v25

    const-string v2, "Vader:vader"

    const/16 v25, 0x24

    aput-object v2, v0, v25

    const-string v2, "Vortex:vortex"

    const/16 v25, 0x25

    aput-object v2, v0, v25

    const-string v2, "Zombie Bobber:zombiea"

    const/16 v25, 0x26

    aput-object v2, v0, v25

    const-string v2, "Zombie Chopper:zombieb"

    const/16 v25, 0x27

    aput-object v2, v0, v25

    aput-object v0, v1, v12

    const/16 v0, 0x18

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0412\u0415\u0420\u0422\u041e\u041b\u0401\u0422\u042b"

    aput-object v2, v0, v3

    const-string v2, "Akula:akula"

    aput-object v2, v0, v4

    const-string v2, "Annihilator:annihilator"

    aput-object v2, v0, v5

    const-string v2, "Annihilator Stealth:annihilator2"

    aput-object v2, v0, v6

    const-string v2, "Buzzard:buzzard"

    aput-object v2, v0, v7

    const-string v2, "Buzzard Attack:buzzard2"

    aput-object v2, v0, v8

    const-string v2, "Cargobob:cargobob"

    aput-object v2, v0, v9

    const-string v2, "Cargobob Jetsam:cargobob2"

    aput-object v2, v0, v10

    const-string v2, "Conada:conada"

    aput-object v2, v0, v11

    const-string v2, "Frogger:frogger"

    aput-object v2, v0, v12

    const-string v2, "Havok:havok"

    aput-object v2, v0, v13

    const-string v2, "Hunter:hunter"

    aput-object v2, v0, v14

    const-string v2, "Maverick:maverick"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Police Maverick:polmav"

    aput-object v2, v0, v15

    const-string v2, "Savage:savage"

    aput-object v2, v0, v17

    const-string v2, "Sea Sparrow:seasparrow"

    aput-object v2, v0, v18

    const-string v2, "Skylift:skylift"

    const/16 v20, 0x10

    aput-object v2, v0, v20

    const-string v2, "SuperVolito:supervolito"

    aput-object v2, v0, v19

    const-string v2, "SuperVolito Carbon:supervolito2"

    const/16 v23, 0x12

    aput-object v2, v0, v23

    const-string v2, "Swift:swift"

    aput-object v2, v0, v21

    const-string v2, "Swift Deluxe:swift2"

    aput-object v2, v0, v22

    const-string v2, "Valkyrie:valkyrie"

    const/16 v24, 0x15

    aput-object v2, v0, v24

    const-string v2, "Valkyrie MOD.0:valkyrie2"

    const/16 v25, 0x16

    aput-object v2, v0, v25

    const-string v2, "Volatus:volatus"

    const/16 v25, 0x17

    aput-object v2, v0, v25

    aput-object v0, v1, v13

    const/16 v0, 0x1f

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0421\u0410\u041c\u041e\u041b\u0401\u0422\u042b"

    aput-object v2, v0, v3

    const-string v2, "Alkonost:alkonost"

    aput-object v2, v0, v4

    const-string v2, "Avenger:avenger"

    aput-object v2, v0, v5

    const-string v2, "B-11 Strikeforce:strikeforce"

    aput-object v2, v0, v6

    const-string v2, "Besra:besra"

    aput-object v2, v0, v7

    const-string v2, "Blimp:blimp"

    aput-object v2, v0, v8

    const-string v2, "Blimp 2:blimp2"

    aput-object v2, v0, v9

    const-string v2, "Bombushka:bombushka"

    aput-object v2, v0, v10

    const-string v2, "Cargo Plane:cargoplane"

    aput-object v2, v0, v11

    const-string v2, "Cuban 800:cuban800"

    aput-object v2, v0, v12

    const-string v2, "Duster:duster"

    aput-object v2, v0, v13

    const-string v2, "Hydra:hydra"

    aput-object v2, v0, v14

    const-string v2, "Jet:jet"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Lazer:lazer"

    aput-object v2, v0, v15

    const-string v2, "Luxor:luxor"

    aput-object v2, v0, v17

    const-string v2, "Luxor Deluxe:luxor2"

    aput-object v2, v0, v18

    const-string v2, "Mallard:stunt"

    const/16 v20, 0x10

    aput-object v2, v0, v20

    const-string v2, "Mammatus:mammatus"

    aput-object v2, v0, v19

    const-string v2, "Miljet:miljet"

    const/16 v23, 0x12

    aput-object v2, v0, v23

    const-string v2, "Molotok:molotok"

    aput-object v2, v0, v21

    const-string v2, "Nokota:nokota"

    aput-object v2, v0, v22

    const-string v2, "Pyro:pyro"

    const/16 v24, 0x15

    aput-object v2, v0, v24

    const-string v2, "Rogue:rogue"

    const/16 v25, 0x16

    aput-object v2, v0, v25

    const-string v2, "Seabreeze:seabreeze"

    const/16 v25, 0x17

    aput-object v2, v0, v25

    const-string v2, "Shamal:shamal"

    const/16 v25, 0x18

    aput-object v2, v0, v25

    const-string v2, "Starling:starling"

    const/16 v25, 0x19

    aput-object v2, v0, v25

    const-string v2, "Titan:titan"

    const/16 v25, 0x1a

    aput-object v2, v0, v25

    const-string v2, "Velum:velum"

    const/16 v25, 0x1b

    aput-object v2, v0, v25

    const-string v2, "Velum (5-seater):velum2"

    const/16 v25, 0x1c

    aput-object v2, v0, v25

    const-string v2, "Vestra:vestra"

    const/16 v25, 0x1d

    aput-object v2, v0, v25

    const-string v2, "Volatol:volatol"

    const/16 v25, 0x1e

    aput-object v2, v0, v25

    aput-object v0, v1, v14

    const/16 v0, 0x19

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0412\u041e\u0415\u041d\u041d\u042b\u0415"

    aput-object v2, v0, v3

    const-string v2, "APC (Armored Carrier):apc"

    aput-object v2, v0, v4

    const-string v2, "Barracks:barracks"

    aput-object v2, v0, v5

    const-string v2, "Barracks Semi:barracks2"

    aput-object v2, v0, v6

    const-string v2, "Chernobog:chernobog"

    aput-object v2, v0, v7

    const-string v2, "Crusader:crusader"

    aput-object v2, v0, v8

    const-string v2, "Deluxo:deluxo"

    aput-object v2, v0, v9

    const-string v2, "Half-track:halftrack"

    aput-object v2, v0, v10

    const-string v2, "Menacer:menacer"

    aput-object v2, v0, v11

    const-string v2, "RC Bandito:rcbandito"

    aput-object v2, v0, v12

    const-string v2, "RC Tank:minitank"

    aput-object v2, v0, v13

    const-string v2, "Rhino (Tank):rhino"

    aput-object v2, v0, v14

    const-string v2, "Scarab:scarab"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Scramjet:scramjet"

    aput-object v2, v0, v15

    const-string v2, "Squaddie:squaddie"

    aput-object v2, v0, v17

    const-string v2, "Stromberg:stromberg"

    aput-object v2, v0, v18

    const-string v2, "Technical:technical"

    const/16 v20, 0x10

    aput-object v2, v0, v20

    const-string v2, "Technical Aqua:technical3"

    aput-object v2, v0, v19

    const-string v2, "Technical Custom:technical2"

    const/16 v23, 0x12

    aput-object v2, v0, v23

    const-string v2, "Thruster (Jetpack):thruster"

    aput-object v2, v0, v21

    const-string v2, "TM-02 Khanjali:khanjali"

    aput-object v2, v0, v22

    const-string v2, "Toreador:toreador"

    const/16 v24, 0x15

    aput-object v2, v0, v24

    const-string v2, "Vetir:vetir"

    const/16 v25, 0x16

    aput-object v2, v0, v25

    const-string v2, "Vigilante:vigilante"

    const/16 v25, 0x17

    aput-object v2, v0, v25

    const-string v2, "Winky:winky"

    const/16 v25, 0x18

    aput-object v2, v0, v25

    const/16 v2, 0xc

    aput-object v0, v1, v2

    const/16 v0, 0x16

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0421\u041b\u0423\u0416\u0415\u0411\u041d\u042b\u0415"

    aput-object v2, v0, v3

    const-string v2, "Ambulance:ambulance"

    aput-object v2, v0, v4

    const-string v2, "Bus:bus"

    aput-object v2, v0, v5

    const-string v2, "Festival Bus:pbus2"

    aput-object v2, v0, v6

    const-string v2, "FIB Buffalo:fbi"

    aput-object v2, v0, v7

    const-string v2, "FIB SUV:fbi2"

    aput-object v2, v0, v8

    const-string v2, "Fire Truck:firetruk"

    aput-object v2, v0, v9

    const-string v2, "Garbage Truck:trash"

    aput-object v2, v0, v10

    const-string v2, "Garbage Truck 2:trash2"

    aput-object v2, v0, v11

    const-string v2, "Police (Bike):policeb"

    aput-object v2, v0, v12

    const-string v2, "Police (Buffalo):police2"

    aput-object v2, v0, v13

    const-string v2, "Police (Interceptor):police3"

    aput-object v2, v0, v14

    const-string v2, "Police (Riot):riot"

    const/16 v16, 0xc

    aput-object v2, v0, v16

    const-string v2, "Police (Sedan):police"

    aput-object v2, v0, v15

    const-string v2, "Police (Unmarked):police4"

    aput-object v2, v0, v17

    const-string v2, "Police (Van):policet"

    aput-object v2, v0, v18

    const-string v2, "Prison Bus:pbus"

    const/16 v20, 0x10

    aput-object v2, v0, v20

    const-string v2, "Sheriff (Cruiser):sheriff"

    aput-object v2, v0, v19

    const-string v2, "Sheriff (SUV):sheriff2"

    const/16 v14, 0x12

    aput-object v2, v0, v14

    const-string v2, "Taxi:taxi"

    aput-object v2, v0, v21

    const-string v2, "Tow Truck:towtruck"

    aput-object v2, v0, v22

    const-string v2, "Tow Truck 2:towtruck2"

    const/16 v23, 0x15

    aput-object v2, v0, v23

    aput-object v0, v1, v15

    new-array v0, v14, [Ljava/lang/String;

    const-string v2, "\u041b\u041e\u0414\u041a\u0418"

    aput-object v2, v0, v3

    const-string v2, "Avisa:avisa"

    aput-object v2, v0, v4

    const-string v2, "Dinghy (Inflatable):dinghy"

    aput-object v2, v0, v5

    const-string v2, "Dinghy 4-seat:dinghy2"

    aput-object v2, v0, v6

    const-string v2, "Dinghy Special:dinghy5"

    aput-object v2, v0, v7

    const-string v2, "Jetmax:jetmax"

    aput-object v2, v0, v8

    const-string v2, "Kraken:submersible2"

    aput-object v2, v0, v9

    const-string v2, "Longfin:longfin"

    aput-object v2, v0, v10

    const-string v2, "Marquis (Yacht):marquis"

    aput-object v2, v0, v11

    const-string v2, "Patrol Boat:patrolboat"

    aput-object v2, v0, v12

    const-string v2, "Seashark (Jet Ski):seashark"

    aput-object v2, v0, v13

    const-string v2, "Speeder:speeder"

    const/16 v14, 0xb

    aput-object v2, v0, v14

    const-string v2, "Squalo:squalo"

    const/16 v14, 0xc

    aput-object v2, v0, v14

    const-string v2, "Submersible (Mini-sub):submersible"

    aput-object v2, v0, v15

    const-string v2, "Suntrap:suntrap"

    aput-object v2, v0, v17

    const-string v2, "Toro:toro"

    aput-object v2, v0, v18

    const-string v2, "Tropic:tropic"

    const/16 v14, 0x10

    aput-object v2, v0, v14

    const-string v2, "Tug (Tugboat):tug"

    aput-object v2, v0, v19

    aput-object v0, v1, v17

    const/16 v0, 0x1c

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u0413\u0420\u0423\u0417\u041e\u0412\u042b\u0415"

    aput-object v2, v0, v3

    const-string v2, "Benson:benson"

    aput-object v2, v0, v4

    const-string v2, "Biff:biff"

    aput-object v2, v0, v5

    const-string v2, "Bulldozer:bulldozer"

    aput-object v2, v0, v6

    const-string v2, "Burrito:burrito3"

    aput-object v2, v0, v7

    const-string v2, "Dump (Quarry Truck):dump"

    aput-object v2, v0, v8

    const-string v2, "Flatbed:flatbed"

    aput-object v2, v0, v9

    const-string v2, "Gang Burrito:gburrito2"

    aput-object v2, v0, v10

    const-string v2, "Hauler:hauler"

    aput-object v2, v0, v11

    const-string v2, "Hauler Custom:hauler2"

    aput-object v2, v0, v12

    const-string v2, "Mixer (Cement Mixer):mixer"

    aput-object v2, v0, v13

    const-string v2, "Moonbeam:moonbeam"

    const/16 v3, 0xb

    aput-object v2, v0, v3

    const-string v2, "Moonbeam Custom:moonbeam2"

    const/16 v3, 0xc

    aput-object v2, v0, v3

    const-string v2, "Mule:mule"

    aput-object v2, v0, v15

    const-string v2, "Mule Custom:mule4"

    aput-object v2, v0, v17

    const-string v2, "Packer:packer"

    aput-object v2, v0, v18

    const-string v2, "Phantom:phantom"

    const/16 v3, 0x10

    aput-object v2, v0, v3

    const-string v2, "Phantom Custom:phantom3"

    aput-object v2, v0, v19

    const-string v2, "Phantom Wedge:phantom2"

    const/16 v3, 0x12

    aput-object v2, v0, v3

    const-string v2, "Pounder:pounder"

    aput-object v2, v0, v21

    const-string v2, "Pounder Custom:pounder2"

    aput-object v2, v0, v22

    const-string v2, "Rumpo:rumpo"

    const/16 v3, 0x15

    aput-object v2, v0, v3

    const-string v2, "Rumpo Custom:rumpo3"

    const/16 v3, 0x16

    aput-object v2, v0, v3

    const-string v2, "Speedo:speedo"

    const/16 v3, 0x17

    aput-object v2, v0, v3

    const-string v2, "Speedo Custom:speedo4"

    const/16 v3, 0x18

    aput-object v2, v0, v3

    const-string v2, "Surfer:surfer"

    const/16 v3, 0x19

    aput-object v2, v0, v3

    const-string v2, "Youga:youga"

    const/16 v3, 0x1a

    aput-object v2, v0, v3

    const-string v2, "Youga Classic:youga2"

    const/16 v3, 0x1b

    aput-object v2, v0, v3

    aput-object v0, v1, v18

    sput-object v1, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 85
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    .line 100
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    .line 101
    const/4 v1, -0x1

    iput v1, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I

    .line 106
    iput v1, p0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    .line 107
    const-string v1, ""

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    .line 109
    iput v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    .line 125
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    .line 456
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->overlayVisible:Z

    return-void
.end method

.method private addStorySafeIndicator(Landroid/widget/LinearLayout;)V
    .locals 4

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->getStorySafeState()I

    move-result v3

    if-ne v3, v2, :cond_0

    const v2, -0x7d186b

    const-string v3, "Story Safe configuration verified"

    goto :goto_0

    :cond_0
    if-nez v3, :cond_1

    const v2, -0xb15b01

    const-string v3, "Sandbox"

    goto :goto_0

    :cond_1
    const v2, -0xa5a5a6

    const-string v3, "Story Safe configuration unverified"

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildPanel()Landroid/widget/LinearLayout;
    .locals 12

    .line 326
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 327
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 328
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 330
    const/high16 v3, 0x41400000    # 12.0f

    const v5, -0xcff4f5

    const v6, 0x3f1eb852    # 0.62f

    invoke-static {p0, v3, v5, v6}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v3

    invoke-static {v0}, Lcom/openiv/gtavloader/ui/NSRedStyle;->panel(Landroid/view/View;)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 337
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 338
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 339
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsHeaderLogo(Landroid/widget/LinearLayout;)V

    .line 341
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 342
    const-string v7, "NGASAL STUDIO TRAINER <small>V.2.5 L</small>"

    invoke-static {v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 343
    const v7, -0xb0901

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 344
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 345
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 346
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v5, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->addStorySafeIndicator(Landroid/widget/LinearLayout;)V

    invoke-static {p0, v3, v0}, Lcom/openiv/gtavloader/ui/NSPanelTheme;->attach(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 348
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 349
    const-string v7, "  \u2715  "

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    const v7, -0xb0901

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 351
    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 353
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {p0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v11

    invoke-direct {p0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    invoke-direct {p0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v10

    invoke-virtual {v6, v9, v11, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda1;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 356
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->buildTabs()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 358
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    .line 359
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    const v6, -0x470b0901

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 360
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 361
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    const-string v7, "engine: waiting\u2026"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    .line 365
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 366
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->pageScroll:Landroid/widget/ScrollView;

    .line 367
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->pageScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 368
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->pageScroll:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->pageScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x42700000    # 60.0f

    invoke-direct {p0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    invoke-direct {v8, v7, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    .line 375
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    .line 376
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 377
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 378
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    const-string v2, "ready"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v3, 0x15

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    return-object v0
.end method

.method private buildTabs()Landroid/widget/LinearLayout;
    .locals 5

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "PLAYER"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v1, "SKIN"

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v1, "VEHICLE"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v1, "WORLD"

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v1, "TELEPORT"

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    const-string v1, "SETTINGS"

    const/4 v2, 0x5

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    return-object v0
.end method

.method private buildWindow()V
    .locals 9

    .line 262
    const-string v0, "NS_DEBUG"

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 264
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    const/high16 v3, 0x42a00000    # 80.0f

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    move v1, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    .line 265
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    iput v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    .line 267
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    .line 268
    const/high16 v8, 0x42480000    # 50.0f

    invoke-direct {p0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    .line 269
    invoke-direct {p0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    const/16 v6, 0x338

    const/4 v7, -0x3

    const/16 v5, 0x3ea

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 273
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const v2, 0x800033

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 274
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 275
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 276
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const-string v2, "NSMenu"

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 278
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    .line 279
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 281
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->makeKnob()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    .line 282
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 283
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 284
    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    .line 287
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    nop

    .line 289
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 291
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->installTouch()V

    .line 296
    :try_start_0
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v3, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    .line 298
    const-string v1, "wm.addView succeeded! attached=true"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    goto :goto_0

    .line 299
    :catchall_0
    move-exception v1

    .line 300
    iput-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    .line 301
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "wm.addView FAILED: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    :goto_0
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_0

    .line 305
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    .line 307
    :cond_0
    return-void
.end method

.method private checkVisibilityAndStateAsync()V
    .locals 5

    sget-boolean v4, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/openiv/gtavloader/Bridge;->nsR2Idle()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsR2LastPoll:J

    sub-long v2, v0, v2

    const-wide/16 v0, 0x3e8

    cmp-long v4, v2, v0

    if-ltz v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsR2LastPoll:J

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$62()V

    :cond_0
    return-void
.end method

.method private chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 12

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0xb0901

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v5, 0x11

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-direct {v4, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v4, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    invoke-direct {v4, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    invoke-direct {v4, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v4, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, -0x1

    if-ne v6, v2, :cond_0

    const v1, 0x3de147ae    # 0.11f

    :cond_0
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5, v6, v1}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v5

    invoke-static {v0, v6}, Lcom/openiv/gtavloader/ui/NSRedStyle;->chip(Landroid/widget/TextView;I)V

    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda17;

    invoke-direct {v5, v7}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda17;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private closePanel()V
    .locals 3

    .line 516
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    .line 517
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    .line 518
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 519
    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->overlayVisible:Z

    if-eqz v1, :cond_0

    .line 520
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 522
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 525
    :goto_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x42480000    # 50.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 526
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 527
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 528
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 529
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    .line 530
    return-void
.end method

.method private createNotification()V
    .locals 4

    .line 245
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "bhai"

    const-string v2, "Trainer overlay"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 247
    const-string v2, "notification"

    invoke-virtual {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 248
    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 250
    :cond_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 251
    const-string v1, "Trainer overlay active"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 252
    const-string v1, "Tap the floating button in-game to open the menu"

    const-string v2, "Tap the floating button in-game to open the menu"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 253
    const v1, 0x1080042

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 254
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 256
    const/16 v1, 0xca

    invoke-virtual {p0, v1, v0}, Lcom/openiv/gtavloader/NSMenuService;->startForeground(ILandroid/app/Notification;)V

    .line 257
    return-void
.end method

.method private customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Lcom/openiv/gtavloader/NSCustomAction;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/NSCustomAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const/4 v1, -0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method private customToggle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Lcom/openiv/gtavloader/NSCustomAction;

    invoke-direct {v0, p0, p2}, Lcom/openiv/gtavloader/NSCustomAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const/4 v1, -0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/openiv/gtavloader/NSCustomToggle;

    invoke-direct {v1, p0, p2, p3}, Lcom/openiv/gtavloader/NSCustomToggle;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public static detachGameWindow()V
    .locals 3

    sget-object v0, Lcom/openiv/gtavloader/NSMenuService;->nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStop()V

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsHideCameraHud()V

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    iget-boolean v1, v0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    :try_start_0
    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    :cond_0
    return-void
.end method

.method private disableInputFocus(Landroid/view/View;)V
    .locals 3

    .line 446
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 447
    :cond_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 448
    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 449
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 451
    :cond_1
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 452
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    .line 453
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    .line 454
    :cond_2
    return-void

    .line 446
    :cond_3
    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1151
    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private enableInputFocus(Landroid/widget/EditText;)V
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 434
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x9

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 435
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    .line 436
    new-instance v0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda18;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    .line 443
    return-void

    .line 433
    :cond_1
    :goto_0
    return-void
.end method

.method private getCategoryName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 729
    invoke-static {}, Lcom/openiv/gtavloader/L10n;->isSlavic()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 730
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "\u041a\u041b\u0410\u0421\u0421\u0418\u041a\u0410"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "\u0421\u0415\u0414\u0410\u041d\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "\u0421\u0423\u041f\u0415\u0420"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "\u0421\u041f\u041e\u0420\u0422"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "\u041b\u041e\u0414\u041a\u0418"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "\u041a\u041e\u041c\u041f\u0410\u041a\u0422\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_6
    const-string v0, "\u0421\u0410\u041c\u041e\u041b\u0415\u0422\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_7
    const-string v0, "\u0412\u0415\u0420\u0422\u041e\u041b\u0415\u0422\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_8
    const-string v0, "\u041c\u0410\u0421\u041b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_9
    const-string v0, "\u041a\u0423\u041f\u0415"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_a
    const-string v0, "\u041c\u041e\u0422\u041e\u0426\u0418\u041a\u041b\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_b
    const-string v0, "\u0412\u041d\u0415\u0414\u041e\u0420\u041e\u0416\u041d\u0418\u041a\u0418"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_c
    const-string v0, "\u0413\u0420\u0423\u0417\u041e\u0412\u042b\u0415"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_d
    const-string v0, "\u0421\u041b\u0423\u0416\u0415\u0411\u041d\u042b\u0415"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_e
    const-string v0, "\u0412\u041e\u0415\u041d\u041d\u042b\u0415"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xb

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 746
    const-string v0, "\u041a\u0420\u041e\u0421\u0421\u041e\u0412\u0415\u0420\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "CROSSOVERS"

    return-object p1

    :cond_2
    const-string v0, "\u0412\u0415\u0420\u0422\u041e\u041b\u0401\u0422\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "HELICOPTERS"

    return-object p1

    :cond_3
    const-string v0, "\u0421\u0410\u041c\u041e\u041b\u0401\u0422\u042b"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "PLANES"

    return-object p1

    :cond_4
    return-object p1

    .line 745
    :pswitch_0
    const-string p1, "INDUSTRIAL"

    return-object p1

    .line 744
    :pswitch_1
    const-string p1, "BOATS"

    return-object p1

    .line 743
    :pswitch_2
    const-string p1, "SERVICE"

    return-object p1

    .line 742
    :pswitch_3
    const-string p1, "MILITARY"

    return-object p1

    .line 741
    :pswitch_4
    const-string p1, "PLANES"

    return-object p1

    .line 740
    :pswitch_5
    const-string p1, "HELICOPTERS"

    return-object p1

    .line 739
    :pswitch_6
    const-string p1, "MOTORCYCLES"

    return-object p1

    .line 738
    :pswitch_7
    const-string p1, "COMPACTS"

    return-object p1

    .line 737
    :pswitch_8
    const-string p1, "SUVS"

    return-object p1

    .line 736
    :pswitch_9
    const-string p1, "COUPES"

    return-object p1

    .line 735
    :pswitch_a
    const-string p1, "SEDANS"

    return-object p1

    .line 734
    :pswitch_b
    const-string p1, "MUSCLE"

    return-object p1

    .line 733
    :pswitch_c
    const-string p1, "CLASSICS"

    return-object p1

    .line 732
    :pswitch_d
    const-string p1, "SPORTS"

    return-object p1

    .line 731
    :pswitch_e
    const-string p1, "SUPER"

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6cda604d -> :sswitch_e
        -0x4f3b1fc2 -> :sswitch_d
        -0x45349d01 -> :sswitch_c
        -0x3e788dc3 -> :sswitch_b
        -0x233a8966 -> :sswitch_a
        0x1ed58df -> :sswitch_9
        0x1edfa8e -> :sswitch_8
        0x7c607dc -> :sswitch_7
        0xf278874 -> :sswitch_6
        0x1c9fb61a -> :sswitch_5
        0x3bc9700f -> :sswitch_4
        0x3c1e97c2 -> :sswitch_3
        0x3c206ba8 -> :sswitch_2
        0x4722b13e -> :sswitch_1
        0x6996bd9f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private initDefaultCustomVehicles()V
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private installTouch()V
    .locals 3

    .line 385
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    .line 387
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    new-instance v2, Lcom/openiv/gtavloader/NSMenuService$1;

    invoke-direct {v2, p0, v0}, Lcom/openiv/gtavloader/NSMenuService$1;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 430
    return-void
.end method

.method private synthetic lambda$buildPanel$0(Landroid/view/View;)V
    .locals 0

    .line 354
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->toggle()V

    return-void
.end method

.method private synthetic lambda$buildTabs$2(I)V
    .locals 0

    .line 552
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$56(Z)V
    .locals 0

    .line 1170
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->setOverlayVisible(Z)V

    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$57()V
    .locals 1

    .line 1174
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    .line 1175
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->refresh()V

    .line 1176
    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$58(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedReply(Ljava/lang/String;)V

    .line 1186
    if-eqz p1, :cond_0

    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1187
    :goto_0
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    .line 1188
    if-eqz v0, :cond_2

    .line 1189
    const-string v0, "id="

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 1190
    if-ltz v0, :cond_2

    .line 1191
    const/16 v1, 0x20

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 1192
    if-le v1, v0, :cond_1

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1194
    :goto_1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1195
    :catchall_0
    move-exception p1

    :goto_2
    nop

    .line 1198
    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->refresh()V

    .line 1199
    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$59(Ljava/lang/String;)V
    .locals 2

    .line 1185
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda26;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$60(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedReply(Ljava/lang/String;)V

    .line 1206
    if-eqz p1, :cond_0

    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1207
    :goto_0
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    .line 1208
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->setOverlayVisible(Z)V

    .line 1209
    if-eqz v0, :cond_2

    .line 1210
    const-string v0, "id="

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 1211
    if-ltz v0, :cond_2

    .line 1212
    const/16 v1, 0x20

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 1213
    if-le v1, v0, :cond_1

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1215
    :goto_1
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1216
    :catchall_0
    move-exception p1

    :goto_2
    nop

    .line 1219
    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->refresh()V

    .line 1220
    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$61(Ljava/lang/String;)V
    .locals 2

    .line 1205
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda16;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$checkVisibilityAndStateAsync$62()V
    .locals 2

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_0

    const-string v0, "player"

    new-instance v1, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda38;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/Bridge;->send(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$chip$55(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1136
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic lambda$enableInputFocus$1(Landroid/widget/EditText;)V
    .locals 2

    .line 437
    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 438
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 439
    if-eqz v0, :cond_0

    .line 440
    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 442
    :cond_0
    return-void
.end method

.method private synthetic lambda$pagePlayer$10()V
    .locals 1

    .line 633
    const-string v0, "giveweapons small"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$11()V
    .locals 1

    .line 634
    const-string v0, "giveweapons heavy"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$12()V
    .locals 1

    .line 636
    const-string v0, "giveweapons ammo"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$13()V
    .locals 1

    .line 637
    const-string v0, "giveweapons all"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$3()V
    .locals 1

    .line 583
    const-string v0, "heal"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$4()V
    .locals 1

    .line 584
    const-string v0, "armour"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$5()V
    .locals 1

    const-string v0, "Skylift:skylift"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pagePlayer$6()V
    .locals 2

    .line 596
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->invincible:Z

    .line 597
    const-string v1, "invincible 0"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    .line 598
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    .line 599
    return-void
.end method

.method private synthetic lambda$pagePlayer$7()V
    .locals 3

    .line 606
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    .line 607
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    if-eqz v0, :cond_0

    const-string v0, "1"

    goto :goto_0

    :cond_0
    const-string v0, "0"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "neverwanted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    .line 608
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    .line 609
    return-void
.end method

.method private synthetic lambda$pagePlayer$8()V
    .locals 1

    .line 611
    const-string v0, "wanted 0"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    .line 612
    return-void
.end method

.method private synthetic lambda$pagePlayer$9(I)V
    .locals 3

    .line 618
    const/4 v0, 0x0

    if-lez p1, :cond_0

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    if-eqz v1, :cond_0

    .line 619
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    .line 621
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wanted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    .line 622
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    .line 623
    return-void
.end method

.method private synthetic lambda$pageTeleport$43()V
    .locals 1

    const-string v0, "tpalias airport"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$44()V
    .locals 1

    const-string v0, "tpalias pier"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$45()V
    .locals 1

    const-string v0, "tpalias chilliad"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$46()V
    .locals 1

    const-string v0, "tpalias lighthouse"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$47()V
    .locals 1

    const-string v0, "tpalias tower"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$48()V
    .locals 1

    const-string v0, "tpalias island"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$49()V
    .locals 1

    const-string v0, "tpalias city"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$50()V
    .locals 1

    const-string v0, "tpalias garage"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$51()V
    .locals 1

    .line 1101
    const-string v0, "tpwaypoint"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$52()V
    .locals 1

    .line 1102
    const-string v0, "ground"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$53()V
    .locals 1

    .line 1104
    const-string v0, "savepos"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageTeleport$54()V
    .locals 1

    .line 1105
    const-string v0, "loadpos"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageVehicle$14(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 669
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    .line 670
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->enableInputFocus(Landroid/widget/EditText;)V

    .line 672
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$pageVehicle$15(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 7

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_0

    const/16 v2, 0x25

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/4 v0, 0x1

    return v0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "veh "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    const/4 v1, 0x1

    return v1

    :cond_1
    const/4 v1, 0x0

    return v1

    nop

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    :array_0
    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x4et
        0x2et
        0x20t
        0x43t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x73t
        0x70t
        0x61t
        0x77t
        0x6et
        0x20t
        0x64t
        0x69t
        0x73t
        0x61t
        0x62t
        0x6ct
        0x65t
        0x64t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$pageVehicle$16(Landroid/widget/EditText;)V
    .locals 9

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_0

    const/16 v2, 0x25

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    :cond_1
    return-void

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    :array_0
    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x4et
        0x2et
        0x20t
        0x43t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x73t
        0x70t
        0x61t
        0x77t
        0x6et
        0x20t
        0x64t
        0x69t
        0x73t
        0x61t
        0x62t
        0x6ct
        0x65t
        0x64t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$pageVehicle$17()V
    .locals 1

    .line 721
    const-string v0, "vehfix"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageVehicle$18()V
    .locals 1

    .line 722
    const-string v0, "vehupright"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageVehicle$19()V
    .locals 1

    .line 724
    const-string v0, "vehdelete"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageVehicle$20()V
    .locals 1

    .line 725
    const-string v0, "vehkill"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$35()V
    .locals 1

    .line 1067
    const-string v0, "weather clear"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$36()V
    .locals 1

    .line 1068
    const-string v0, "weather clouds"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$37()V
    .locals 1

    .line 1070
    const-string v0, "weather rain"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$38()V
    .locals 1

    .line 1071
    const-string v0, "weather foggy"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$39()V
    .locals 1

    .line 1075
    const-string v0, "time 8"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$40()V
    .locals 1

    .line 1076
    const-string v0, "time 13"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$41()V
    .locals 1

    .line 1077
    const-string v0, "time 23"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$42()V
    .locals 1

    .line 1081
    const-string v0, "boom"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$snow()V
    .locals 1

    const-string v0, "weather snow"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$snowlight()V
    .locals 1

    const-string v0, "weather snowlight"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$thunder()V
    .locals 1

    const-string v0, "weather thunder"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wblizzard()V
    .locals 1

    const-string v0, "weather blizzard"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wclearing()V
    .locals 1

    const-string v0, "weather clearing"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$whalloween()V
    .locals 1

    const-string v0, "weather halloween"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wneutral()V
    .locals 1

    const-string v0, "weather neutral"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wovercast()V
    .locals 1

    const-string v0, "weather overcast"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wsmog()V
    .locals 1

    const-string v0, "weather smog"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$pageWorld$wsunny()V
    .locals 1

    const-string v0, "weather sunny"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$renderCustomVehiclesPage$28()V
    .locals 1

    .line 926
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    .line 927
    const/4 v0, -0x1

    iput v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    .line 928
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 929
    return-void
.end method

.method private synthetic lambda$renderCustomVehiclesPage$29(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 950
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    .line 951
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->enableInputFocus(Landroid/widget/EditText;)V

    .line 953
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$renderCustomVehiclesPage$30(Landroid/widget/EditText;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 980
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_0

    .line 981
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->enableInputFocus(Landroid/widget/EditText;)V

    .line 983
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$renderCustomVehiclesPage$31(Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 3

    .line 989
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 990
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 991
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 992
    return-void

    .line 994
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 995
    move-object v0, v1

    .line 997
    :cond_1
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    .line 998
    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    .line 999
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    new-instance p2, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    invoke-direct {p2, v0, v1}, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1000
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->saveCustomVehicles()V

    .line 1001
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 1002
    return-void
.end method

.method private synthetic lambda$renderCustomVehiclesPage$32(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 9

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_0

    const/16 v2, 0x25

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    iget-object v0, v2, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    iget-object v3, v3, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    :array_0
    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x4et
        0x2et
        0x20t
        0x43t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x73t
        0x70t
        0x61t
        0x77t
        0x6et
        0x20t
        0x64t
        0x69t
        0x73t
        0x61t
        0x62t
        0x6ct
        0x65t
        0x64t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$renderCustomVehiclesPage$33(I)V
    .locals 1

    .line 1040
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1041
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->saveCustomVehicles()V

    .line 1042
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 1043
    return-void
.end method

.method private synthetic lambda$renderCustomVehiclesPage$34()V
    .locals 0

    .line 1056
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->initDefaultCustomVehicles()V

    .line 1057
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->saveCustomVehicles()V

    .line 1058
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 1059
    return-void
.end method

.method private synthetic lambda$renderVehicleBody$21(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 9

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_0

    const/16 v2, 0x25

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    iget-object v3, v3, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    nop

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    :array_0
    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x4et
        0x2et
        0x20t
        0x43t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x73t
        0x70t
        0x61t
        0x77t
        0x6et
        0x20t
        0x64t
        0x69t
        0x73t
        0x61t
        0x62t
        0x6ct
        0x65t
        0x64t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$renderVehicleBody$22(Ljava/lang/String;)V
    .locals 13

    goto/16 :goto_1

    :goto_0
    new-array v1, v1, [B

    fill-array-data v1, :array_0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v1, 0x25

    new-array v1, v1, [B

    fill-array-data v1, :array_1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/16 v1, 0xe

    new-array v1, v1, [B

    fill-array-data v1, :array_2

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v0, 0x0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    const-string v0, "/sdcard/Android/data/com.thegwchr.fuzzy/files/openiv.disabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_3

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

    nop

    nop

    :goto_1
    if-eqz p1, :cond_1

    const/16 v1, 0x10

    goto/16 :goto_0

    nop

    nop

    nop

    nop

    nop

    :cond_1
    const/16 v2, 0x8

    new-array v2, v2, [B

    fill-array-data v2, :array_3

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_2

    const/16 v2, 0x14

    new-array v2, v2, [B

    fill-array-data v2, :array_4

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    goto :goto_2

    nop

    nop

    :cond_2
    const/4 v0, 0x0

    :goto_2
    sput v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->buildWindow()V

    sput-object p0, Lcom/openiv/gtavloader/NSMenuService;->nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedInit()V

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->setOverlayVisible(Z)V

    return-void

    nop

    :goto_3
    const/16 v2, 0x33

    new-array v2, v2, [B

    fill-array-data v2, :array_5

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x0

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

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

    nop

    nop

    nop

    :cond_3
    move-object v2, p0

    move-object v3, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x72t
        0x65t
        0x73t
        0x74t
        0x61t
        0x72t
        0x74t
    .end array-data

    :array_1
    .array-data 1
        0x63t
        0x6ft
        0x6dt
        0x2et
        0x74t
        0x68t
        0x65t
        0x67t
        0x77t
        0x63t
        0x68t
        0x72t
        0x2et
        0x66t
        0x75t
        0x7at
        0x7at
        0x79t
        0x2et
        0x47t
        0x54t
        0x41t
        0x56t
        0x4et
        0x61t
        0x74t
        0x69t
        0x76t
        0x65t
        0x41t
        0x63t
        0x74t
        0x69t
        0x76t
        0x69t
        0x74t
        0x79t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x65t
        0x78t
        0x69t
        0x74t
        0x54t
        0x6ft
        0x4ct
        0x61t
        0x75t
        0x6et
        0x63t
        0x68t
        0x65t
        0x72t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    :array_4
    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
        0x2et
        0x74t
        0x6dt
        0x70t
    .end array-data

    .array-data 1
        0x73t
        0x61t
        0x76t
        0x65t
        0x64t
        0x61t
        0x74t
        0x61t
        0x2ft
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    nop

    :array_5
    .array-data 1
        0x43t
        0x68t
        0x6ft
        0x6ft
        0x73t
        0x65t
        0x20t
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x6ft
        0x72t
        0x20t
        0x53t
        0x61t
        0x6et
        0x64t
        0x62t
        0x6ft
        0x78t
        0x20t
        0x69t
        0x6et
        0x20t
        0x74t
        0x68t
        0x65t
        0x20t
        0x6ct
        0x61t
        0x75t
        0x6et
        0x63t
        0x68t
        0x65t
        0x72t
        0x2et
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
    .end array-data

    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x46t
        0x46t
        0x2et
        0x20t
        0x52t
        0x65t
        0x73t
        0x74t
        0x61t
        0x72t
        0x74t
        0x20t
        0x67t
        0x61t
        0x6dt
        0x65t
        0x20t
        0x74t
        0x6ft
        0x20t
        0x6ct
        0x6ft
        0x61t
        0x64t
        0x20t
        0x63t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x44t
        0x4ct
        0x43t
        0x20t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
    .end array-data

    nop

    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x66t
        0x61t
        0x69t
        0x6ct
        0x65t
        0x64t
        0x2et
        0x20t
        0x43t
        0x68t
        0x65t
        0x63t
        0x6bt
        0x20t
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$renderVehicleBody$23()V
    .locals 1

    .line 830
    const/4 v0, -0x1

    iput v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    .line 831
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 832
    return-void
.end method

.method private synthetic lambda$renderVehicleBody$24(Ljava/lang/String;)V
    .locals 2

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$renderVehicleBody$25()V
    .locals 1

    .line 865
    const/4 v0, -0x2

    iput v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    .line 866
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 867
    return-void
.end method

.method private synthetic lambda$renderVehicleBody$26(Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V
    .locals 9

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_0

    const/16 v2, 0x25

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, p1

    iget-object v3, v3, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "veh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    nop

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    :array_0
    .array-data 1
        0x53t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x20t
        0x53t
        0x61t
        0x66t
        0x65t
        0x20t
        0x4ft
        0x4et
        0x2et
        0x20t
        0x43t
        0x75t
        0x73t
        0x74t
        0x6ft
        0x6dt
        0x20t
        0x73t
        0x70t
        0x61t
        0x77t
        0x6et
        0x20t
        0x64t
        0x69t
        0x73t
        0x61t
        0x62t
        0x6ct
        0x65t
        0x64t
        0x2et
    .end array-data
.end method

.method private synthetic lambda$renderVehicleBody$27(I)V
    .locals 0

    .line 901
    iput p1, p0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    .line 902
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 903
    return-void
.end method

.method private synthetic lambda$send$63(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->nsCamUnlock(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraReply(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->nsCamFinish(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/openiv/gtavloader/NSMenuService;->nsAutoCamOpenReply(Ljava/lang/String;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v2, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v3}, Lcom/openiv/gtavloader/Bridge;->isQueueFailure(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "err"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v0, 0x1

    xor-int/2addr v3, v0

    iput-boolean v3, v2, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    iget-boolean v3, v2, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-eqz v3, :cond_3

    const-string v3, "invincible 1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    iput-boolean v0, v2, Lcom/openiv/gtavloader/NSMenuService;->invincible:Z

    goto :goto_0

    :cond_0
    const-string v3, "invincible 0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v1, 0x0

    if-eqz v3, :cond_1

    iput-boolean v1, v2, Lcom/openiv/gtavloader/NSMenuService;->invincible:Z

    goto :goto_0

    :cond_1
    const-string v3, "neverwanted 1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    iput-boolean v0, v2, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    goto :goto_0

    :cond_2
    const-string v3, "neverwanted 0"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iput-boolean v1, v2, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    :cond_3
    :goto_0
    invoke-direct {v2}, Lcom/openiv/gtavloader/NSMenuService;->refresh()V

    if-eqz p1, :cond_7

    if-eqz p2, :cond_7

    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "Skylift:skylift"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v4, 0xa

    goto/16 :goto_1

    :cond_4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_7

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/16 v1, 0x8

    new-array v0, v1, [B

    fill-array-data v0, :array_0

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v1, 0xa

    new-array v0, v1, [B

    fill-array-data v0, :array_1

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_7

    const/16 v0, 0x8

    if-ge v4, v0, :cond_6

    const/16 v1, 0x5

    new-array v0, v1, [B

    fill-array-data v0, :array_2

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const/16 v1, 0x6

    new-array v0, v1, [B

    fill-array-data v0, :array_3

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    shl-int v0, v0, v4

    const/4 v1, -0x1

    xor-int v0, v0, v1

    sget v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int v1, v1, v0

    sput v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    goto/16 :goto_2

    :cond_5
    const/4 v0, 0x1

    shl-int v0, v0, v4

    sget v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    or-int v1, v1, v0

    sput v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    goto/16 :goto_2

    :cond_6
    :goto_1
    const/4 v0, 0x1

    shl-int v0, v0, v4

    sget v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v1, v1, -0x701

    or-int v1, v1, v0

    sput v1, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    :goto_2
    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->pagePlayer()V

    :cond_7
    return-void

    :array_0
    .array-data 1
        0x76t
        0x65t
        0x68t
        0x20t
        0x4et
        0x53t
        0x58t
        0x30t
    .end array-data

    :array_1
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x6ft
        0x6bt
        0x20t
        0x4ft
        0x4et
    .end array-data

    nop

    :array_3
    .array-data 1
        0x6ft
        0x6bt
        0x20t
        0x4ft
        0x46t
        0x46t
    .end array-data
.end method

.method private synthetic lambda$send$64(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1230
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p2, p1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda14;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private loadCustomVehicles()V
    .locals 9

    .line 139
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 140
    const-string v0, "bhai_trainer"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 141
    const-string v2, "custom_vehicles_list"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    const-string v2, "\n"

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 144
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/custom_vehicles.txt"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 146
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 147
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 150
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 152
    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 153
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 146
    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-static {v3, v4}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 153
    :catchall_2
    move-exception v3

    .line 157
    :cond_2
    :goto_2
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 158
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 159
    array-length v2, v0

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v2, :cond_9

    aget-object v4, v0, v3

    .line 160
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 161
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_4

    .line 162
    :cond_3
    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 163
    if-gez v5, :cond_4

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 164
    :cond_4
    if-lez v5, :cond_7

    .line 165
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 166
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 167
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    .line 168
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    move-object v6, v4

    :cond_5
    invoke-direct {v7, v6, v4}, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    :cond_6
    goto :goto_4

    .line 171
    :cond_7
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    invoke-direct {v6, v4, v4}, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 176
    :cond_9
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 177
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->initDefaultCustomVehicles()V

    .line 178
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->saveCustomVehicles()V

    .line 180
    :cond_a
    return-void
.end method

.method private makeKnob()Landroid/widget/TextView;
    .locals 4

    .line 310
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 311
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    const v1, -0x11000001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 315
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 317
    const/high16 v1, 0x42c80000    # 100.0f

    const v2, -0xc4c5

    const v3, 0x3eae147b    # 0.34f

    invoke-static {p0, v1, v2, v3}, Lcom/openiv/gtavloader/ui/Glass;->surface(Landroid/content/Context;FIF)Lcom/openiv/gtavloader/ui/GlassDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :try_start_0
    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "ns_logo.png"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 v1, 0x96

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 322
    :catch_0
    return-object v0
.end method

.method private nsAntiEjectButton()V
    .locals 5

    const-string v0, "ANTI EJECT"

    const-string v1, "aeon"

    const-string v2, "aeof"

    new-instance v3, Lcom/openiv/gtavloader/NSCustomAction;

    invoke-direct {v3, p0, v1}, Lcom/openiv/gtavloader/NSCustomAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    sget-boolean v4, Lcom/openiv/gtavloader/NSAntiEjectToggle;->active:Z

    if-eqz v4, :cond_0

    const v4, -0xa9b5

    goto :goto_0

    :cond_0
    const/4 v4, -0x1

    :goto_0
    invoke-direct {p0, v0, v4, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Lcom/openiv/gtavloader/NSAntiEjectToggle;

    invoke-direct {v3, p0, v1, v2}, Lcom/openiv/gtavloader/NSAntiEjectToggle;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsAutoCamOpenReply(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsAutoCamOpenPending:Z

    if-eqz v0, :cond_0

    const-string v0, "fcm0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsAutoCamOpenPending:Z

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->openPanel()V

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    if-eqz v0, :cond_0

    const-string v0, "Camera reset failed; use Reset Camera or Restart Trainer."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private nsCamAllow(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "fc"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "fcm0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPending:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamResetQueued:Z

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamResetQueued:Z

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoPoll:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    const-string v0, "fcp1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPhotoBusy:Z

    if-nez v0, :cond_4

    const-string v0, "fcp0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPhotoBusy:Z

    :cond_2
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPending:Z

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private nsCamFinish(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "fc"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamResetQueued:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_2

    const-string v0, "err camera"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "err freecam/zoom"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamResetQueued:Z

    const-string v0, "fcm0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamResetQueued:Z

    :cond_2
    :goto_0
    return-void
.end method

.method private nsCamUnlock(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "fc"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPending:Z

    const-string v0, "fcp"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ok photo pending"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPhotoBusy:Z

    goto :goto_0

    :cond_0
    const-string v0, "fcm0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCamPhotoBusy:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private nsCameraHeader(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/WindowManager$LayoutParams;)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u25b2"

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "Minimize Free Cam controls"

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x40333333    # 2.8f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/high16 v1, 0x42000000    # 32.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/openiv/gtavloader/NSCameraCollapse;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    invoke-direct {v6, p1, v1, p3}, Lcom/openiv/gtavloader/NSCameraCollapse;-><init>(Landroid/widget/LinearLayout;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    add-int/2addr v1, v3

    invoke-direct {v4, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x42100000    # 36.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x4

    iput v1, p3, Landroid/view/WindowManager$LayoutParams;->width:I

    return-void
.end method

.method private nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, 0x40333333    # 2.8f

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private nsCameraReply(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoReply(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    const-string v0, "ok freecam ON"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedHide()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsShowCameraHud()V

    goto :goto_0

    :cond_0
    const-string v0, "ok freecam OFF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHideCameraHud()V

    :cond_1
    :goto_0
    return-void
.end method

.method private nsHeaderLogo(Landroid/widget/LinearLayout;)V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "ns_logo.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v2, -0xa9b5

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private nsHideCameraHud()V
    .locals 3

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHidePhotoNotice()V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHud:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHud:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    :cond_0
    :goto_0
    return-void
.end method

.method private nsHudExpire()V
    .locals 5

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHudLast:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    :cond_1
    return-void
.end method

.method private nsHudHide()V
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSSpeedHud;->hide()V

    :cond_0
    return-void
.end method

.method private nsHudLabel(I)Ljava/lang/String;
    .locals 2

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudValue(I)I

    move-result v0

    if-nez p1, :cond_7

    const/4 v1, 0x0

    if-ne v0, v1, :cond_0

    const-string v0, "STYLE : NEON RPM"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "STYLE : CYBER AMBER"

    return-object v0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const-string v0, "STYLE : CYBER PURPLE"

    return-object v0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    const-string v0, "STYLE : CYBER MATRIX"

    return-object v0

    :cond_3
    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    const-string v0, "STYLE : AURORA DASH"

    return-object v0

    :cond_4
    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    const-string v0, "STYLE : VIOLET CIRCUIT"

    return-object v0

    :cond_5
    const/16 v1, 0x7

    if-ne v0, v1, :cond_6

    const-string v0, "STYLE : TECH GREEN"

    return-object v0

    :cond_6
    const-string v0, "STYLE : CYBER NEON"

    return-object v0

    :cond_7
    const/4 v1, 0x2

    if-ne p1, v1, :cond_9

    if-eqz v0, :cond_8

    const-string v0, "BACKGROUND : ON"

    return-object v0

    :cond_8
    const-string v0, "BACKGROUND : OFF"

    return-object v0

    :cond_9
    const/4 v1, 0x3

    if-ne p1, v1, :cond_b

    if-eqz v0, :cond_a

    const-string v0, "LAYOUT : SLANTED"

    return-object v0

    :cond_a
    const-string v0, "LAYOUT : STRAIGHT"

    return-object v0

    :cond_b
    const/4 v1, 0x0

    if-ne v0, v1, :cond_c

    const-string v0, "SIZE : SMALL"

    return-object v0

    :cond_c
    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    const-string v0, "SIZE : MEDIUM"

    return-object v0

    :cond_d
    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    const-string v0, "SIZE : LARGE"

    return-object v0

    :cond_e
    const-string v0, "SIZE : MEDIUM"

    return-object v0
.end method

.method private nsHudNativeUpdate(I)V
    .locals 5

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    new-instance v1, Lcom/openiv/gtavloader/NSSpeedHud;

    invoke-direct {v1, p0, v2, v3}, Lcom/openiv/gtavloader/NSSpeedHud;-><init>(Landroid/content/Context;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHudLast:J

    invoke-virtual {v1, p1}, Lcom/openiv/gtavloader/NSSpeedHud;->show(I)V

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    return-void

    :cond_1
    return-void
.end method

.method private nsHudPrefs()Landroid/content/SharedPreferences;
    .locals 2

    const-string v0, "ns_speed_hud"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private nsHudSettings()V
    .locals 5

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "SPEEDOMETER SETTINGS"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    :cond_0
    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudLabel(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSHudAction;

    invoke-direct {v3, p0, v1}, Lcom/openiv/gtavloader/NSHudAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const/4 v4, -0x1

    invoke-direct {p0, v2, v4, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0xf70250

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Landroid/view/View;->setId(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    return-void
.end method

.method private nsHudUpdate(Ljava/lang/String;)V
    .locals 5

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_3

    const-string v0, "ok speed "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/openiv/gtavloader/Bridge;->isQueueFailure(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "err no vehicle"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_0
    :try_start_0
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    if-nez v1, :cond_1

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    new-instance v1, Lcom/openiv/gtavloader/NSSpeedHud;

    invoke-direct {v1, p0, v2, v3}, Lcom/openiv/gtavloader/NSSpeedHud;-><init>(Landroid/content/Context;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHudLast:J

    invoke-virtual {v1, v0}, Lcom/openiv/gtavloader/NSSpeedHud;->show(I)V

    return-void

    :catch_0
    move-exception v0

    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    :cond_3
    return-void
.end method

.method private nsHudValue(I)I
    .locals 3

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez p1, :cond_0

    invoke-static {v0}, Lcom/openiv/gtavloader/NSSpeedHud;->readStyle(Landroid/content/SharedPreferences;)I

    move-result v0

    return v0

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const-string v1, "ns_background"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    :cond_1
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    const-string v1, "ns_layout_slanted"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    const-string v1, "ns_size"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private nsInstallMoneyButton()V
    .locals 9

    goto/16 :goto_0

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

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    :goto_0
    const/16 v1, 0xc

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 v1, 0x10

    new-array v1, v1, [B

    fill-array-data v1, :array_1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v2, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const v1, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/view/View;

    const/4 v2, 0x0

    aput-object v5, v1, v2

    nop

    nop

    nop

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data

    .array-data 1
        0x53t
        0x54t
        0x4ft
        0x52t
        0x59t
        0x20t
        0x53t
        0x41t
        0x46t
        0x45t
        0x3at
        0x20t
        0x4ft
        0x4et
    .end array-data

    nop

    .array-data 1
        0x53t
        0x54t
        0x4ft
        0x52t
        0x59t
        0x20t
        0x53t
        0x41t
        0x46t
        0x45t
        0x3at
        0x20t
        0x4ft
        0x46t
        0x46t
    .end array-data

    :array_0
    .array-data 1
        0x52t
        0x45t
        0x53t
        0x54t
        0x41t
        0x52t
        0x54t
        0x20t
        0x47t
        0x41t
        0x4dt
        0x45t
    .end array-data

    :array_1
    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x72t
        0x65t
        0x73t
        0x74t
        0x61t
        0x72t
        0x74t
    .end array-data
.end method

.method private nsInstallSpeed()V
    .locals 5

    const-string v0, "SPEEDOMETER"

    const v1, -0x1

    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    if-eqz v2, :cond_0

    const v1, -0xff3500

    :cond_0
    new-instance v2, Lcom/openiv/gtavloader/NSSpeedToggle;

    invoke-direct {v2, p0}, Lcom/openiv/gtavloader/NSSpeedToggle;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedLabel:Landroid/widget/TextView;

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/view/View;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsInstallSuperGod(Landroid/widget/LinearLayout;)V
    .locals 6

    move-object v0, p1

    sget-boolean v5, Lcom/openiv/gtavloader/NSMenuService;->nsSuperEnabled:Z

    if-eqz v5, :cond_0

    const/16 v3, 0x12

    new-array v3, v3, [B

    fill-array-data v3, :array_0

    new-instance v2, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v3, -0xc4c5

    const/4 v5, 0x0

    goto/32 :goto_0

    :cond_0
    const/16 v3, 0xe

    new-array v3, v3, [B

    fill-array-data v3, :array_1

    new-instance v2, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v3, -0x1

    const/4 v5, 0x1

    :goto_0
    new-instance v4, Lcom/openiv/gtavloader/NSSuperGodAction;

    invoke-direct {v4, p0, v5}, Lcom/openiv/gtavloader/NSSuperGodAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;Z)V

    invoke-direct {p0, v2, v3, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x47t
        0x4ft
        0x44t
        0x20t
        0x4dt
        0x4ft
        0x44t
        0x45t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x47t
        0x4ft
        0x44t
        0x20t
        0x4dt
        0x4ft
        0x44t
        0x45t
    .end array-data
.end method

.method private nsInstallVehicleGod()V
    .locals 6

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    sget-boolean v5, Lcom/openiv/gtavloader/NSMenuService;->nsVehicleEnabled:Z

    if-eqz v5, :cond_0

    const/16 v3, 0x14

    new-array v3, v3, [B

    fill-array-data v3, :array_0

    new-instance v2, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v3, -0xc4c5

    const/4 v5, 0x0

    goto/32 :goto_0

    :cond_0
    const/16 v3, 0x10

    new-array v3, v3, [B

    fill-array-data v3, :array_1

    new-instance v2, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v3, -0x1

    const/4 v5, 0x1

    :goto_0
    new-instance v4, Lcom/openiv/gtavloader/NSVehicleGodAction;

    invoke-direct {v4, p0, v5}, Lcom/openiv/gtavloader/NSVehicleGodAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;Z)V

    invoke-direct {p0, v2, v3, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xa

    new-array v3, v3, [B

    fill-array-data v3, :array_2

    new-instance v1, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v3, -0x1

    const/4 v4, 0x0

    invoke-direct {p0, v1, v3, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Lcom/openiv/gtavloader/AutoEnterClick;

    invoke-direct {v4}, Lcom/openiv/gtavloader/AutoEnterClick;-><init>()V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v1}, Lcom/openiv/gtavloader/AutoEnterClick;->render(Landroid/widget/TextView;)V

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/view/View;

    const/4 v5, 0x0

    aput-object v1, v3, v5

    const/4 v5, 0x1

    aput-object v2, v3, v5

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :array_0
    .array-data 1
        0x56t
        0x45t
        0x48t
        0x49t
        0x43t
        0x4ct
        0x45t
        0x20t
        0x47t
        0x4ft
        0x44t
        0x20t
        0x4dt
        0x4ft
        0x44t
        0x45t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_1
    .array-data 1
        0x56t
        0x45t
        0x48t
        0x49t
        0x43t
        0x4ct
        0x45t
        0x20t
        0x47t
        0x4ft
        0x44t
        0x20t
        0x4dt
        0x4ft
        0x44t
        0x45t
    .end array-data

    :array_2
    .array-data 1
        0x41t
        0x55t
        0x54t
        0x4ft
        0x20t
        0x45t
        0x4et
        0x54t
        0x45t
        0x52t
    .end array-data
.end method

.method private nsPhotoReply(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "fcp0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "fcp1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoPoll:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    const-string v1, "ok photo pending"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-boolean v1, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v1, :cond_4

    if-nez v0, :cond_2

    new-instance v0, Lcom/openiv/gtavloader/NSPhotoPoll;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSPhotoPoll;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoPoll:Ljava/lang/Runnable;

    :cond_2
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsShowPhotoNotice(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private nsR2RestorePage()V
    .locals 2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsR2PageCached:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

    iget v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsR2CachedMode:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void
.end method

.method private nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {p0, p1, p2}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41100000    # 9.0f

    if-nez p4, :cond_0

    const/high16 v3, 0x41300000    # 11.0f

    :cond_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-virtual {v2, v4, v1, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v7, "\u2297"

    if-nez p4, :cond_1

    const-string v7, "\u2297 CLOSE"

    :cond_1
    invoke-direct {p0, v7, p3}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v7, 0x41700000    # 15.0f

    if-nez p4, :cond_2

    const/high16 v7, 0x41100000    # 9.0f

    :cond_2
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const v7, -0xbacb

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41c00000    # 24.0f

    if-nez p4, :cond_3

    const/high16 v7, 0x42500000    # 52.0f

    :cond_3
    invoke-direct {p0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Close "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private nsRefreshBridgeLabel()V
    .locals 3

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsBridgeLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    if-eqz v1, :cond_0

    const-string v1, "BRIDGE: RECOVERING..."

    const v2, -0x383834

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-eqz v1, :cond_1

    const-string v1, "BRIDGE: CONNECTED"

    const v2, -0xab2675

    goto :goto_0

    :cond_1
    const-string v1, "BRIDGE: NOT RESPONDING / WAITING"

    const v2, -0x7778

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    return-void
.end method

.method private nsShowCameraHud()V
    .locals 11

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHud:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_0

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v0, 0x1a141414

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    move v3, v2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u21bb"

    const-string v1, "fcmz"

    const-string v9, "Reset View"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2191"

    const-string v1, "fcmu"

    const-string v9, "Camera up"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2193"

    const-string v1, "fcmd"

    const-string v9, "Camera down"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "+"

    const-string v1, "fcm+"

    const-string v9, "Zoom in"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "OFF"

    const-string v1, "fcm0"

    const-string v9, "Reset camera and exit"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, -0x8889

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2190"

    const-string v1, "fcml"

    const-string v9, "Camera left"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2192"

    const-string v1, "fcmr"

    const-string v9, "Camera right"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u2212"

    const-string v1, "fcm-"

    const-string v9, "Zoom out"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "CAPTURE"

    const-string v1, "fcp0"

    const-string v9, "Native photo capture"

    invoke-direct {p0, v0, v1, v9}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHudChip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, -0x1

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const v5, 0x800328

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v0, 0x33

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v2, v9, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v2, v2, 0x2

    const/high16 v0, 0x42a00000    # 80.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v0

    sub-int/2addr v2, v0

    const/4 v0, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v3, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v0, 0x43160000    # 150.0f

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v0

    sub-int/2addr v3, v0

    const/4 v0, 0x0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "\u22ee\u22ee"

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, -0x1

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, 0x30333333

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 v0, 0x11

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setGravity(I)V

    const-string v0, "Drag camera zoom overlay"

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v7, v8, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHeader(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/WindowManager$LayoutParams;)V

    new-instance v9, Lcom/openiv/gtavloader/NSCameraDrag;

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    invoke-direct {v9, v0, v7, v1}, Lcom/openiv/gtavloader/NSCameraDrag;-><init>(Landroid/view/WindowManager;Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const-string v0, "NSCameraZoom"

    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, v7, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v7, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHud:Landroid/widget/LinearLayout;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->closePanel()V

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method private nsShowPhotoNotice(Ljava/lang/String;)V
    .locals 9

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraHud:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHidePhotoNotice()V

    :try_start_0
    const-string v0, "ok photo saved"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v7, "\u2713  PHOTO SAVED"

    const-string v8, "Successfully captured"

    const v6, -0x9b247c

    goto :goto_0

    :cond_0
    const-string v7, "PHOTO NOT SAVED"

    const-string v8, "Capture unsuccessful"

    const v6, -0x5d5e

    :goto_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0xddcdcd5

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    const v5, -0xafafa8

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x2c2c28

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->type:I

    const v5, 0x118

    const/4 v6, -0x3

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v2, 0x31

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const v2, 0x3f4ccccd    # 0.8f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    invoke-interface {v2, v0, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNotice:Landroid/view/View;

    new-instance v0, Lcom/openiv/gtavloader/NSPhotoNoticeTimer;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSPhotoNoticeTimer;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNoticeTimer:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHidePhotoNotice()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHidePhotoNotice()V

    :cond_2
    :goto_1
    return-void
.end method

.method private nsSideTab(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 5

    new-instance v0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda34;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const/4 v1, -0x1

    invoke-direct {p0, p2, v1, v0}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/openiv/gtavloader/ui/NSRedStyle;->icon(Landroid/widget/TextView;I)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/openiv/gtavloader/ui/NSRedStyle;->tab(Landroid/widget/TextView;Z)V

    const v1, 0xf70000

    add-int/2addr v1, p3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setId(I)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private nsVehicleDoors()V
    .locals 6

    const-string v0, "VEHICLE DOORS"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x1

    new-array v5, v5, [Landroid/view/View;

    const-string v0, "OPEN ALL DOORS"

    const-string v1, "vcoA"

    const-string v2, "vccA"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v5, v4

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/view/View;

    const-string v0, "\u2196 FRONT LEFT"

    const-string v1, "vco0"

    const-string v2, "vcc0"

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v5, v4

    const-string v0, "\u2197 FRONT RIGHT"

    const-string v1, "vco1"

    const-string v2, "vcc1"

    const/4 v3, 0x2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v5, v4

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/view/View;

    const-string v0, "\u2199 REAR LEFT"

    const-string v1, "vco2"

    const-string v2, "vcc2"

    const/4 v3, 0x3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v5, v4

    const-string v0, "\u2198 REAR RIGHT"

    const-string v1, "vco3"

    const-string v2, "vcc3"

    const/4 v3, 0x4

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v5, v4

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v5, 0x2

    new-array v5, v5, [Landroid/view/View;

    const-string v0, "\u2191 HOOD"

    const-string v1, "vco4"

    const-string v2, "vcc4"

    const/4 v3, 0x5

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v5, v4

    const-string v0, "\u2193 TRUNK"

    const-string v1, "vco5"

    const-string v2, "vcc5"

    const/4 v3, 0x6

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->nsR4DoorPair(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v5, v4

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private nsWantedHide()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedView:Lcom/openiv/gtavloader/NSWantedLight;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/openiv/gtavloader/NSWantedLight;->hide()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedView:Lcom/openiv/gtavloader/NSWantedLight;

    :cond_0
    return-void
.end method

.method private nsWantedInit()V
    .locals 3

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ns_wanted_lighting"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStart()V

    return-void
.end method

.method private nsWantedLabel()Ljava/lang/String;
    .locals 1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "WANTED LIGHTING : ON"

    return-object v0

    :cond_0
    const-string v0, "WANTED LIGHTING : OFF"

    return-object v0
.end method

.method private nsWantedReply(Ljava/lang/String;)V
    .locals 5

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_2

    const-string v0, "NS_WANTED"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, " wanted="

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    if-ltz v0, :cond_1

    const/4 v1, 0x5

    if-gt v0, v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedLast:J

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedView:Lcom/openiv/gtavloader/NSWantedLight;

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_2

    if-eqz v3, :cond_2

    new-instance v1, Lcom/openiv/gtavloader/NSWantedLight;

    invoke-direct {v1, p0, v2, v3}, Lcom/openiv/gtavloader/NSWantedLight;-><init>(Landroid/content/Context;Landroid/view/WindowManager;Landroid/view/WindowManager$LayoutParams;)V

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedView:Lcom/openiv/gtavloader/NSWantedLight;

    :cond_0
    invoke-virtual {v1, v0}, Lcom/openiv/gtavloader/NSWantedLight;->show(I)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedHide()V

    :cond_2
    return-void
.end method

.method private nsWantedStart()V
    .locals 2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedPoll:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    new-instance v0, Lcom/openiv/gtavloader/NSWantedPoll;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSWantedPoll;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedPoll:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private nsWantedStop()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedPoll:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedPoll:Ljava/lang/Runnable;

    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedHide()V

    return-void
.end method

.method private openPanel()V
    .locals 8

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->loadCustomVehicles()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->buildPanel()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    sub-int v4, v0, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/high16 v4, 0x43c30000    # 390.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    sub-int v3, v1, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v4, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    iget v7, p0, Lcom/openiv/gtavloader/NSMenuService;->knobX:I

    sub-int/2addr v0, v2

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    iget v4, p0, Lcom/openiv/gtavloader/NSMenuService;->knobY:I

    sub-int/2addr v1, v3

    invoke-direct {p0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsR2RestorePage()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->refresh()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->checkVisibilityAndStateAsync()V

    return-void
.end method

.method private pagePlayer()V
    .locals 12

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsAntiEjectButton()V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "FREE MOVING CAMERA"

    const-string v2, "fcmt"

    invoke-direct {p0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "FORCE RESET CAMERA"

    const-string v2, "fcm0"

    invoke-direct {p0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "HEALTH"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x3

    new-array v2, v2, [Landroid/view/View;

    const-string v3, "HEAL"

    const v5, -0x1

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda47;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda47;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "ARMOR"

    const v5, -0x1

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda49;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda49;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v4, 0x7

    new-array v4, v4, [B

    fill-array-data v4, :array_21

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v3, "ADD $100K"

    const v5, -0x1

    new-instance v4, Lcom/openiv/gtavloader/NSMoneyAction;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMoneyAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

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

    nop

    nop

    nop

    const/4 v1, 0x2

    const/4 v4, 0x0

    const/4 v6, 0x1

    const v8, -0xc4c5

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v2, "WANTED"

    const-string v3, "WANTED LEVEL"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    iget-boolean v3, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    if-eqz v3, :cond_0

    const-string v3, "NO WANTED \u25cf"

    const-string v7, "NEVER WANTED \u25cf"

    goto :goto_0

    :cond_0
    const-string v3, "NO WANTED"

    const-string v7, "NEVER WANTED"

    :goto_0
    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-boolean v7, p0, Lcom/openiv/gtavloader/NSMenuService;->neverWanted:Z

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    const v8, -0x1

    :goto_1
    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda52;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda52;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v8, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "RESET TO 0"

    const-string v7, "CLEAR"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda53;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda53;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-array v0, v4, [Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v2, 0x0

    :goto_2
    const/4 v3, 0x5

    if-gt v2, v3, :cond_2

    nop

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda54;

    invoke-direct {v7, p0, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda54;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v2, "ARSENAL"

    const-string v3, "WEAPONS"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "PISTOL"

    const-string v7, "PISTOL"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda55;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda55;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "HEAVY"

    const-string v7, "HEAVY"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda56;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda56;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v1, v1, [Landroid/view/View;

    const-string v2, "AMMO"

    const-string v3, "AMMO"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda57;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda57;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v2, v5, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v4

    const-string v2, "ALL"

    const-string v3, "ALL"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda48;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda48;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v2, v5, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const/16 v8, 0x10

    new-array v4, v8, [B

    fill-array-data v4, :array_0

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/32 :goto_f

    :goto_3
    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x1

    if-eqz v9, :cond_3

    const/16 v8, 0xe

    new-array v4, v8, [B

    fill-array-data v4, :array_1

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_4

    :cond_3
    const/16 v8, 0xa

    new-array v4, v8, [B

    fill-array-data v4, :array_2

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_4
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_3

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x0

    aput-object v2, v1, v8

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x2

    if-eqz v9, :cond_4

    const/16 v8, 0xc

    new-array v4, v8, [B

    fill-array-data v4, :array_4

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_5

    :cond_4
    const/16 v8, 0x8

    new-array v4, v8, [B

    fill-array-data v4, :array_5

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_5
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_6

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x1

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x2

    new-array v1, v8, [Landroid/view/View;

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x4

    if-eqz v9, :cond_5

    const/16 v8, 0xd

    new-array v4, v8, [B

    fill-array-data v4, :array_7

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_6

    :cond_5
    const/16 v8, 0x9

    new-array v4, v8, [B

    fill-array-data v4, :array_8

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_6
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_9

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x0

    aput-object v2, v1, v8

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x8

    if-eqz v9, :cond_6

    const/16 v8, 0x14

    new-array v4, v8, [B

    fill-array-data v4, :array_a

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_7

    :cond_6
    const/16 v8, 0x10

    new-array v4, v8, [B

    fill-array-data v4, :array_b

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_7
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_c

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x1

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x2

    new-array v1, v8, [Landroid/view/View;

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x10

    if-eqz v9, :cond_7

    const/16 v8, 0x12

    new-array v4, v8, [B

    fill-array-data v4, :array_d

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_8

    :cond_7
    const/16 v8, 0xe

    new-array v4, v8, [B

    fill-array-data v4, :array_e

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_8
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_f

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x0

    aput-object v2, v1, v8

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x20

    if-eqz v9, :cond_8

    const/16 v8, 0x13

    new-array v4, v8, [B

    fill-array-data v4, :array_10

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_9

    :cond_8
    const/16 v8, 0xf

    new-array v4, v8, [B

    fill-array-data v4, :array_11

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_9
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_12

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x1

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x2

    new-array v1, v8, [Landroid/view/View;

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x40

    if-eqz v9, :cond_9

    const/16 v8, 0x13

    new-array v4, v8, [B

    fill-array-data v4, :array_13

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_a

    :cond_9
    const/16 v8, 0xf

    new-array v4, v8, [B

    fill-array-data v4, :array_14

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_a
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_15

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x0

    aput-object v2, v1, v8

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x80

    if-eqz v9, :cond_a

    const/16 v8, 0x10

    new-array v4, v8, [B

    fill-array-data v4, :array_16

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_b

    :cond_a
    const/16 v8, 0xc

    new-array v4, v8, [B

    fill-array-data v4, :array_17

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_b
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_18

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x1

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x2

    new-array v1, v8, [Landroid/view/View;

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x100

    if-eqz v9, :cond_b

    const/16 v8, 0x13

    new-array v4, v8, [B

    fill-array-data v4, :array_19

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_c

    :cond_b
    const/16 v8, 0xf

    new-array v4, v8, [B

    fill-array-data v4, :array_1a

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_c
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_1b

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x0

    aput-object v2, v1, v8

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x200

    if-eqz v9, :cond_c

    const/16 v8, 0x12

    new-array v4, v8, [B

    fill-array-data v4, :array_1c

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_d

    :cond_c
    const/16 v8, 0xe

    new-array v4, v8, [B

    fill-array-data v4, :array_1d

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_d
    const/16 v8, 0x5

    new-array v4, v8, [B

    fill-array-data v4, :array_1e

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v6, p0, v3}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v8, 0x1

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x1

    new-array v1, v8, [Landroid/view/View;

    sget v9, Lcom/openiv/gtavloader/NSMenuService;->COLOR_CHIP_ON:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_d

    const/16 v8, 0xb

    new-array v4, v8, [B

    fill-array-data v4, :array_1f

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0xa9b5

    goto/16 :goto_e

    :cond_d
    const/16 v8, 0x7

    new-array v4, v8, [B

    fill-array-data v4, :array_20

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v4, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const v5, -0x1

    :goto_e
    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda50;

    invoke-direct {v6, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda50;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v2, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    nop

    nop

    nop

    const/4 v8, 0x0

    aput-object v2, v1, v8

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :array_0
    .array-data 1
        0x50t
        0x4ct
        0x41t
        0x59t
        0x45t
        0x52t
        0x20t
        0x41t
        0x42t
        0x49t
        0x4ct
        0x49t
        0x54t
        0x49t
        0x45t
        0x53t
    .end array-data

    :array_1
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x4at
        0x55t
        0x4dt
        0x50t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x4at
        0x55t
        0x4dt
        0x50t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x30t
    .end array-data

    nop

    :array_4
    .array-data 1
        0x46t
        0x41t
        0x53t
        0x54t
        0x20t
        0x52t
        0x55t
        0x4et
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_5
    .array-data 1
        0x46t
        0x41t
        0x53t
        0x54t
        0x20t
        0x52t
        0x55t
        0x4et
    .end array-data

    :array_6
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x31t
    .end array-data

    nop

    :array_7
    .array-data 1
        0x46t
        0x41t
        0x53t
        0x54t
        0x20t
        0x53t
        0x57t
        0x49t
        0x4dt
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    nop

    :array_8
    .array-data 1
        0x46t
        0x41t
        0x53t
        0x54t
        0x20t
        0x53t
        0x57t
        0x49t
        0x4dt
    .end array-data

    nop

    :array_9
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x32t
    .end array-data

    nop

    :array_a
    .array-data 1
        0x49t
        0x4et
        0x46t
        0x49t
        0x4et
        0x49t
        0x54t
        0x45t
        0x20t
        0x53t
        0x54t
        0x41t
        0x4dt
        0x49t
        0x4et
        0x41t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_b
    .array-data 1
        0x49t
        0x4et
        0x46t
        0x49t
        0x4et
        0x49t
        0x54t
        0x45t
        0x20t
        0x53t
        0x54t
        0x41t
        0x4dt
        0x49t
        0x4et
        0x41t
    .end array-data

    :array_c
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x33t
    .end array-data

    nop

    :array_d
    .array-data 1
        0x45t
        0x58t
        0x50t
        0x4ct
        0x4ft
        0x53t
        0x49t
        0x56t
        0x45t
        0x20t
        0x41t
        0x4dt
        0x4dt
        0x4ft
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    nop

    :array_e
    .array-data 1
        0x45t
        0x58t
        0x50t
        0x4ct
        0x4ft
        0x53t
        0x49t
        0x56t
        0x45t
        0x20t
        0x41t
        0x4dt
        0x4dt
        0x4ft
    .end array-data

    nop

    :array_f
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x34t
    .end array-data

    nop

    :array_10
    .array-data 1
        0x46t
        0x4ct
        0x41t
        0x4dt
        0x49t
        0x4et
        0x47t
        0x20t
        0x42t
        0x55t
        0x4ct
        0x4ct
        0x45t
        0x54t
        0x53t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_11
    .array-data 1
        0x46t
        0x4ct
        0x41t
        0x4dt
        0x49t
        0x4et
        0x47t
        0x20t
        0x42t
        0x55t
        0x4ct
        0x4ct
        0x45t
        0x54t
        0x53t
    .end array-data

    :array_12
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x35t
    .end array-data

    nop

    :array_13
    .array-data 1
        0x45t
        0x58t
        0x50t
        0x4ct
        0x4ft
        0x53t
        0x49t
        0x56t
        0x45t
        0x20t
        0x4dt
        0x45t
        0x4ct
        0x45t
        0x45t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_14
    .array-data 1
        0x45t
        0x58t
        0x50t
        0x4ct
        0x4ft
        0x53t
        0x49t
        0x56t
        0x45t
        0x20t
        0x4dt
        0x45t
        0x4ct
        0x45t
        0x45t
    .end array-data

    :array_15
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x36t
    .end array-data

    nop

    :array_16
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x44t
        0x41t
        0x4dt
        0x41t
        0x47t
        0x45t
        0x20t
        -0x1et
        -0x69t
        -0x71t
    .end array-data

    :array_17
    .array-data 1
        0x53t
        0x55t
        0x50t
        0x45t
        0x52t
        0x20t
        0x44t
        0x41t
        0x4dt
        0x41t
        0x47t
        0x45t
    .end array-data

    :array_18
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x37t
    .end array-data

    nop

    :array_19
    .array-data 1
        0x53t
        0x50t
        0x45t
        0x43t
        0x49t
        0x41t
        0x4ct
        0x20t
        0x41t
        0x42t
        0x49t
        0x4ct
        0x49t
        0x54t
        0x59t
        0x20t
        -0x1et
        -0x64t
        -0x6dt
    .end array-data

    :array_1a
    .array-data 1
        0x53t
        0x50t
        0x45t
        0x43t
        0x49t
        0x41t
        0x4ct
        0x20t
        0x41t
        0x42t
        0x49t
        0x4ct
        0x49t
        0x54t
        0x59t
    .end array-data

    :array_1b
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x38t
    .end array-data

    nop

    :array_1c
    .array-data 1
        0x47t
        0x49t
        0x56t
        0x45t
        0x20t
        0x50t
        0x41t
        0x52t
        0x41t
        0x43t
        0x48t
        0x55t
        0x54t
        0x45t
        0x20t
        -0x1et
        -0x64t
        -0x6dt
    .end array-data

    nop

    :array_1d
    .array-data 1
        0x47t
        0x49t
        0x56t
        0x45t
        0x20t
        0x50t
        0x41t
        0x52t
        0x41t
        0x43t
        0x48t
        0x55t
        0x54t
        0x45t
    .end array-data

    nop

    :array_1e
    .array-data 1
        0x4et
        0x53t
        0x58t
        0x30t
        0x39t
    .end array-data

    nop

    :array_1f
    .array-data 1
        0x53t
        0x4bt
        0x59t
        0x46t
        0x41t
        0x4ct
        0x4ct
        0x20t
        -0x1et
        -0x64t
        -0x6dt
    .end array-data

    :array_20
    .array-data 1
        0x53t
        0x4bt
        0x59t
        0x46t
        0x41t
        0x4ct
        0x4ct
    .end array-data

    :array_21
    .array-data 1
        0x24t
        0x31t
        0x30t
        0x30t
        0x30t
        0x30t
        0x30t
    .end array-data

    :goto_f
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->nsInstallSuperGod(Landroid/widget/LinearLayout;)V

    const/4 v8, 0x2

    new-array v1, v8, [Landroid/view/View;

    goto/32 :goto_3
.end method

.method private pageSettings()V
    .locals 4

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudSettings()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedLabel()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/openiv/gtavloader/NSSettingsAction;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lcom/openiv/gtavloader/NSSettingsAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const/4 v3, -0x1

    invoke-direct {p0, v1, v3, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "TRAINER SETTINGS"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Bridge: checking..."

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsBridgeLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "RESTART TRAINER"

    new-instance v2, Lcom/openiv/gtavloader/NSSettingsAction;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/openiv/gtavloader/NSSettingsAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const/4 v3, -0x1

    invoke-direct {p0, v1, v3, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "GAME SYSTEM"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->sectionTight(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsInstallMoneyButton()V

    const-string v1, "EXIT GAME"

    new-instance v2, Lcom/openiv/gtavloader/NSSettingsAction;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/openiv/gtavloader/NSSettingsAction;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const v3, -0x81d9da

    invoke-direct {p0, v1, v3, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsRefreshBridgeLabel()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->checkVisibilityAndStateAsync()V

    return-void
.end method

.method private pageSkin()V
    .locals 6

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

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

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v1}, Lcom/openiv/gtavloader/SkinPage;->render(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private pageTeleport()V
    .locals 9

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "LOCATIONS"

    const-string v2, "LOCATIONS"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/32 :goto_1

    :goto_0
    new-array v2, v1, [Landroid/view/View;

    const-string v3, "AIRPORT"

    const-string v4, "AIRPORT"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda2;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v5, -0x1

    invoke-direct {p0, v3, v5, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "PIER"

    const-string v6, "PIER"

    invoke-static {v3, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda5;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "MOUNT CHILIAD"

    const-string v7, "CHILIAD"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda6;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "LIGHTHOUSE"

    const-string v7, "LIGHTHOUSE"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda7;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "TOWER"

    const-string v7, "TOWER"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda8;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "ISLAND"

    const-string v7, "ISLAND"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda9;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda9;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "CITY"

    const-string v7, "CITY"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda10;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "GARAGE"

    const-string v7, "GARAGE"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda11;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda11;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v2, "CUSTOM POINT"

    const-string v3, "CUSTOM LOCATION"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "MARKER (GPS)"

    const-string v7, "WAYPOINT (GPS)"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda12;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v8, -0xb0901

    invoke-direct {p0, v3, v8, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "TO GROUND"

    const-string v7, "TO GROUND"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda13;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda13;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v1, v1, [Landroid/view/View;

    const-string v2, "SAVE"

    const-string v3, "SAVE POS"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda3;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v2, v5, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v4

    const-string v2, "RETURN"

    const-string v3, "RESTORE POS"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda4;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v2, v5, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :goto_1
    const/16 v2, 0x1b

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    new-instance v1, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 v3, 0x18

    new-array v3, v3, [B

    fill-array-data v3, :array_1

    new-instance v2, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const/4 v4, -0x1

    invoke-direct {p0, v1, v4, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    goto/32 :goto_0

    nop

    :array_0
    .array-data 1
        0x4ct
        0x4ft
        0x53t
        0x20t
        0x53t
        0x41t
        0x4et
        0x54t
        0x4ft
        0x53t
        0x20t
        0x43t
        0x55t
        0x53t
        0x54t
        0x4ft
        0x4dt
        0x53t
        0x20t
        0x2dt
        0x20t
        0x42t
        0x55t
        0x52t
        0x54t
        0x4ft
        0x4et
    .end array-data

    :array_1
    .array-data 1
        0x74t
        0x70t
        0x20t
        0x2dt
        0x33t
        0x37t
        0x30t
        0x2et
        0x34t
        0x35t
        0x20t
        0x2dt
        0x31t
        0x32t
        0x39t
        0x2et
        0x39t
        0x30t
        0x20t
        0x33t
        0x38t
        0x2et
        0x37t
        0x30t
    .end array-data
.end method

.method private pageVehicle()V
    .locals 9

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsInstallSpeed()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsInstallVehicleGod()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsVehicleDoors()V

    .line 642
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "SEARCH & SPAWN BY NAME"

    const-string v2, "SEARCH & SPAWN BY NAME"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 644
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 645
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 646
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 648
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 649
    const-string v3, "model (t20, kuruma...)"

    const-string v4, "model (t20, kuruma...)"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 650
    const v3, -0x7f0b0901

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 651
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 652
    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 653
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 654
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5, v7, v4, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 655
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 657
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 658
    const v7, 0x52000000

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 659
    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 660
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    const v8, 0x33ffffff

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 661
    invoke-static {v2}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 663
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 664
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 665
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setSelection(I)V

    .line 668
    :cond_0
    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda27;

    invoke-direct {v5, p0, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda27;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 675
    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda28;

    invoke-direct {v5, p0, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda28;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 685
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    const-string v5, "SPAWN"

    const-string v6, "SPAWN"

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;

    invoke-direct {v6, p0, v2}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda29;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    const v8, -0xc4c5

    invoke-direct {p0, v5, v8, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 694
    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 695
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 697
    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 698
    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 700
    iget-object v5, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 702
    new-instance v0, Lcom/openiv/gtavloader/NSMenuService$2;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSMenuService$2;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 712
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    .line 713
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 714
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 716
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->renderVehicleBody()V

    .line 719
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v2, "CURRENT VEHICLE"

    const-string v5, "CURRENT VEHICLE"

    invoke-static {v2, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 720
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v4, [Landroid/view/View;

    .line 721
    const-string v5, "REPAIR"

    const-string v6, "REPAIR"

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda30;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v7, -0x1

    invoke-direct {p0, v5, v7, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v2, v1

    .line 722
    const-string v5, "FLIP"

    const-string v6, "UPRIGHT"

    invoke-static {v5, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda31;

    invoke-direct {v6, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda31;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v5, v7, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v2, v3

    .line 720
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 723
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v4, [Landroid/view/View;

    .line 724
    const-string v4, "DELETE"

    const-string v5, "DELETE"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda32;

    invoke-direct {v5, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda32;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v6, -0x48e7b

    invoke-direct {p0, v4, v6, v5}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    aput-object v4, v2, v1

    .line 725
    const-string v1, "DESTROY"

    const-string v4, "DESTROY"

    invoke-static {v1, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda33;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda33;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v1, v6, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    aput-object v1, v2, v3

    .line 723
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    return-void
.end method

.method private pageWorld()V
    .locals 8

    .line 1065
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "WEATHER"

    const-string v2, "WEATHER"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1066
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    new-array v2, v1, [Landroid/view/View;

    .line 1067
    const-string v3, "CLEAR"

    const-string v4, "CLEAR"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda59;

    invoke-direct {v4, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda59;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v5, -0x1

    invoke-direct {p0, v3, v5, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 1068
    const-string v3, "CLOUDY"

    const-string v6, "CLOUDS"

    invoke-static {v3, v6}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda60;

    invoke-direct {v6, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda60;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v6}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    .line 1066
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1069
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    .line 1070
    const-string v3, "RAIN"

    const-string v7, "RAIN"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda61;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda61;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    .line 1071
    const-string v3, "FOG"

    const-string v7, "FOGGY"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda62;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda62;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    .line 1069
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "THUNDERSTORM"

    const-string v7, "THUNDERSTORM"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda67;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda67;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "SNOW"

    const-string v7, "SNOW"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda68;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda68;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "LIGHT SNOW"

    const-string v7, "LIGHT SNOW"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda69;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda69;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "BLIZZARD"

    const-string v7, "BLIZZARD"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda74;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda74;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "SUNNY"

    const-string v7, "SUNNY"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda70;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda70;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "OVERCAST"

    const-string v7, "OVERCAST"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda71;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda71;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "CLEARING"

    const-string v7, "CLEARING"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda72;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda72;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "SMOG"

    const-string v7, "SMOG"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda73;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda73;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "NEUTRAL"

    const-string v7, "NEUTRAL"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda75;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda75;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "HALLOWEEN"

    const-string v7, "HALLOWEEN"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda76;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda76;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1073
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v2, "TIME"

    const-string v3, "TIME"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1074
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    new-array v2, v2, [Landroid/view/View;

    .line 1075
    const-string v3, "MORNING"

    const-string v7, "MORNING"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda63;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda63;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    .line 1076
    const-string v3, "DAY"

    const-string v7, "NOON"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda64;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda64;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    .line 1077
    const-string v3, "NIGHT"

    const-string v7, "NIGHT"

    invoke-static {v3, v7}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda65;

    invoke-direct {v7, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda65;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v1

    .line 1074
    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x2

    new-array v2, v1, [Landroid/view/View;

    const-string v3, "SUNRISE"

    const-string v1, "time 6"

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$TimePreset;

    invoke-direct {v7, p0, v1}, Lcom/openiv/gtavloader/NSMenuService$TimePreset;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v4

    const-string v3, "SUNSET"

    const-string v1, "time 18"

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$TimePreset;

    invoke-direct {v7, p0, v1}, Lcom/openiv/gtavloader/NSMenuService$TimePreset;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-direct {p0, v3, v5, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1079
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    const-string v1, "EXPLODE"

    const-string v2, "DETONATE"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1080
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    new-array v1, v6, [Landroid/view/View;

    .line 1081
    const-string v2, "CLEAR VEHICLES"

    const-string v3, "CLEAR CARS"

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda66;

    invoke-direct {v3, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda66;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v5, -0x48e7b

    invoke-direct {p0, v2, v5, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    aput-object v2, v1, v4

    .line 1080
    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1082
    return-void
.end method

.method private refresh()V
    .locals 4

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 1246
    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 1247
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-eqz v0, :cond_1

    const-string v0, "engine: ok"

    const-string v1, "engine: ok"

    goto :goto_0

    :cond_1
    const-string v0, "engine: waiting\u2026"

    const-string v1, "engine: waiting\u2026"

    :goto_0
    invoke-static {v0, v1}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1248
    iget v1, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I

    if-ltz v1, :cond_2

    const-string v1, "  player: "

    const-string v2, "  player: "

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, ""

    .line 1249
    :goto_1
    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->status:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1251
    :cond_3
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsRefreshBridgeLabel()V

    return-void
.end method

.method private renderCustomVehiclesPage()V
    .locals 16

    .line 923
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 925
    const-string v1, "\u2190 ALL CATEGORIES"

    const-string v2, "\u2190 ALL CATEGORIES"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda40;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda40;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    const v3, -0xc4c5

    invoke-direct {v0, v1, v3, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 930
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 931
    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 933
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    const-string v4, "ADD YOUR VEHICLE TO THE LIST"

    const-string v5, "ADD CUSTOM CAR TO LIST"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 935
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 936
    const-string v4, "Name (e.g. Lada Vesta)"

    const-string v5, "Title (e.g. Lada Vesta)"

    invoke-static {v4, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 937
    const v4, -0x7f0b0901

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 938
    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 939
    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v1, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 940
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 941
    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    invoke-virtual {v1, v9, v11, v12, v13}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 943
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 944
    const v11, 0x52000000

    invoke-virtual {v9, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 945
    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 946
    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v12}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    const v14, 0x33ffffff

    invoke-virtual {v9, v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 947
    invoke-static {v1}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 949
    new-instance v9, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda41;

    invoke-direct {v9, v0, v1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda41;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v1, v9}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 955
    iget-object v9, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 957
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 958
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    invoke-direct {v13, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 959
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 961
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 962
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 963
    const/16 v13, 0x10

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 965
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 966
    const-string v15, "Model code (e.g. vesta)"

    const-string v3, "Model code (e.g. vesta)"

    invoke-static {v15, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 967
    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 968
    invoke-virtual {v13, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 969
    invoke-virtual {v13, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 970
    invoke-virtual {v13, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 971
    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    invoke-virtual {v13, v3, v4, v5, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 973
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 974
    invoke-virtual {v3, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 975
    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 976
    invoke-direct {v0, v12}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 977
    invoke-static {v13}, Lcom/openiv/gtavloader/ui/NSRedStyle;->input(Landroid/view/View;)V

    .line 979
    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;

    invoke-direct {v3, v0, v13}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda42;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;)V

    invoke-virtual {v13, v3}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 986
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v9, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    const-string v3, "\u2795 ADD"

    const-string v5, "\u2795 ADD"

    invoke-static {v3, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda43;

    invoke-direct {v5, v0, v1, v13}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda43;-><init>(Lcom/openiv/gtavloader/NSMenuService;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const v1, -0xc4c5

    invoke-direct {v0, v3, v1, v5}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 1003
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1004
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1005
    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1006
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1008
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1010
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SAVED VEHICLES ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SAVED CARS ("

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1012
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x1

    if-eqz v1, :cond_0

    .line 1013
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1014
    const-string v3, "List is empty. Enter a model above and tap [ADD]."

    const-string v4, "List is empty. Enter model above and tap [ADD]."

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1015
    const v3, -0x470b0901

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1016
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1017
    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v4

    invoke-virtual {v1, v9, v3, v9, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1018
    iget-object v3, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1019
    goto/16 :goto_1

    .line 1020
    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v5, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_1

    .line 1021
    nop

    .line 1022
    iget-object v5, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    .line 1024
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1025
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1026
    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1027
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    invoke-virtual {v7, v9, v14, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1029
    iget-object v13, v5, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    iget-object v14, v5, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\ud83d\ude97 "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " ("

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v13, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda44;

    invoke-direct {v13, v0, v5}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda44;-><init>(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    invoke-direct {v0, v11, v2, v13}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 1033
    const/high16 v11, 0x41200000    # 10.0f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1034
    const/16 v11, 0x13

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1035
    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    invoke-direct {v0, v8}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v14

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v15

    invoke-virtual {v5, v11, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1037
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda45;

    invoke-direct {v5, v0, v1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda45;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const-string v11, "\u2715"

    const v13, -0x48e7b

    invoke-direct {v0, v11, v13, v5}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 1044
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1045
    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v15

    invoke-direct {v0, v10}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v11

    invoke-virtual {v5, v13, v14, v15, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1046
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1047
    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1048
    invoke-virtual {v7, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1050
    iget-object v5, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1020
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1054
    :cond_1
    :goto_1
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    const-string v3, "RESET"

    const-string v4, "RESET"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1055
    const-string v1, "\ud83d\udd04 RESTORE DEFAULT ADD-ONS"

    const-string v3, "\ud83d\udd04 RESTORE DEFAULT ADD-ON CARS"

    invoke-static {v1, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda46;

    invoke-direct {v3, v0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda46;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 1060
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1061
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1062
    return-void
.end method

.method private renderVehicleBody()V
    .locals 16

    .line 751
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    .line 752
    :cond_0
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 754
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    const/16 v2, 0x3a

    const v3, -0xc4c5

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    const/4 v10, -0x2

    const/4 v11, 0x0

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 755
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    const-string v12, "FOUND IN DATABASE"

    const-string v13, "FOUND IN DATABASE"

    invoke-static {v12, v13}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 756
    nop

    .line 757
    nop

    .line 760
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    .line 761
    iget-object v15, v14, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    iget-object v7, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v15, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, v14, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    iget-object v15, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v7, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 762
    :cond_1
    add-int/lit8 v12, v12, 0x1

    .line 763
    iget-object v7, v14, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2b50 "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda19;

    invoke-direct {v7, v0, v14}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda19;-><init>(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    invoke-direct {v0, v4, v3, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 764
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 765
    if-nez v13, :cond_2

    .line 766
    new-array v7, v11, [Landroid/view/View;

    invoke-direct {v0, v7}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 767
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 769
    :cond_2
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 770
    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 771
    invoke-virtual {v13, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 772
    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 773
    const/4 v13, 0x0

    .line 776
    :cond_3
    :goto_1
    goto :goto_0

    .line 779
    :cond_4
    sget-object v1, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_b

    aget-object v7, v1, v4

    .line 780
    const/4 v14, 0x1

    :goto_3
    array-length v15, v7

    if-ge v14, v15, :cond_9

    .line 781
    aget-object v15, v7, v14

    .line 782
    invoke-virtual {v15, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 783
    invoke-virtual {v15, v11, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 784
    add-int/2addr v5, v9

    invoke-virtual {v15, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 786
    iget-object v15, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v5, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    iget-object v9, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    invoke-virtual {v15, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 787
    :cond_5
    add-int/lit8 v12, v12, 0x1

    .line 788
    new-instance v9, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;

    invoke-direct {v9, v0, v5}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda20;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const v5, -0x1

    invoke-direct {v0, v2, v5, v9}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    .line 789
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 790
    if-nez v13, :cond_6

    .line 791
    new-array v5, v11, [Landroid/view/View;

    invoke-direct {v0, v5}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 792
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v13, v5

    goto :goto_4

    .line 794
    :cond_6
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 795
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v15

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 796
    invoke-virtual {v13, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 797
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 798
    const/4 v13, 0x0

    .line 801
    :cond_7
    :goto_4
    const/16 v2, 0x28

    if-lt v12, v2, :cond_8

    goto :goto_5

    .line 780
    :cond_8
    add-int/lit8 v14, v14, 0x1

    const/16 v2, 0x3a

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v9, 0x1

    goto :goto_3

    :cond_9
    const/16 v2, 0x28

    .line 803
    :goto_5
    if-lt v12, v2, :cond_a

    goto :goto_6

    .line 779
    :cond_a
    add-int/lit8 v4, v4, 0x1

    const/16 v2, 0x3a

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v9, 0x1

    goto :goto_2

    .line 805
    :cond_b
    :goto_6
    if-eqz v13, :cond_c

    .line 806
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 808
    :cond_c
    if-nez v12, :cond_d

    .line 809
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 810
    const-string v2, "Tap [SPAWN] to call the model directly: "

    const-string v3, "Tap [SPAWN] to spawn model directly: "

    invoke-static {v2, v3}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/openiv/gtavloader/NSMenuService;->vehSearchQuery:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    const v2, -0x470b0901

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 812
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 813
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    invoke-virtual {v1, v11, v3, v11, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 814
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 816
    :cond_d
    return-void

    .line 819
    :cond_e
    iget v1, v0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    if-ne v1, v10, :cond_f

    .line 820
    invoke-direct/range {p0 .. p0}, Lcom/openiv/gtavloader/NSMenuService;->renderCustomVehiclesPage()V

    .line 821
    return-void

    .line 824
    :cond_f
    iget v1, v0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    if-ltz v1, :cond_13

    iget v1, v0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    sget-object v2, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_13

    .line 825
    sget-object v1, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    iget v2, v0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    aget-object v1, v1, v2

    aget-object v1, v1, v11

    invoke-direct {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->getCategoryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 827
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 829
    const-string v1, "\u2190 ALL CATEGORIES"

    const-string v2, "\u2190 ALL CATEGORIES"

    invoke-static {v1, v2}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda21;

    invoke-direct {v2, v0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda21;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {v0, v1, v3, v2}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 833
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 834
    iget-object v2, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 836
    nop

    .line 837
    sget-object v1, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    iget v2, v0, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    aget-object v1, v1, v2

    .line 838
    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_7
    array-length v4, v1

    if-ge v2, v4, :cond_11

    .line 839
    aget-object v4, v1, v2

    .line 840
    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 841
    invoke-virtual {v4, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 842
    const/4 v12, 0x1

    add-int/2addr v7, v12

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 844
    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda22;

    invoke-direct {v7, v0, v4}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda22;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    const v4, -0x1

    invoke-direct {v0, v9, v4, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v7

    .line 845
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 846
    if-nez v3, :cond_10

    .line 847
    new-array v3, v11, [Landroid/view/View;

    invoke-direct {v0, v3}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 848
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    .line 850
    :cond_10
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 851
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 852
    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 853
    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    const/4 v3, 0x0

    .line 838
    :goto_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 857
    :cond_11
    if-eqz v3, :cond_12

    .line 858
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 860
    :cond_12
    goto/16 :goto_d

    .line 862
    :cond_13
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    const-string v2, "\u2b50 MY VEHICLES (ADD-ON)"

    const-string v4, "\u2b50 MY ADD-ON CARS"

    invoke-static {v2, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 864
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2795 MANAGE VEHICLE LIST ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u2795 MANAGE CAR LIST ("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda23;

    invoke-direct {v4, v0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda23;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-direct {v0, v1, v3, v4}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    .line 868
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 869
    iget-object v3, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 871
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    .line 872
    nop

    .line 873
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    .line 874
    iget-object v5, v4, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\ud83d\ude97 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda24;

    invoke-direct {v7, v0, v4}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda24;-><init>(Lcom/openiv/gtavloader/NSMenuService;Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;)V

    const v4, -0x1

    invoke-direct {v0, v5, v4, v7}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 875
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 876
    if-nez v3, :cond_14

    .line 877
    new-array v3, v11, [Landroid/view/View;

    invoke-direct {v0, v3}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 878
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    .line 880
    :cond_14
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 881
    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 882
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 884
    const/4 v3, 0x0

    .line 886
    :goto_a
    goto :goto_9

    .line 887
    :cond_15
    if-eqz v3, :cond_16

    .line 888
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 892
    :cond_16
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    const-string v3, "VEHICLE CATEGORIES"

    const-string v4, "VEHICLE CATEGORIES"

    invoke-static {v3, v4}, Lcom/openiv/gtavloader/L10n;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 894
    nop

    .line 895
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_b
    sget-object v4, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    array-length v4, v4

    if-ge v1, v4, :cond_18

    .line 896
    nop

    .line 897
    sget-object v4, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    aget-object v4, v4, v1

    aget-object v4, v4, v11

    invoke-direct {v0, v4}, Lcom/openiv/gtavloader/NSMenuService;->getCategoryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 898
    sget-object v5, Lcom/openiv/gtavloader/NSMenuService;->VEH_CATEGORIES:[[Ljava/lang/String;

    aget-object v5, v5, v1

    array-length v5, v5

    const/4 v7, 0x1

    sub-int/2addr v5, v7

    .line 900
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " ("

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda25;

    invoke-direct {v5, v0, v1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda25;-><init>(Lcom/openiv/gtavloader/NSMenuService;I)V

    const v9, -0x1

    invoke-direct {v0, v4, v9, v5}, Lcom/openiv/gtavloader/NSMenuService;->chip(Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    .line 904
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 905
    if-nez v3, :cond_17

    .line 906
    new-array v3, v11, [Landroid/view/View;

    invoke-direct {v0, v3}, Lcom/openiv/gtavloader/NSMenuService;->row([Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 907
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v12, 0x41000000    # 8.0f

    goto :goto_c

    .line 909
    :cond_17
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 910
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 911
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 912
    iget-object v4, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    const/4 v3, 0x0

    .line 895
    :goto_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 916
    :cond_18
    if-eqz v3, :cond_19

    .line 917
    iget-object v1, v0, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 920
    :cond_19
    :goto_d
    return-void
.end method

.method private varargs row([Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    invoke-virtual {v0, v1, v1, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p1, v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v6

    add-int/lit8 v7, v2, -0x1

    if-ge v3, v7, :cond_0

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_0
    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private saveCustomVehicles()V
    .locals 5

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 184
    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->customVehicles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;

    .line 185
    iget-object v3, v2, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/openiv/gtavloader/NSMenuService$CustomVehicle;->model:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    goto :goto_0

    .line 187
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 190
    :try_start_0
    const-string v1, "bhai_trainer"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/openiv/gtavloader/NSMenuService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 191
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "custom_vehicles_list"

    .line 192
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 193
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 194
    :catchall_0
    move-exception v1

    :goto_1
    nop

    .line 197
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/custom_vehicles.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 198
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 199
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 200
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 202
    :cond_1
    new-instance v2, Ljava/io/OutputStreamWriter;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 203
    :try_start_2
    const-string v1, "# List of your custom GTA V vehicles (Format: Name:model)\n"

    invoke-virtual {v2, v1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 204
    invoke-virtual {v2, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 205
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V

    new-instance v1, Ljava/io/File;

    const-string v3, "/sdcard/Android/data/com.thegwchr.fuzzy/files/game/custom_vehicles.txt"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/NSFileAccess;->file(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    .line 202
    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_5
    invoke-static {v0, v1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticBackport0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 206
    :catchall_3
    move-exception v0

    :goto_3
    nop

    .line 207
    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x7f0b0901

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private sectionTight(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/openiv/gtavloader/NSMenuService;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private selectPage(I)V
    .locals 10

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    return-void

    :cond_1
    const/4 v7, 0x0

    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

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

    nop

    nop

    nop

    nop

    nop

    if-eqz v0, :cond_3

    const/4 v7, 0x1

    const/4 v0, 0x3

    const/4 v0, 0x4

    if-eq v0, p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/4 p1, 0x0

    :cond_3
    :goto_0
    move-object v5, p0

    move v6, p1

    move-object v1, v5

    move v2, v6

    iput v2, v1, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/openiv/gtavloader/NSMenuService;->nsR2PageCached:Z

    iget-boolean v0, v1, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-nez v0, :cond_4

    return-void

    :cond_4
    iget-object v0, v1, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    iget-object v0, v1, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/openiv/gtavloader/NSMenuService;->nsBridgeLabel:Landroid/widget/TextView;

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/openiv/gtavloader/NSMenuService;->vehContainer:Landroid/widget/LinearLayout;

    if-nez v2, :cond_5

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pagePlayer()V

    goto :goto_1

    :cond_5
    const/4 v0, 0x1

    if-ne v2, v0, :cond_6

    const/4 v2, -0x1

    iput v2, v1, Lcom/openiv/gtavloader/NSMenuService;->currentVehCategory:I

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pageVehicle()V

    goto :goto_1

    :cond_6
    const/4 v0, 0x2

    if-ne v2, v0, :cond_7

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pageWorld()V

    goto :goto_1

    :cond_7
    const/4 v0, 0x4

    if-ne v2, v0, :cond_8

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pageSkin()V

    goto :goto_1

    :cond_8
    const/4 v0, 0x5

    if-ne v2, v0, :cond_9

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pageSettings()V

    goto :goto_1

    :cond_9
    const/4 v0, 0x6

    if-ne v2, v0, :cond_a

    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pagePlayer()V

    goto :goto_1

    :cond_a
    invoke-direct {v1}, Lcom/openiv/gtavloader/NSMenuService;->pageTeleport()V

    :goto_1
    iget-object v2, v1, Lcom/openiv/gtavloader/NSMenuService;->pageScroll:Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {v2, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    iget v2, v1, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    iget-object v3, v1, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_e

    const/4 v4, 0x0

    :cond_b
    const v0, 0xf70000

    add-int v0, v0, v4

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d

    check-cast v0, Landroid/widget/TextView;

    if-ne v4, v2, :cond_c

    const/4 v5, 0x1

    invoke-static {v0, v5}, Lcom/openiv/gtavloader/ui/NSRedStyle;->tab(Landroid/widget/TextView;Z)V

    goto/16 :goto_2

    :cond_c
    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/openiv/gtavloader/ui/NSRedStyle;->tab(Landroid/widget/TextView;Z)V

    :cond_d
    :goto_2
    add-int/lit8 v4, v4, 0x1

    const/4 v0, 0x7

    if-lt v4, v0, :cond_b

    :cond_e
    iget-object v3, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_10

    const v0, 0xf70004

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_10

    check-cast v4, Landroid/widget/TextView;

    const/4 v0, 0x1

    if-eqz v7, :cond_f

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    const v0, -0x777778

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_3

    :cond_f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_10
    :goto_3
    sget v0, Lcom/openiv/gtavloader/NSMenuService;->NOTIFICATION_ID:I

    iput v0, v1, Lcom/openiv/gtavloader/NSMenuService;->nsR2CachedMode:I

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/openiv/gtavloader/NSMenuService;->nsR2PageCached:Z

    return-void

    nop

    .array-data 1
        0x75t
        0x73t
        0x65t
        0x72t
        0x64t
        0x61t
        0x74t
        0x61t
    .end array-data

    .array-data 1
        0x6et
        0x73t
        0x5ft
        0x73t
        0x74t
        0x6ft
        0x72t
        0x79t
        0x5ft
        0x64t
        0x6ct
        0x63t
        0x6ct
        0x69t
        0x73t
        0x74t
        0x2et
        0x78t
        0x6dt
        0x6ct
    .end array-data
.end method

.method private send(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsCamAllow(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "fcmt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "fcm0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    .line 1226
    :cond_3
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->log:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1227
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-nez v0, :cond_4

    .line 1228
    invoke-static {p0}, Lcom/openiv/gtavloader/ShellExecutor;->ensureAgentAttached(Landroid/content/Context;)V

    .line 1230
    :cond_4
    new-instance v0, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda15;-><init>(Lcom/openiv/gtavloader/NSMenuService;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/openiv/gtavloader/Bridge;->send(Ljava/lang/String;Lcom/openiv/gtavloader/Bridge$Callback;)V

    .line 1243
    return-void
.end method

.method public static setGameVisible(Z)V
    .locals 1

    sput-boolean p0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    invoke-static {p0}, Lcom/openiv/gtavloader/Bridge;->setGameVisible(Z)V

    sget-object v0, Lcom/openiv/gtavloader/NSMenuService;->nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsHideCameraHud()V

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStop()V

    :cond_0
    if-eqz p0, :cond_1

    invoke-direct {v0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedInit()V

    :cond_1
    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSMenuService;->setOverlayVisible(Z)V

    :cond_2
    return-void
.end method

.method private setOverlayVisible(Z)V
    .locals 4

    .line 459
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    const-string v1, "NS_DEBUG"

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 463
    :cond_0
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->overlayVisible:Z

    if-ne v0, p1, :cond_1

    return-void

    .line 464
    :cond_1
    iput-boolean p1, p0, Lcom/openiv/gtavloader/NSMenuService;->overlayVisible:Z

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setOverlayVisible -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    const/16 v0, 0x8

    if-eqz p1, :cond_3

    .line 468
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 469
    iget-boolean p1, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 470
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 471
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 473
    :cond_2
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 474
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 477
    :cond_3
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 478
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->knob:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 479
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 480
    iget-boolean p1, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-eqz p1, :cond_4

    .line 481
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->closePanel()V

    .line 484
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->sink()V

    .line 485
    return-void

    .line 460
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setOverlayVisible early return: root="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " attached="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    return-void
.end method

.method private sink()V
    .locals 3

    .line 533
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 535
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/openiv/gtavloader/NSMenuService;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 536
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 537
    return-void

    .line 533
    :cond_1
    :goto_1
    return-void
.end method

.method private tick()V
    .locals 4

    .line 1157
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->checkVisibilityAndStateAsync()V

    .line 1158
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/openiv/gtavloader/NSMenuService$$ExternalSyntheticLambda39;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-nez v2, :cond_0

    const-wide/16 v2, 0x1388

    goto :goto_0

    :cond_0
    iget-boolean v2, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-nez v2, :cond_1

    const-wide/16 v2, 0x3e8

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x7d0

    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1159
    return-void
.end method

.method private toggle()V
    .locals 1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->closePanel()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsAutoCamOpenPending:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsAutoCamOpenPending:Z

    const-string v0, "fcm0"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->openPanel()V

    :cond_2
    return-void
.end method


# virtual methods
.method public nsAddMoney()V
    .locals 1

    const-string v0, "money"

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method public nsAddMoneyFor(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mon"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method public nsHidePhotoNotice()V
    .locals 3

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNoticeTimer:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNoticeTimer:Ljava/lang/Runnable;

    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNotice:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsPhotoNotice:Landroid/view/View;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    :cond_1
    :goto_0
    return-void
.end method

.method public nsHudChange(I)V
    .locals 4

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudValue(I)I

    move-result v1

    if-eqz p1, :cond_2

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "ns_background"

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    if-ne p1, v2, :cond_1

    xor-int/lit8 v1, v1, 0x1

    const-string v2, "ns_layout_slanted"

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x3

    const-string v2, "ns_size"

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x8

    const-string v2, "ns_style_r53"

    :goto_0
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsHud:Lcom/openiv/gtavloader/NSSpeedHud;

    invoke-virtual {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudRefreshLabels()V

    return-void
.end method

.method public nsHudRefreshLabels()V
    .locals 4

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    :cond_0
    const v2, 0xf70250

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    check-cast v2, Landroid/widget/TextView;

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    :cond_2
    return-void
.end method

.method public nsMoneyMenu()V
    .locals 2

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string v0, "\u2039 BACK TO PLAYER"

    const-string v1, "moneyback"

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "MICHAEL +$100K"

    const-string v1, "mon0"

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "FRANKLIN +$100K"

    const-string v1, "mon1"

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "TREVOR +$100K"

    const-string v1, "mon2"

    invoke-direct {p0, v0, v1}, Lcom/openiv/gtavloader/NSMenuService;->customButton(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->page:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public nsR18PostSpeed(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public nsR18ShowSpeed(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedPending:Z

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->nsHudUpdate(Ljava/lang/String;)V

    return-void
.end method

.method public nsR18Tick(Ljava/lang/Runnable;)V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->reset()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    return-void

    :cond_0
    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->read()I

    move-result v0

    if-ltz v0, :cond_2

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudNativeUpdate(I)V

    const-wide/16 v1, 0x21

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->reset()V

    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    const-wide/16 v1, 0xc8

    :goto_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    return-void

    return-void

    return-void

    return-void
.end method

.method public nsRecoveryResult(Ljava/lang/String;)V
    .locals 4

    sget-object v0, Lcom/openiv/gtavloader/NSMenuService;->nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

    if-ne v0, p0, :cond_4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedPending:Z

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsR2PageCached:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/openiv/gtavloader/NSMenuService;->mLastPlayerId:I

    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->lambda$checkVisibilityAndStateAsync$58(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    :cond_0
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->mEngineOk:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    if-eqz v0, :cond_1

    const-string v1, "fcm0"

    invoke-direct {p0, v1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    const-string v1, "Bridge responding; camera reset requested"

    goto :goto_0

    :cond_1
    const-string v1, "Trainer recovery: bridge responding"

    goto :goto_0

    :cond_2
    move-object v1, p1

    if-nez v1, :cond_3

    const-string v1, "Trainer recovery failed"

    :cond_3
    :goto_0
    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    if-nez v0, :cond_4

    new-instance v0, Lcom/openiv/gtavloader/NSR18Tick;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSR18Tick;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method

.method public nsRestartTrainer()V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryUi:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsRefreshBridgeLabel()V

    new-instance v0, Lcom/openiv/gtavloader/NSRecovery;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSRecovery;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    invoke-static {v0}, Lcom/openiv/gtavloader/Bridge;->nsRecover(Lcom/openiv/gtavloader/Bridge$Callback;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "err recovery unavailable"

    invoke-virtual {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->nsRecoveryResult(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    :cond_1
    return-void
.end method

.method public nsRunCustomCommand(Ljava/lang/String;)V
    .locals 1

    const-string v0, "moneyback"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    return-void
.end method

.method public nsSuperGod(Z)V
    .locals 1

    sput-boolean p1, Lcom/openiv/gtavloader/NSMenuService;->nsSuperEnabled:Z

    if-eqz p1, :cond_0

    const-string v0, "invincible 2"

    goto :goto_0

    :cond_0
    const-string v0, "invincible 3"

    :goto_0
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void
.end method

.method public nsToggleSpeed()V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedLabel:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const v2, -0x1

    if-eqz v0, :cond_0

    const v2, -0xff3500

    :cond_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    if-nez v0, :cond_3

    invoke-static {}, Lcom/openiv/gtavloader/NSNativeSpeed;->reset()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    if-nez v0, :cond_4

    new-instance v0, Lcom/openiv/gtavloader/NSR18Tick;

    invoke-direct {v0, p0}, Lcom/openiv/gtavloader/NSR18Tick;-><init>(Lcom/openiv/gtavloader/NSMenuService;)V

    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeedTick:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method

.method public nsVehicleGod(Z)V
    .locals 1

    sput-boolean p1, Lcom/openiv/gtavloader/NSMenuService;->nsVehicleEnabled:Z

    if-eqz p1, :cond_0

    const-string v0, "invincible 4"

    goto :goto_0

    :cond_0
    const-string v0, "invincible 5"

    :goto_0
    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->send(Ljava/lang/String;)V

    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void
.end method

.method public nsWantedTick(Ljava/lang/Runnable;)V
    .locals 5

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedPoll:Ljava/lang/Runnable;

    if-ne v0, p1, :cond_3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/openiv/gtavloader/NSMenuService;->nsGameVisible:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsCameraRecoveryNeeded:Z

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedLast:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedHide()V

    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->checkVisibilityAndStateAsync()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedHide()V

    :goto_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    const-wide/16 v1, 0x44c

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStop()V

    :cond_3
    return-void
.end method

.method public nsWantedToggle()V
    .locals 3

    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsWantedEnabled:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ns_wanted_lighting"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStart()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStop()V

    :goto_0
    iget v0, p0, Lcom/openiv/gtavloader/NSMenuService;->currentPage:I

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->selectPage(I)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 211
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 221
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 222
    nop

    nop

    nop

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->createNotification()V

    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->trainerWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_0
    iput-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    .line 226
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->lambda$renderVehicleBody$22(Ljava/lang/String;)V

    nop

    nop

    nop

    nop

    nop

    nop

    .line 228
    return-void
.end method

.method public onDestroy()V
    .locals 2

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsWantedStop()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->nsSpeed:Z

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHudHide()V

    invoke-direct {p0}, Lcom/openiv/gtavloader/NSMenuService;->nsHideCameraHud()V

    const/4 v0, 0x0

    sput-object v0, Lcom/openiv/gtavloader/NSMenuService;->nsOverlayInstance:Lcom/openiv/gtavloader/NSMenuService;

    .line 232
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 233
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lcom/openiv/gtavloader/NSMenuService;->disableInputFocus(Landroid/view/View;)V

    .line 234
    iget-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 236
    :try_start_0
    iget-object v0, p0, Lcom/openiv/gtavloader/NSMenuService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/openiv/gtavloader/NSMenuService;->root:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 237
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 239
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->attached:Z

    .line 240
    iput-boolean v0, p0, Lcom/openiv/gtavloader/NSMenuService;->open:Z

    .line 241
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 242
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 216
    const/4 p1, 0x2

    return p1
.end method
