ROOTLESS ?= 0
ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = Preferences
TARGET = iphone:clang:26.5:15.0
PACKAGE_VERSION = 2.0.1

# Rootless / Rootful settings
ifeq ($(ROOTLESS),1)
	THEOS_PACKAGE_SCHEME = rootless
endif

include $(THEOS)/makefiles/common.mk

FRAMEWORK_NAME = Comet
Comet_FRAMEWORKS = MobileCoreServices
Comet_FILES = $(shell find Sources/Comet -name '*.swift') $(shell find Sources/CometC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
Comet_SWIFTFLAGS = -ISources/CometC/include
Comet_SWIFTFLAGS += -enable-library-evolution -emit-module-interface
Comet_CFLAGS = -fobjc-arc -ISources/CometC/include
Comet_INSTALL_PATH = /Library/Frameworks

include $(THEOS_MAKE_PATH)/framework.mk

# Assemble the multi-arch .swiftmodule directory bundle into the framework
# before it's rsynced to $(THEOS)/lib (for dev consumption) and staged into
# the .deb. Theos emits one interface per arch; consumers
# resolve `import Comet` by looking inside Modules/Comet.swiftmodule/ for
# the target-triple-named file matching their build arch. Ship the textual
# .swiftinterface, not the .swiftmodule, which only the exact compiler that
# built it can read.
before-Comet-stage::
	@rm -rf $(THEOS_OBJ_DIR)/Comet.framework/Modules/Comet.swiftmodule
	@mkdir -p $(THEOS_OBJ_DIR)/Comet.framework/Modules/Comet.swiftmodule
	@cp $(THEOS_OBJ_DIR)/arm64/Comet.swiftinterface  $(THEOS_OBJ_DIR)/Comet.framework/Modules/Comet.swiftmodule/arm64-apple-ios.swiftinterface
	@cp $(THEOS_OBJ_DIR)/arm64e/Comet.swiftinterface $(THEOS_OBJ_DIR)/Comet.framework/Modules/Comet.swiftmodule/arm64e-apple-ios.swiftinterface
