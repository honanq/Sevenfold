# Sevenfold — one RootHide package holding the app and the background service.
#
# Build (same as CI):
#   make package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=roothide
#
# Package metadata is in ./control; layout/ holds the RootHide copies of the
# launch daemon plist and the postinst/prerm scripts.
TARGET := iphone:clang:16.5:15.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

SUBPROJECTS += app daemon

ifeq ($(THEOS_PACKAGE_SCHEME),roothide)
# RootHide loads the DynamicPatches bundle for every binary that carries a
# sibling "<binary>.roothidepatch" symlink.
after-stage::
	@ln -sf /usr/lib/DynamicPatches/AutoPatches.dylib "$(THEOS_STAGING_DIR)/Applications/Sevenfold.app/Sevenfold.roothidepatch"
	@ln -sf /usr/lib/DynamicPatches/AutoPatches.dylib "$(THEOS_STAGING_DIR)/usr/libexec/sevenfoldd.roothidepatch"
endif

include $(THEOS_MAKE_PATH)/aggregate.mk
