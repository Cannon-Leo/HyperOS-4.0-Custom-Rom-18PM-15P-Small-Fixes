#!/system/bin/sh
RP=resetprop
command -v resetprop >/dev/null 2>&1 || RP=/data/adb/ksu/bin/resetprop
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 2; done
for p in ro.miui.region ro.vendor.miui.region; do $RP -n $p NG; done
for p in ro.miui.cust_variant ro.vendor.miui.cust_variant; do $RP -n $p ng; done
$RP -n ro.miui.build.region global
$RP -n ro.product.mod_device madrid_global
