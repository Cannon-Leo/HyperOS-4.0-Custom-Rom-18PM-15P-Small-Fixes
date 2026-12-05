.class public Lcom/cannonleo/pinwidget/CarrierHook;
.super Lde/robv/android/xposed/XC_MethodHook;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 9
    :try_start
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;
    check-cast v0, Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "keyguard_carrier_layout"
    const-string v3, "id"
    const-string v4, "com.android.systemui"
    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :end
    invoke-virtual {v0}, Landroid/view/View;->getId()I
    move-result v3
    if-ne v2, v3, :end
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 0x43480000
    mul-float/2addr v1, v2
    float-to-int v1, v1
    const/high16 v2, -0x80000000
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    const/4 v3, 0x0
    aput-object v1, v2, v3
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v4
    const/4 v5, 0x0
    :loop
    const/4 v6, 0x4
    if-ge v5, v6, :end
    instance-of v6, v4, Landroid/view/ViewGroup;
    if-eqz v6, :end
    move-object v6, v4
    check-cast v6, Landroid/view/ViewGroup;
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->setClipChildren(Z)V
    invoke-virtual {v6, v7}, Landroid/view/ViewGroup;->setClipToPadding(Z)V
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;
    move-result-object v4
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :try_end
    .catchall {:try_start .. :try_end} :catch
    :end
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "carrier hook failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
