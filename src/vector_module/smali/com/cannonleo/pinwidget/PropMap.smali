.class public Lcom/cannonleo/pinwidget/PropMap;
.super Ljava/lang/Object;

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    if-nez p0, :start
    const/4 v0, 0x0
    return-object v0
    :start
    const-string v0, "ro.product.manufacturer"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n0
    const-string v0, "Google"
    return-object v0
    :n0
    const-string v0, "ro.product.brand"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n1
    const-string v0, "google"
    return-object v0
    :n1
    const-string v0, "ro.product.model"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n2
    const-string v0, "Pixel 9 Pro"
    return-object v0
    :n2
    const-string v0, "ro.product.device"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n3
    const-string v0, "caiman"
    return-object v0
    :n3
    const-string v0, "ro.product.name"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n4
    const-string v0, "caiman"
    return-object v0
    :n4
    const-string v0, "ro.product.system.manufacturer"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n5
    const-string v0, "Google"
    return-object v0
    :n5
    const-string v0, "ro.product.system.brand"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n6
    const-string v0, "google"
    return-object v0
    :n6
    const-string v0, "ro.product.system.model"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n7
    const-string v0, "Pixel 9 Pro"
    return-object v0
    :n7
    const-string v0, "ro.product.vendor.manufacturer"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n8
    const-string v0, "Google"
    return-object v0
    :n8
    const-string v0, "ro.product.vendor.brand"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n9
    const-string v0, "google"
    return-object v0
    :n9
    const-string v0, "ro.product.vendor.model"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n10
    const-string v0, "Pixel 9 Pro"
    return-object v0
    :n10
    const-string v0, "ro.product.marketname"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n11
    const-string v0, "Pixel 9 Pro"
    return-object v0
    :n11
    const-string v0, "ro.boot.hwc"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n12
    const-string v0, "GLOBAL"
    return-object v0
    :n12
    const-string v0, "ro.miui.region"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n13
    const-string v0, "GLOBAL"
    return-object v0
    :n13
    const-string v0, "ro.miui.build.region"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n14
    const-string v0, "global"
    return-object v0
    :n14
    const-string v0, "ro.product.mod_device"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :n15
    const-string v0, "caiman_global"
    return-object v0
    :n15
    const/4 v0, 0x0
    return-object v0
.end method
