cask "mplanbar" do
  version "1.0.6"
  sha256 "57733e039c421f447a244789e857dbd9f66a334ecef0c335c309f681eb016742"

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
