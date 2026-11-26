#!/usr/bin/env sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bin_dir="${HOME}/.local/bin"
mkdir -p "$bin_dir"
chmod 755 "$project_dir/qqbuild"
ln -sfn "$project_dir/qqbuild" "$bin_dir/qqbuild"

case ":${PATH}:" in
  *":${bin_dir}:"*) ;;
  *) printf '%s\n' "安装完成；请把下面一行加入 ~/.bashrc 或 ~/.zshrc：" \
       "export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
printf '%s\n' "现在可运行：qqbuild --help"
