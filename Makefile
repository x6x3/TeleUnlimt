SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
SRC := Tweak.m acc.m
OUT := out
LIB := $(OUT)/TeleUnlimt.dylib
FLG := -isysroot $(SDK) -dynamiclib -fobjc-arc -Os -Wall -Werror -install_name /Library/MobileSubstrate/DynamicLibraries/TeleUnlimt.dylib
FWK := -framework UIKit -framework Foundation

all: $(LIB) deb

$(LIB): $(SRC) acc.h
	mkdir -p $(OUT)
	xcrun clang $(FLG) -arch armv7 -miphoneos-version-min=9.0 -nostdlib -Wl,-ld_classic -Larm -lSystem -lobjc arm/fnd.tbd $(SRC) -o $(OUT)/arm.dylib
	xcrun clang $(FLG) -arch arm64 -miphoneos-version-min=12.0 $(FWK) $(SRC) -o $(OUT)/arm64.dylib
	xcrun clang $(FLG) -arch arm64e -miphoneos-version-min=14.0 $(FWK) $(SRC) -o $(OUT)/arm64e.dylib
	lipo -create $(OUT)/arm.dylib $(OUT)/arm64.dylib $(OUT)/arm64e.dylib -output $@
	ldid -S $@

deb: $(LIB)
	sh pkg/deb.sh iphoneos-arm ""
	sh pkg/deb.sh iphoneos-arm64 /var/jb

clean:
	rm -rf $(OUT)

.PHONY: all deb clean
