#!/bin/sh
# Make KRYOFFICE the system-wide default for its document types (run as root in SCREW OS).
set -e
F=/etc/xdg/mimeapps.list; mkdir -p /etc/xdg; [ -f $F ] && cp $F $F.bak
TYPES=$(sed -n 's/^MimeType=//p' /usr/share/applications/org.kryvonix.kryoffice.desktop | tr ';' ' ')
{ echo "[Default Applications]"; for t in $TYPES; do echo "$t=org.kryvonix.kryoffice.desktop"; done; } > /tmp/kry-defaults
if [ -f $F ]; then
  awk -F= 'NR==FNR{if(NF==2){k[$1]=$0};next} /^\[/{print; if($0=="[Default Applications]"){for(i in k)print k[i]; d=1}; s=$0; next} !(s=="[Default Applications]" && ($1 in k)){print} END{if(!d){print "[Default Applications]"; for(i in k)print k[i]}}' /tmp/kry-defaults $F.bak > $F
else cp /tmp/kry-defaults $F; fi
rm /tmp/kry-defaults
