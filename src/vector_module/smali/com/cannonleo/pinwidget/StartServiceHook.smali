.class public Lcom/cannonleo/pinwidget/StartServiceHook;
.super Lde/robv/android/xposed/XC_MethodHook;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 9
    :try_start
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;
    if-eqz v0, :end
    array-length v1, v0
    const/4 v2, 0x0
    const/4 v3, 0x0
    :loop
    if-ge v2, v1, :found
    aget-object v4, v0, v2
    instance-of v5, v4, Landroid/content/Intent;
    if-eqz v5, :next
    move-object v3, v4
    check-cast v3, Landroid/content/Intent;
    goto :found
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :found
    if-eqz v3, :end
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v4
    if-eqz v4, :end
    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v5
    const-string v6, "com.xiaomi.voiceassistant.VoiceService"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :end
    const-string v5, "voice_assist_start_from_key"
    invoke-virtual {v3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const-string v6, "long_press_fullscreen_gesture_line"
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :end
    iget-object v5, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    const-string v6, "mContext"
    invoke-static {v5, v6}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/content/Context;
    new-instance v6, Landroid/content/Intent;
    const-string v7, "com.cannonleo.CTS_TRIGGER"
    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v7, "com.android.systemui"
    invoke-virtual {v6, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    invoke-virtual {v5, v6}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    invoke-virtual {p1, v4}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    const-string v6, "CLPinWidget"
    const-string v7, "Gesture bar long press redirected to Circle to Search"
    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catch
    :end
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "start service hook failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
