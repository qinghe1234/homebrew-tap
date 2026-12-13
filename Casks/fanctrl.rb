cask "fanctrl" do
  version "0.8.3"
  sha256 "d6dc6494d0931e00ed9766409c616f642f9f489e8c4c7317f6bb19276f4990f3"

  url "https://github.com/qinghe1234/FanCtrl/releases/download/v#{version}/FanCtrl-#{version}.dmg"
  name "FanCtrl"
  desc "Menu bar fan speed control for Apple Silicon Macs"
  homepage "https://github.com/qinghe1234/FanCtrl"

  livecheck do
    url :url
    strategy :github_latest
  end

  pkg "FanCtrl-#{version}.pkg"

  uninstall pkgutil:   "com.fanctrl.pkg",
            launchctl: "com.fanctrl.daemon",
            quit:      "com.fanctrl.app"

  zap trash: [
    "~/Library/Preferences/com.fanctrl.app.plist",
    "~/Library/LaunchAgents/com.fanctrl.app.plist",
  ]

  caveats <<~EOS
    安装过程会请求一次管理员密码（pkg 需要写入 /Library/LaunchDaemons 与 /usr/local）。
    如需彻底卸载后台服务，请在 App 内「设置… → 卸载 FanCtrl」操作。
  EOS
end
