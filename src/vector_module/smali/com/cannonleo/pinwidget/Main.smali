.class public Lcom/cannonleo/pinwidget/Main;
.super Ljava/lang/Object;
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .registers 9
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;
    const-string v1, "com.google.android.googlequicksearchbox"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :isgoogle
    const-string v1, "com.google.android.apps.bard"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :notgoogle
    :isgoogle
    invoke-static {}, Lcom/cannonleo/pinwidget/Spoof;->apply()V
    return-void
    :notgoogle
    const-string v1, "android"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :notandroid
    :try_start4
    const-string v1, "com.android.server.am.ActivityManagerService"
    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;
    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v1
    const-string v2, "startService"
    new-instance v3, Lcom/cannonleo/pinwidget/StartServiceHook;
    invoke-direct {v3}, Lcom/cannonleo/pinwidget/StartServiceHook;-><init>()V
    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    const-string v1, "CLPinWidget"
    const-string v2, "system_server startService hook installed"
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end4
    .catchall {:try_start4 .. :try_end4} :fail4
    return-void
    :fail4
    move-exception v1
    const-string v2, "CLPinWidget"
    const-string v3, "system_server hook failed"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
    :notandroid
    const-string v1, "com.miui.voiceassist"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :notva
    :try_start5
    const-string v1, "com.xiaomi.voiceassistant.VoiceService"
    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;
    const-string v3, "onStartCommand"
    const/4 v4, 0x4
    new-array v4, v4, [Ljava/lang/Object;
    const-class v5, Landroid/content/Intent;
    const/4 v6, 0x0
    aput-object v5, v4, v6
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v6, 0x1
    aput-object v5, v4, v6
    const/4 v6, 0x2
    aput-object v5, v4, v6
    new-instance v5, Lcom/cannonleo/pinwidget/VaHook;
    invoke-direct {v5}, Lcom/cannonleo/pinwidget/VaHook;-><init>()V
    const/4 v6, 0x3
    aput-object v5, v4, v6
    invoke-static {v1, v2, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    const-string v1, "CLPinWidget"
    const-string v2, "Xiao Ai VoiceService hook installed"
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end5
    .catchall {:try_start5 .. :try_end5} :fail5
    return-void
    :fail5
    move-exception v1
    const-string v2, "CLPinWidget"
    const-string v3, "Xiao Ai hook install failed"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
    :notva

    const-string v1, "com.miui.player"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :home
    const-class v0, Landroid/app/Activity;
    const-string v1, "onResume"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/Object;
    new-instance v3, Lcom/cannonleo/pinwidget/Hook;
    invoke-direct {v3}, Lcom/cannonleo/pinwidget/Hook;-><init>()V
    const/4 v4, 0x0
    aput-object v3, v2, v4
    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    goto :done

    :home
    const-string v1, "com.miui.home"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :sysui
    const-class v0, Landroid/appwidget/AppWidgetProviderInfo;
    const/4 v2, 0x2
    new-array v2, v2, [Ljava/lang/Object;
    const-class v3, Landroid/os/Parcel;
    const/4 v4, 0x0
    aput-object v3, v2, v4
    new-instance v3, Lcom/cannonleo/pinwidget/ResizeHook;
    invoke-direct {v3}, Lcom/cannonleo/pinwidget/ResizeHook;-><init>()V
    const/4 v4, 0x1
    aput-object v3, v2, v4
    invoke-static {v0, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookConstructor(Ljava/lang/Class;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    goto :done

    :sysui
    const-string v1, "com.android.systemui"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :done
    :try_start3
    const-class v0, Landroid/app/Application;
    const-string v1, "onCreate"
    const/4 v2, 0x1
    new-array v2, v2, [Ljava/lang/Object;
    new-instance v3, Lcom/cannonleo/pinwidget/AppHook;
    invoke-direct {v3}, Lcom/cannonleo/pinwidget/AppHook;-><init>()V
    const/4 v4, 0x0
    aput-object v3, v2, v4
    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end3
    .catchall {:try_start3 .. :try_end3} :fail3
    goto :after3
    :fail3
    move-exception v0
    :after3
    :try_start
    const-string v0, "com.miui.systemui.notification.NotificationSettingsManager"
    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;
    const-string v2, "canShowOnKeyguard"
    const/4 v3, 0x4
    new-array v3, v3, [Ljava/lang/Object;
    const-class v4, Landroid/content/Context;
    const/4 v5, 0x0
    aput-object v4, v3, v5
    const-class v4, Ljava/lang/String;
    const/4 v5, 0x1
    aput-object v4, v3, v5
    const/4 v5, 0x2
    aput-object v4, v3, v5
    new-instance v4, Lcom/cannonleo/pinwidget/KeyguardHook;
    invoke-direct {v4}, Lcom/cannonleo/pinwidget/KeyguardHook;-><init>()V
    const/4 v5, 0x3
    aput-object v4, v3, v5
    invoke-static {v0, v1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end
    .catchall {:try_start .. :try_end} :fail
    :try_start2
    const-string v0, "com.android.systemui.controlcenter.shade.MiuiCarrierTextLayout"
    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;
    const-string v2, "onMeasure"
    const/4 v3, 0x3
    new-array v3, v3, [Ljava/lang/Object;
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v5, 0x0
    aput-object v4, v3, v5
    const/4 v5, 0x1
    aput-object v4, v3, v5
    new-instance v4, Lcom/cannonleo/pinwidget/CarrierHook;
    invoke-direct {v4}, Lcom/cannonleo/pinwidget/CarrierHook;-><init>()V
    const/4 v5, 0x2
    aput-object v4, v3, v5
    invoke-static {v0, v1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end2
    .catchall {:try_start2 .. :try_end2} :fail
    goto :done
    :fail
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "keyguard hook failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
