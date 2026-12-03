#!/usr/bin/env bash
# =============================================================
#  mic-toggle.sh —— 麦克风静音切换（同步硬件指示灯）
# =============================================================
set -euo pipefail

# 切换默认输入源静音（PipeWire）
wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle

# 读取切换后的状态（含 [MUTED] 即静音）
state="$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -o '\[MUTED\]')"

# 同步 ThinkPad 麦克风 LED（存在该设备时）
if [[ -n "$state" ]]; then
  brightnessctl --device='platform::micmute' set 1 2>/dev/null || true
else
  brightnessctl --device='platform::micmute' set 0 2>/dev/null || true
fi
