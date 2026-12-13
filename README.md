# homebrew-tap

FanCtrl 的 Homebrew Tap。

## 安装

```bash
brew install --cask qinghe1234/tap/fanctrl
```

## 升级

```bash
brew upgrade --cask fanctrl
```

## 卸载

```bash
brew uninstall --cask fanctrl        # 删 App
brew uninstall --zap --cask fanctrl  # 连同偏好设置与登录项一起删
```

后台服务（daemon）在 App 内「设置… → 卸载 FanCtrl」可彻底清除（含 /usr/local/libexec 与 LaunchDaemon）。
