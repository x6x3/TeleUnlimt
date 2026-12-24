set -e
arc=$1
pre=$2
dir=out/$arc
lib=$dir$pre/Library/MobileSubstrate/DynamicLibraries
rm -rf "$dir"
mkdir -p "$lib" "$dir/DEBIAN"
cp out/TeleUnlimt.dylib TeleUnlimt.plist "$lib"
sed "s/ARC/$arc/" pkg/control > "$dir/DEBIAN/control"
dpkg-deb -Zgzip --root-owner-group -b "$dir" "out/com.x6x3.teleunlimt_1.0_$arc.deb"
rm -rf "$dir"
