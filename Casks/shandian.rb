cask "shandian" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.0"
  sha256 arm:   "da01064d042925eaa6555db0316de2190f505ca498bc3c5c36a8243b31d32de2",
         intel: "9e6f26a72b0418ef19132e0e6de260fe6f8a117613155680ff7316e6bc37c206"

  url "https://github.com/chenmozhe008/shandian-download/releases/download/v#{version}/Shandian-#{version}-#{arch}.zip"
  name "闪电全能下载"
  name "Shandian Download Manager"
  desc "Native macOS downloader for Feishu and Qingque Docs media, Baidu shares, and more"
  homepage "https://github.com/chenmozhe008/shandian-download"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "闪电全能下载.app"

  # 应用未经 Apple 公证，用 Homebrew 安装时去掉隔离标记，打开时不再被系统拦下
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/闪电全能下载.app"]
  end

  zap trash: [
    "~/Library/Application Support/ShandianDownload",
    "~/Library/Preferences/io.github.chenmozhe008.shandian.plist",
  ]
end
