#!/usr/bin/env bash
# =============================================================
#  workspace.sh —— 自适应双屏工作区路由（每屏 10 个）
#  用法：workspace.sh <switch|move> <1..10>
#  实现思路：从当前聚焦工作区 ID 反推所在屏幕基准（1-10→0，11-20→10），
#            再叠加槽位得到目标工作区，并确保其归属当前屏幕。
# =============================================================
set -euo pipefail

op="${1:-switch}"
slot="${2:-1}"

# 一次性取回当前聚焦显示器编号与工作区 ID（JSON 解析，避免文本歧义）
read -r mon ws < <(hyprctl activeworkspace -j | jq -r '[.monitorID, .id] | @tsv')

# 反推屏幕基准：每屏 10 个工作区
base=$(( (ws - 1) / 10 * 10 ))
target=$(( base + slot ))

# 将目标工作区绑定到当前屏幕（防止被路由到另一台显示器）
hyprctl dispatch moveworkspacetomonitor "$target" "$mon"

if [[ "$op" == "move" ]]; then
  hyprctl dispatch movetoworkspace "$target"
else
  hyprctl dispatch workspace "$target"
fi
