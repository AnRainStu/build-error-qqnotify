# qq-build-notify

让编译命令失败时通过 QQ 机器人发送手机通知。

## 安装

```bash
git clone <你的仓库地址> ~/qq-build-notify
cd ~/qq-build-notify
./install.sh
```

确保 `~/.local/bin` 在 `PATH` 中：

```bash
export PATH="$HOME/.local/bin:$PATH"
```

安装脚本会安装 fish 集成，并提供 bash/zsh 集成。它们让 `qqbuild` 在当前 Shell 中执行 ROM 的 `mka`、`m`、`brunch` 等函数，而不是把命令交给一个看不到 `envsetup.sh` 状态的子 Shell。

当前 fish 会话执行：

```fish
source ~/.config/fish/functions/qqbuild.fish
```

bash/zsh 会话执行：

```bash
source ~/.config/qq-build-notify/qqbuild.bash
```

## 配置 QQ 机器人

在 QQ 开放平台创建机器人，启用 **C2C 单聊事件**，然后创建配置文件：

```bash
mkdir -p ~/.config/qq-build-notify
chmod 700 ~/.config/qq-build-notify
cat > ~/.config/qq-build-notify/config.env
```

内容如下，填入机器人自己的值：

```text
QQ_APP_ID=你的AppID
QQ_APP_SECRET=你的AppSecret
```

执行：

```bash
qqbuild setup
```

看到提示后，给机器人发送一次 `ping`。程序会自动保存你的用户 OpenID。

## 使用

把原命令前加 `qqbuild`：

```bash
qqbuild uni otapackage --sign-keys ~/.android-certs
```

命令成功时保持原样退出；命令失败时，QQ 机器人会发送退出码和命令，并保留原退出码。
- Shell 集成模式直接使用当前 Shell 中已加载的 ROM 函数。
- 没有 Shell 集成时，程序仍会通过登录 Shell 执行普通外部命令。

## 安全

- `AppSecret` 只保存在 `~/.config/qq-build-notify/config.env`，不要提交到 Git。
- QQ 机器人必须允许你的账号单聊，并启用 C2C 事件。
- 项目只负责通知，不会上传编译源码或日志。

## 许可证

MIT，见 [LICENSE](LICENSE)。
