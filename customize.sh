#!/system/bin/sh
if [[ -d /data/data/com.mservice.momotransfer ]]; then
	echo "Forcing stop MoMo..."
	am force-stop com.mservice.momotransfer
	echo "Removing libraries..."
	for library in $(find /data/app -name libcwnmdbful.so | grep com.mservice.momotransfer) ; do rm $library ; done
	for library in $(find /data/app -name libvkauxj.so | grep com.mservice.momotransfer) ; do rm $library ; done
	for library in $(find /data/app -name libtoolChecker.so | grep com.mservice.momotransfer) ; do rm $library ; done
	# Bypass root detection on MoMo (breaks new device eKYC option when logging in with phone number)
	# Use receive OTP from MoMo hotline instead. After logged in to app, you can use the normal eKYC authentication normally.
	# Tested with eKYC when performing transaction first time, resetting password, editing personal information
	echo "Removing root detection libraries..."
	for library in $(find /data/app -name libmmguard.so | grep com.mservice.momotransfer) ; do rm $library ; done
	for library in $(find /data/app -name libmmsec.so | grep com.mservice.momotransfer) ; do rm $library ; done
	for library in $(find /data/app -name libnative.so | grep com.mservice.momotransfer) ; do rm $library ; done

	echo "Starting React activity..."
	am start -n com.mservice.momotransfer/vn.momo.platform.entry.MainActivity
else
	echo "MoMo is not installed or not found! Please install MoMo then try again."
	exit 1
fi
