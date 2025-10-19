#!/bin/bash
echo "Creating module (*.zip)..."

zip -r momo-improved.zip *.sh *.prop META-INF >/dev/null 2>&1

if [ -f momo-improved.zip ]; then
	echo "Module saved to [momo-improved.zip], try to flash it :>"
else
	echo "Where is [momo-improved.zip] ?"
	echo "Did module actually created yet... Try fetch repo and use command again!"
	echo "If your system doesn't have [zip], pls install it"
fi

