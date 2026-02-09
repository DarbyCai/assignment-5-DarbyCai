
##############################################################
#
# LDD
#
##############################################################

LDD_VERSION = d64c5b53ac4b239a3bdd4df1af8ef7e46536ad47
LDD_SITE = git@github.com:DarbyCai/assignment-7-DarbyCai.git
LDD_SITE_METHOD = git
LDD_GIT_SUBMODULES = YES

$(eval $(kernel-module))

define LDD_BUILD_CMDS
	$(MAKE) -C $(LINUX_DIR) M=$(@D)/misc-modules ARCH=$(KERNEL_ARCH) CROSS_COMPILE=$(TARGET_CROSS) EXTRA_CFLAGS="-I$(@D)/include" modules
	$(MAKE) -C $(LINUX_DIR) M=$(@D)/scull ARCH=$(KERNEL_ARCH) CROSS_COMPILE=$(TARGET_CROSS) EXTRA_CFLAGS="-I$(@D)/include" modules
endef

define LDD_INSTALL_TARGET_CMDS
	$(MAKE) -C $(LINUX_DIR) M=$(@D)/misc-modules INSTALL_MOD_PATH=$(TARGET_DIR) modules_install
	$(MAKE) -C $(LINUX_DIR) M=$(@D)/scull INSTALL_MOD_PATH=$(TARGET_DIR) modules_install
endef

$(eval $(generic-package))
