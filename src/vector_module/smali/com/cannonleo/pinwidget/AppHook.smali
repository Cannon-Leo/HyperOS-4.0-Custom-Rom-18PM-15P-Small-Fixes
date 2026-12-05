.class public Lcom/cannonleo/pinwidget/AppHook;
.super Lde/robv/android/xposed/XC_MethodHook;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V
    return-void
.end method

.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    :try_start
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    check-cast v0, Landroid/content/Context;
    new-instance v1, Landroid/content/IntentFilter;
    const-string v2, "com.cannonleo.CTS_TRIGGER"
    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    new-instance v2, Lcom/cannonleo/pinwidget/CtsReceiver;
    invoke-direct {v2}, Lcom/cannonleo/pinwidget/CtsReceiver;-><init>()V
    const/4 v3, 0x2
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    const-string v3, "CLPinWidget"
    const-string v4, "CTS receiver registered in SystemUI"
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "CTS receiver failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
