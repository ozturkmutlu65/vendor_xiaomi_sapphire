#!/vendor/bin/sh
# FM Radio initialization script

setprop vendor.hw.fm.init 0

fm_mode=$(getprop vendor.hw.fm.mode)
case "$fm_mode" in
    "normal")
        setprop vendor.hw.fm.transport 1
        /vendor/bin/fm_qsoc_patches 199217 0
        ;;
    "wa_enable")
        /vendor/bin/fm_qsoc_patches 199217 1
        ;;
    "wa_disable")
        /vendor/bin/fm_qsoc_patches 199217 2
        ;;
    *)
        /vendor/bin/fm_qsoc_patches 199217 0
        ;;
esac

if [ $? -eq 0 ]; then
    logi "fm init success"
    setprop vendor.hw.fm.init 1
else
    loge "fm init failed"
fi

exit $?
