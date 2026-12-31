cask "launchd-manager" do
  version "0.20.1"
  sha256 "132d1172c002bc3c2f8a5052d1389db49e0e28580611b268f2f27a75d7934deb"

  url "https://github.com/kusumotoa/launchd-manager-releases/releases/download/v#{version}/launchd.Manager_#{version}_aarch64.dmg"
  name "launchd Manager"
  desc "macOS launchd Agent Manager"
  homepage "https://github.com/kusumotoa/launchd-manager"

  livecheck do
    url "https://github.com/kusumotoa/launchd-manager-releases/releases/latest"
    strategy :github_latest
  end

  # アプリの要件（tauri.conf.json の minimumSystemVersion 14.0・Apple Silicon のみ）に合わせる
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "launchd Manager.app"

  zap trash: [
    "~/Library/Application Support/com.kusumoto.launchd-manager",
    "~/Library/Caches/com.kusumoto.launchd-manager",
    "~/Library/Preferences/com.kusumoto.launchd-manager.plist",
  ]
end
