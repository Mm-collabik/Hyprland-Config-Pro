# Vesper —— Hyprland & Waybar 配置

> 100% 独立设计的「暮光玻璃拟态」桌面配置。
> 低饱和 · 高对比 · 分层动效 · 模块化架构。

---

## 设计理念（My Philosophy）

### 色彩哲学

本配置采用一套完全独立调配的 **Vesper（暮光）** 调色板：以深海蓝灰为底、冰薄荷青为唯一主强调色，辅以暮霭紫、余烬琥珀、珊瑚红、苔绿作为功能语义色。所有 Hex 值均刻意压低饱和度，保证长时间使用不刺眼，同时维持足够的对比度以确保可读性。

配色全部以变量形式集中声明于 `variables.conf`，杜绝散落各处的硬编码，改一个变量即可全局换肤。

### 动画哲学

动画按「物理反馈」设计，共定义 4 条自定义贝塞尔曲线：

| 曲线 | 语义 | 用途 |
| :--- | :--- | :--- |
| `emerge` | 阻尼进场 | 窗口浮现 |
| `retreat` | 利落退场 | 窗口关闭 |
| `drift` | 呼吸漂移 | 工作区平移 |
| `settle` | 强阻尼落定 | 窗口缩放 |

时值采用「分层时间差」：窗口移动 **200ms**、缩放 **250ms**、工作区切换 **350ms**（Hyprland 中 1 ds = 100ms），形成错落有致的层次感，而非一刀切的生硬时长。

### 架构哲学

彻底抛弃单文件，拆分为 5 个职责单一模块，由 `hyprland.conf` 通过 `source` 引入：

```text
hyprland.conf       主入口（source 引入 + 环境变量）
├── variables.conf  颜色 / 贝塞尔曲线
├── animations.conf 动效
├── decoration.conf 外观 / 布局
├── keybinds.conf   快捷键
└── rules.conf      窗口与工作区规则
```

---

## 安装指南（Installation）

### 1. 依赖

请通过包管理器安装以下软件：

- 核心：`hyprland` `waybar` `hyprpaper` `hypridle` `hyprlock`
- 系统：`polkit-kde-authentication-agent-1` `brightnessctl` `networkmanager`
- 应用：`alacritty` `rofi-wayland`（或 `tofi`）`nautilus` `firefox` `blueman` `pavucontrol`
- 音频：`pipewire` `wireplumber` `playerctl`
- 截图：`grim` `slurp` `wl-clipboard` `jq`
- 字体：`JetBrainsMono Nerd Font` `phinger-cursors`

### 2. 部署

```bash
# 备份旧配置
mv ~/.config/hypr ~/.config/hypr.bak 2>/dev/null || true
mv ~/.config/waybar ~/.config/waybar.bak 2>/dev/null || true

# 拷贝本配置
cp -r hypr ~/.config/hypr
cp -r waybar ~/.config/waybar

# 赋予脚本执行权限
chmod +x ~/.config/hypr/*.sh
```

### 3. 自定义

- **壁纸**：编辑 `~/.config/hypr/hyprpaper.conf`，将 `path` 改为你的壁纸绝对路径。
- **显示器**：如需精确配置，编辑 `~/.config/hypr/hyprland.conf` 中的 `monitor` 行。
- **换肤**：编辑 `~/.config/hypr/variables.conf` 中的颜色变量即可全局换肤。

### 4. 快捷键速查

`$mainMod` 为 `SUPER`（Windows 徽标键）。

| 快捷键 | 功能 |
| :--- | :--- |
| `Super + Return` | 终端 |
| `Super + Space` | 应用菜单 |
| `Super + Q` | 关闭窗口 |
| `Super + F` | 全屏 |
| `Super + V` | 浮动/平铺 |
| `Super + 方向键` | 移动焦点 |
| `Super + Shift + 方向键` | 交换窗口位置 |
| `Super + Ctrl + 方向键` | 缩放窗口 |
| `Super + 1..9,0` | 切换工作区 |
| `Super + Shift + 1..9,0` | 移动窗口到工作区 |
| `Super + X` | 特殊工作区 |
| `Super + L` | 锁屏 |
| `Super + M` | 退出会话 |
| `Super + Shift + S` | 区域截图 |

---

## 开源协议（License）

This project is licensed under the MIT License.

```text
MIT License

Copyright (c) 2026 Vesper

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
