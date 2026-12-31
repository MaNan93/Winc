#!/usr/bin/env bash
set -euo pipefail
cat <<'NOTES'
### MaNan93 二次开发

- Linux X11 默认使用 winit，改善 Fcitx 4 中文输入兼容性。设置 `WINC_XIM_BACKEND=custom` 可切回原有实现。
- Vim 模式下按住鼠标左键拖选，配合 `Ctrl+V` 切换并保持矩形选择。
- 矩形选择模式增加 `i`、`Insert` 插入快捷键。
- Vim 普通模式下 `Shift+左键` 搜索完整单词。
- 增强 `gf` 跳转，支持 RTL 嵌套 filelist、`-f`、`-F`、`+incdir+` 及环境变量路径。
- 跳转历史保留 filelist 路径解析上下文。
NOTES
