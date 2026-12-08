cask "mplanbar" do
  version "1.0.0"
  sha256 "3c365d1cdd963c38649eaf34b576e352257db46fd5b6e2798281ef25cdf69564"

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

  uninstall quit: "com.cwb.mplanbar"

  zap trash: [
    "~/Library/Preferences/com.cwb.mplanbar.plist",
    "~/Library/Saved Application State/com.cwb.mplanbar.savedState",
  ]
end
