#!/usr/bin/env bash
set -euo pipefail
source_ref=${1:?source commit or tag}
printf '## MaNan93 二次开发功能\n\n'
git show "$source_ref:FORK.md" | awk '
  /^## Vim 操作/ { active=1; next }
  /^## / { active=0 }
  active { print; if (/^\| .*gf/) found=1 }
  END { if (!found) exit 1 }
'
cat <<'NOTES'
### 安装包

- **Linux x64** · AppImage，兼容 Rocky Linux 8（glibc 2.28），可解压运行。
- **Windows x64** · 未签名的当前用户安装包，包含 WSL 服务端。

NOTES
printf '[完整使用说明](https://github.com/MaNan93/Winc/blob/%s/FORK.md)\n'  "${source_ref#refs/tags/}"
