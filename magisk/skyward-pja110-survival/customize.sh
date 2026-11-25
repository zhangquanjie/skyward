#!/system/bin/sh

# Keep the module list byte-identical regardless of the host OS that created
# the installation ZIP. Android kernel module lists require Unix line endings.
tr -d '\r' <"$MODPATH/modules.load.recovery.patched" >"$MODPATH/modules.load.recovery.patched.tmp"
mv -f "$MODPATH/modules.load.recovery.patched.tmp" "$MODPATH/modules.load.recovery.patched"
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/patch-current-slot.sh" 0 0 0755
set_perm "$MODPATH/modules.load.recovery.patched" 0 0 0644
