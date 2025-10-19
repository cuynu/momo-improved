#!/system/bin/sh
echo "Forcing stop MoMo..."
am force-stop com.mservice.momotransfer
echo "Removing libraries..."
for library in $(find /data/app -name libcwnmdbful.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libtoolChecker.so | grep com.mservice.momotransfer) ; do rm $library ; done
echo "Starting React activity..."
am start -n com.mservice.momotransfer/vn.momo.platform.entry.MainActivity
