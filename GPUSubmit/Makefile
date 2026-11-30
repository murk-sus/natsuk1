THEOS ?= /opt/theos
LDID ?= ldid
TARGET := iphone:clang:latest:14.0
ARCHS := arm64

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME := GPUSubmit
GPUSubmit_FILES := main.m submit.m logger.m
GPUSubmit_RESOURCE_FILES := Info.plist
GPUSubmit_FRAMEWORKS := UIKit Foundation IOKit
GPUSubmit_CFLAGS := -fobjc-arc -O2 -Wall -Wno-unused-variable -Wno-unused-function
GPUSubmit_LDFLAGS := -Wl,-platform_version,ios,14.0,14.0
GPUSubmit_CODESIGN_FLAGS := -Sentitlements.plist

include $(THEOS)/makefiles/application.mk

.PHONY: ipa
ipa: all
	mkdir -p .theos/ipa/Payload
	rm -rf .theos/ipa/Payload/GPUSubmit.app
	cp -a .theos/obj/debug/GPUSubmit.app .theos/ipa/Payload/
	$(LDID) -Sentitlements.plist .theos/ipa/Payload/GPUSubmit.app/GPUSubmit
	cd .theos/ipa && rm -f ../../GPUSubmit-unsigned.ipa && zip -qry ../../GPUSubmit-unsigned.ipa Payload
