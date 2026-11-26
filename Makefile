TARGET := iphone:clang:latest:9.0
ARCHS := armv7
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = ReChrome
ReChrome_FILES = Tweak.x
ReChrome_FRAMEWORKS = UIKit WebKit
ReChrome_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
