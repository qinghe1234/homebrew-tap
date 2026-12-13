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

  app "FanCtrl.app"

  uninstall quit: "com.fanctrl.app"

  zap trash: [
    "~/Library/Preferences/com.fanctrl.app.plist",
    "~/Library/LaunchAgents/com.fanctrl.app.plist",
  ]

  caveats <<~EOS
    首次运行 FanCtrl 会引导安装后台服务（需输入一次管理员密码）。
    完整安装包（含后台服务）也可从 GitHub Releases 下载 FanCtrl-<版本>.pkg。
  EOS
end
