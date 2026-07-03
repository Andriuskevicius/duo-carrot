$(call inherit-product, vendor/ponces/config/common.mk)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.system.ota.json_url=https://raw.githubusercontent.com/Andriuskevicius/duo-carrot/main-15/config/ota.json

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.phh.duo.disable_tablet_mode=1

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.carrot.os=1 \
    ro.carrot.version=15 \
    ro.product.system.brand=Carrot \
    ro.product.system.model=Surface Duo (Carrot OS) \
    ro.product.system.name=carrot \
    ro.build.product=carrot \
    ro.build.display.id=Carrot OS 15
