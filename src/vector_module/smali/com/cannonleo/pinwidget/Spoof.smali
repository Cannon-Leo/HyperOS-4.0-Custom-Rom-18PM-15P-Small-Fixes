.class public Lcom/cannonleo/pinwidget/Spoof;
.super Ljava/lang/Object;

.method private static set(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    :try_start
    const-class v0, Landroid/os/Build;
    invoke-static {v0, p0, p1}, Lde/robv/android/xposed/XposedHelpers;->setStaticObjectField(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    invoke-static {v1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method

.method public static apply()V
    .registers 2
    const-string v0, "MANUFACTURER"
    const-string v1, "Google"
    invoke-static {v0, v1}, Lcom/cannonleo/pinwidget/Spoof;->set(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "BRAND"
    const-string v1, "google"
    invoke-static {v0, v1}, Lcom/cannonleo/pinwidget/Spoof;->set(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "MODEL"
    const-string v1, "Pixel 9 Pro"
    invoke-static {v0, v1}, Lcom/cannonleo/pinwidget/Spoof;->set(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "DEVICE"
    const-string v1, "caiman"
    invoke-static {v0, v1}, Lcom/cannonleo/pinwidget/Spoof;->set(Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "PRODUCT"
    const-string v1, "caiman"
    invoke-static {v0, v1}, Lcom/cannonleo/pinwidget/Spoof;->set(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {}, Lcom/cannonleo/pinwidget/Spoof;->hookProps()V
    const-string v0, "CLPinWidget"
    const-string v1, "Google app spoofed as Pixel 9 Pro"
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static hookProps()V
    .registers 6
    :try_start
    const-string v0, "android.os.SystemProperties"
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    const-string v1, "get"
    const/4 v2, 0x2
    new-array v2, v2, [Ljava/lang/Object;
    const-class v3, Ljava/lang/String;
    const/4 v4, 0x0
    aput-object v3, v2, v4
    new-instance v4, Lcom/cannonleo/pinwidget/PropHook;
    invoke-direct {v4}, Lcom/cannonleo/pinwidget/PropHook;-><init>()V
    const/4 v5, 0x1
    aput-object v4, v2, v5
    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    const/4 v2, 0x3
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v5, 0x0
    aput-object v3, v2, v5
    const/4 v5, 0x1
    aput-object v3, v2, v5
    const/4 v5, 0x2
    aput-object v4, v2, v5
    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "prop hook failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
