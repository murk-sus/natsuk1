THEOS ?= /opt/theos
LDID ?= ldid
TARGET := iphone:clang:latest:14.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := Natsuk1All
Natsuk1All_FILES := main.m runners.m logger.m
Natsuk1All_RESOURCE_FILES := Info.plist
Natsuk1All_FRAMEWORKS := UIKit Foundation IOKit IOSurface Metal
Natsuk1All_CFLAGS := -fobjc-arc -O2 -Wall -Wno-unused-variable -Wno-unused-function
Natsuk1All_LDFLAGS := -Wl,-platform_version,ios,14.0,14.0
Natsuk1All_CODESIGN_FLAGS := -Sentitlements.plist

include $(THEOS)/makefiles/application.mk

.PHONY: ipa
ipa: all
	mkdir -p .theos/ipa/Payload
	rm -rf .theos/ipa/Payload/Natsuk1All.app
	cp -a .theos/obj/debug/Natsuk1All.app .theos/ipa/Payload/
	$(LDID) -Sentitlements.plist .theos/ipa/Payload/Natsuk1All.app/Natsuk1All
	cd .theos/ipa && rm -f ../../Natsuk1All-unsigned.ipa && zip -qry ../../Natsuk1All-unsigned.ipa Payload
