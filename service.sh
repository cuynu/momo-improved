#!/system/bin/sh
sleep 30
echo "Removing libraries..."
for library in $(find /data/app -name libcwnmdbful.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libvkauxj.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libtoolChecker.so | grep com.mservice.momotransfer) ; do rm $library ; done

