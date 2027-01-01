TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = DataLoader
DataLoader_FILES = Tweak.x DataLoader.m
DataLoader_FRAMEWORKS = UIKit Foundation
DataLoader_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
DataLoader_LDFLAGS = -undefined dynamic_lookup
include $(THEOS_MAKE_PATH)/tweak.mk
