$(call inherit-product, vendor/ponces/config/common.mk)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.system.ota.json_url=https://raw.githubusercontent.com/Andriuskevicius/duo-carrot/main-15/config/ota.json

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.phh.duo.disable_tablet_mode=1
