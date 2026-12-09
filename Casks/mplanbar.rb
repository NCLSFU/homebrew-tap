cask "mplanbar" do
  version "1.0.4"
  sha256 "92b511dc6d536569fe55dc853f8452fd108715517ce9aa1e56c7bcf3a99f56cd"

  url "https://github.com/NCLSFU/homebrew-tap/releases/download/v#{version}/MPlanBar-#{version}.zip"
  name "MPlanBar"
  desc "Menu bar monitor for MiniMax M Plan quota via the mmx CLI"
  homepage "https://github.com/NCLSFU/homebrew-tap"

  depends_on macos: :sonoma

  app "MPlanBar.app"

  # 应用为 ad-hoc 签名、未做 Apple 公证，移除隔离标记以免 Gatekeeper 拦截
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MPlanBar.app"],
        must_succeed: false
  end

  uninstall quit: "com.mplanbar.app"

  zap trash: [
    "~/Library/Preferences/com.mplanbar.app.plist",
    "~/Library/Saved Application State/com.mplanbar.app.savedState",
  ]
end
