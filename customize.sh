#!/system/bin/sh

# Find app path with lib
dumpsys package com.mservice.momotransfer | grep legacyNativeLibraryDir > /data/local/tmp/path.txt
sed -i 's|legacyNativeLibraryDir=||g' /data/local/tmp/path.txt
sed -i 's|    ||g' /data/local/tmp/path.txt

LIBPATH="$(cat /data/local/tmp/path.txt)"
echo Current lib path : "$LIBPATH"

if [[ -d /data/data/com.mservice.momotransfer ]]; then
	echo "Forcing stop MoMo..."
	am force-stop com.mservice.momotransfer
	echo "Removing libraries..."
	rm -rf "$LIBPATH/arm64/libcwnmdbful.so"
	rm -rf "$LIBPATH/arm/libcwnmdbful.so"

	rm -rf "$LIBPATH/arm64/libvkauxj.so"
	rm -rf "$LIBPATH/arm/libvkauxj.so"
	
	rm -rf "$LIBPATH/arm64/libtoolChecker.so"
	rm -rf "$LIBPATH/arm/libtoolChecker.so"
	
	echo "Starting React activity..."
	am start -n com.mservice.momotransfer/vn.momo.platform.entry.MainActivity
	rm -f "/data/local/tmp/path.txt"
else
	echo "MoMo is not installed or not found! Please install MoMo then try again."
	exit 1
fi
