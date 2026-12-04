#!/bin/bash
# PORTMASTER: volkyxwcd.zip, VolkyXWCD.sh
# VolkyXWCD - OpenXW (Star Wars: X-Wing 1993 reimplementation, 1998 Windows data) for PortMaster
# Native aarch64, Vulkan, no Box64. Game data NOT included:
# X-Wing Collector's Series data goes in this port's own gamedata folder
# (volkyxwcd/gamedata). This script does NOT copy data — it points the
# engine straight at it (--xw98-data).
# PortMaster version: based on the device-tested v9 build (own gamedata,
# brightness, screenshots, Abort Mission, D-pad pilot paging).
# Saves go to conf/TotallyOpen/OpenXW/.
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# GAMEDIR: $directory is the CFW default; also check /roms and /mnt/mmc (MUOS) — use the folder with the game.
for _cand in "/$directory/ports/volkyxwcd" "/roms2/ports/volkyxwcd" "/roms/ports/volkyxwcd" "/mnt/mmc/ports/volkyxwcd"; do
  if [ -f "$_cand/VolkyXWCD" ]; then
    GAMEDIR="$_cand/"
    break
  fi
done
unset _cand
GAMEDIR=${GAMEDIR:-/$directory/ports/volkyxwcd/}
CONFDIR="$GAMEDIR/conf/"
XWDATA="$GAMEDIR/gamedata"
mkdir -p "$GAMEDIR/conf"
cd $GAMEDIR

# Log: all output to log.txt (also shown on screen)
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "VolkyXWCD - $(date)"
echo "GAMEDIR=$GAMEDIR"
echo "XWDATA=$XWDATA"

# Game data lives in this port's own gamedata folder (not copied).
# If it is missing, the engine's own validation already logs the first
# missing file; here we stop early with a clear message.
if [ ! -d "$XWDATA" ]; then
  echo "ERROR: game data not found: $XWDATA"
  echo "Put your X-Wing Collector's Series data in this folder: $XWDATA"
  exit 1
fi

# OpenXW user config goes to conf/
export XDG_DATA_HOME="$CONFDIR"

# zram swap (2GB RAM + GPU memory; avoid OOM-kill)
if ! swapon --show=NAME --noheadings 2>/dev/null | grep -q '^/dev/zram0'; then
  [ -e /sys/block/zram0 ] || $ESUDO modprobe zram num_devices=1 2>/dev/null
  if [ -e /sys/block/zram0 ]; then
    $ESUDO sh -c 'echo 1 > /sys/block/zram0/reset' 2>/dev/null
    $ESUDO sh -c 'echo zstd > /sys/block/zram0/comp_algorithm' 2>/dev/null || \
      $ESUDO sh -c 'echo lz4 > /sys/block/zram0/comp_algorithm' 2>/dev/null
    $ESUDO sh -c 'echo 1536M > /sys/block/zram0/disksize' 2>/dev/null
    $ESUDO mkswap /dev/zram0 >/dev/null 2>&1
    $ESUDO swapon -p 100 /dev/zram0 2>/dev/null
    $ESUDO sysctl -w vm.swappiness=100 vm.page-cluster=0 >/dev/null 2>&1
  else
    echo "zram0 not available (no zram support/module in kernel)"
  fi
fi

export SDL_VIDEODRIVER=kmsdrm
export SDL_RENDER_DRIVER=vulkan
export LD_LIBRARY_PATH="$GAMEDIR/lib:$LD_LIBRARY_PATH"
export VK_LOADER_DEBUG=error

# conf backup (first launch only): keep a known-good copy next to conf/ so a
# broken config can be restored. Created once, never overwritten.
if [ -d "$GAMEDIR/conf" ] && [ ! -d "$GAMEDIR/conf.bak" ]; then
  mkdir -p "$GAMEDIR/conf.bak"
  cp -r "$GAMEDIR/conf/." "$GAMEDIR/conf.bak/"
  cat > "$GAMEDIR/read.me" <<'CONFBK'
If your game doesn't start, copy the contents of this conf.bak folder into the conf folder and try.
CONFBK
fi

# Fn (guide) is the screenshot key; SDL controller config from PortMaster.
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig%,},guide:b10"
$GPTOKEYB "VolkyXWCD" -c "$GAMEDIR/VolkyXWCD.gptk" &
sleep 1
pgrep -a gptokeyb || echo "WARNING: gptokeyb is not running"
GPTOKEYB_PID=$!

pm_platform_helper "$GAMEDIR/VolkyXWCD"

./VolkyXWCD --xw98-data "$XWDATA" --skip-intro
EXIT_CODE=$?
echo "VolkyXWCD exit code: $EXIT_CODE"

kill $GPTOKEYB_PID 2>/dev/null
pm_finish
exit $EXIT_CODE
