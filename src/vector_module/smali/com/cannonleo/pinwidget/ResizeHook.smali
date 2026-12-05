.class public Lcom/cannonleo/pinwidget/ResizeHook;
.super Lde/robv/android/xposed/XC_MethodHook;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V
    return-void
.end method

.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    :try_start
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;
    iget-object v1, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;
    if-eqz v1, :end
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "com.miui.player"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :end
    const/4 v1, 0x3
    iput v1, v0, Landroid/appwidget/AppWidgetProviderInfo;->resizeMode:I
    const/4 v1, 0x0
    iput v1, v0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeWidth:I
    iput v1, v0, Landroid/appwidget/AppWidgetProviderInfo;->maxResizeHeight:I
    :try_end
    .catchall {:try_start .. :try_end} :catch
    :end
    return-void
    :catch
    move-exception v0
    return-void
.end method
