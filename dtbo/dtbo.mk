BOARD_KERNEL_DTBO_CFG := dtboimg.cfg
MKDTBOIMG := system/libufdt/utils/src/mkdtboimg.py

INSTALLED_ODMDTBOIMAGE_TARGET := $(PRODUCT_OUT)/odmdtbo.img

# BUG: mkdtboimg.py doesn't support absolute paths yet. Work around with -d /
define build-odmdtboimage-target-from-cfg
	$(call pretty,"Target odmdtbo image from cfg: $(INSTALLED_ODMDTBOIMAGE_TARGET)")
	$(hide) python $(MKDTBOIMG) cfg_create $@ $(KERNEL_OUT)/$(BOARD_KERNEL_DTBO_CFG) -d /
	$(hide) chmod a+r $@
endef

$(INSTALLED_ODMDTBOIMAGE_TARGET): $(MKDTBOIMG) $(PRODUCT_OUT)/kernel
	$(build-odmdtboimage-target-from-cfg)

.PHONY: odmdtboimage
odmdtboimage: $(INSTALLED_ODMDTBOIMAGE_TARGET)

# Build with the default build and ship into target-files RADIO/ so A/B OTA
# promotes it to IMAGES/odmdtbo.img for the update payload
ALL_DEFAULT_INSTALLED_MODULES += $(INSTALLED_ODMDTBOIMAGE_TARGET)
INSTALLED_RADIOIMAGE_TARGET += $(INSTALLED_ODMDTBOIMAGE_TARGET)
