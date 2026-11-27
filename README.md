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

安装脚本会安装 fish、bash、zsh 集成。它们是当前 Shell 的轻量包装函数：编译命令仍在当前 Shell 中执行，结束后只把退出状态交给旁路 QQ 监听器。

### 常驻 QQ 监听（推荐）

默认情况下，失败通知会临时连接 QQ Gateway。也可以启动一个常驻监听，避免每次编译重新连接：

```bash
systemctl --user enable --now qqbuild-listener.service
```

常驻监听会：

- 保持一个 QQ Gateway 连接；
- 持续接收 C2C 消息；
- 收到你的 `ping` 后自动保存用户 OpenID；
- 通过本机权限为 `600` 的 Unix socket 接收编译失败通知。

查看状态和日志：

```bash
systemctl --user status qqbuild-listener.service
journalctl --user -u qqbuild-listener.service -f
```

停止监听：

```bash
systemctl --user disable --now qqbuild-listener.service
```

如果当前终端是 fish（`echo $SHELL` 显示 `/bin/fish`），只执行：

```fish
source ~/.config/fish/functions/qqbuild.fish
```

不要在 fish 中 source `qqbuild.bash`。如果当前终端是 bash/zsh，才执行：

```bash
source ~/.config/qq-build-notify/qqbuild.bash
```

之后只需在命令前加 `qqbuild`：

```bash
cd /path/to/rom
source build/envsetup.sh
qqbuild mka bacon
```

支持任意 ROM 构建命令，不限于 `m`、`mka`、`mm`、`mmm`、`brunch`、`breakfast`、`make`、`ninja`、`uni`。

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

首次执行：

```bash
qqbuild setup
```

看到提示后，给机器人发送一次 `ping`。程序会自动保存你的用户 OpenID。

如果已经启用常驻监听，也可以直接给机器人发送 `ping`，监听器会自动保存 OpenID。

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
