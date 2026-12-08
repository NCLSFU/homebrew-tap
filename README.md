# homebrew-tap

MPlanBar 的 Homebrew tap —— 在 macOS 菜单栏显示 MiniMax M Plan 套餐余量。

## 安装

```bash
brew install --cask NCLSFU/tap/mplanbar
```

如果 brew 提示 `Refusing to load cask ... from untrusted tap`（Homebrew 7 的 tap 信任机制），先信任这一个 cask 再安装：

```bash
brew trust --cask nclsfu/tap/mplanbar
```

不想用 Homebrew 也可以走脚本安装：

```bash
curl -fsSL https://raw.githubusercontent.com/NCLSFU/homebrew-tap/main/install.sh | bash
```

## 升级 / 卸载

```bash
brew upgrade --cask NCLSFU/tap/mplanbar     # 升级
brew uninstall --cask mplanbar              # 卸载应用
brew uninstall --zap --cask mplanbar        # 卸载并清除配置
```

## 前置条件

- macOS 14（Sonoma）及以上，Apple Silicon
- 已安装并登录 [MiniMax CLI（mmx）](https://github.com/MiniMax-AI/cli)：终端执行 `mmx auth login`

## 说明

- 应用是 ad-hoc 签名、未做 Apple 公证，所以 cask 的 `postflight` 会移除 `com.apple.quarantine` 隔离标记，避免 Gatekeeper 拦下。手动下载安装时如遇「已损坏，无法打开」，执行：
  ```bash
  xattr -dr com.apple.quarantine /Applications/MPlanBar.app
  ```
- 应用不收集、不上传任何数据；额度数据全部来自本机 `mmx quota` 的输出，配置存在本机 `UserDefaults`。
- 每次发版需要同步更新 `Casks/mplanbar.rb` 里的 `version` 与 `sha256`。
