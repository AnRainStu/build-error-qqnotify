#!/usr/bin/env sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bin_dir="${HOME}/.local/bin"
mkdir -p "$bin_dir"
chmod 755 "$project_dir/qqbuild"
ln -sfn "$project_dir/qqbuild" "$bin_dir/qqbuild"
mkdir -p "${HOME}/.config/fish/functions" "${HOME}/.config/qq-build-notify" \
  "${HOME}/.config/systemd/user"
cp "$project_dir/shell/qqbuild.fish" "${HOME}/.config/fish/functions/qqbuild.fish"
cp "$project_dir/shell/qqbuild.bash" "${HOME}/.config/qq-build-notify/qqbuild.bash"
cp "$project_dir/qqbuild-listener.service" \
  "${HOME}/.config/systemd/user/qqbuild-listener.service"
for shell_rc in "${HOME}/.bashrc" "${HOME}/.zshrc"; do
  touch "$shell_rc"
  if ! grep -Fqx 'source "$HOME/.config/qq-build-notify/qqbuild.bash"' "$shell_rc"; then
    printf '\n# qq-build-notify\nsource "$HOME/.config/qq-build-notify/qqbuild.bash"\n' >> "$shell_rc"
  fi
done

case ":${PATH}:" in
  *":${bin_dir}:"*) ;;
  *) printf '%s\n' "安装完成；请把下面一行加入 ~/.bashrc 或 ~/.zshrc：" \
       "export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
printf '%s\n' "现在可运行：qqbuild --help"
printf '%s\n' "fish 新终端会自动加载集成；当前 fish 请执行：source ~/.config/fish/functions/qqbuild.fish"
printf '%s\n' "bash/zsh 新终端会自动加载集成；当前终端请执行：source ~/.config/qq-build-notify/qqbuild.bash"
printf '%s\n' "常驻监听：systemctl --user enable --now qqbuild-listener.service"
