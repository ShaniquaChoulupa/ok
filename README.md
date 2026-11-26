# ReChrome (experiment)
Tries to get Google sign-in working in old Chrome (71) on iOS 10.
Based on the approach in TubeReplacer by Preloading (GPLv3). This project is GPLv3 too.

Build: push to GitHub -> Actions tab -> "Build ReChrome" -> download the artifact (32-bit armv7 .deb).
Install: copy the .deb to the device, open in Filza (or `dpkg -i`), respring, open Chrome.
Watch logs for lines starting with [ReChrome].
