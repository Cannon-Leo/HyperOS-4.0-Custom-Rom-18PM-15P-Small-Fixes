.class public Lcom/cannonleo/pinwidget/CtsTile;
.super Landroid/service/quicksettings/TileService;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V
    return-void
.end method

.method public onClick()V
    .registers 4
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.cannonleo.CTS_TRIGGER"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "com.android.systemui"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/service/quicksettings/TileService;->sendBroadcast(Landroid/content/Intent;)V
    return-void
.end method
