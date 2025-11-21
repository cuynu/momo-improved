#!/system/bin/sh
sleep 15

for library in $(find /data/app -name libcwnmdbful.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libvkauxj.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libtoolChecker.so | grep com.mservice.momotransfer) ; do rm $library ; done

for library in $(find /data/app -name libmmguard.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libmmsec.so | grep com.mservice.momotransfer) ; do rm $library ; done
for library in $(find /data/app -name libnative.so | grep com.mservice.momotransfer) ; do rm $library ; done

