.class public Lcom/cannonleo/pinwidget/CtsRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final ctx:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/cannonleo/pinwidget/CtsRunnable;->ctx:Landroid/content/Context;
    return-void
.end method

.method public run()V
    .registers 8
    const/4 v2, 0x1
    :try_start0
    const-string v0, "android.app.contextualsearch.ContextualSearchManager"
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    const-string v1, "ENTRYPOINT_LONG_PRESS_NAV_HANDLE"
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedHelpers;->getStaticIntField(Ljava/lang/Class;Ljava/lang/String;)I
    move-result v2
    :try_end0
    .catchall {:try_start0 .. :try_end0} :c0
    :c0
    :try_start
    iget-object v0, p0, Lcom/cannonleo/pinwidget/CtsRunnable;->ctx:Landroid/content/Context;
    const-string v1, "contextual_search"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :have
    const-string v3, "CLPinWidget"
    const-string v4, "contextual_search manager is null"
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
    :have
    const/4 v3, 0x1
    new-array v3, v3, [Ljava/lang/Object;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    const/4 v5, 0x0
    aput-object v4, v3, v5
    const-string v4, "startContextualSearch"
    invoke-static {v0, v4, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    const-string v3, "CLPinWidget"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "startContextualSearch called, entrypoint="
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end
    .catchall {:try_start .. :try_end} :catch
    return-void
    :catch
    move-exception v0
    const-string v1, "CLPinWidget"
    const-string v2, "startContextualSearch failed"
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
