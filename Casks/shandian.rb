cask "shandian" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.22.55"
  sha256 arm:   "2520f1a6678303d924c8f119d3f14bf38c8038785de63390f2bec760b59cf16f",
         intel: "74ad11ceb6f20c74895a77dd5fe38178af5407b1cf19cc284ebde2545d5431a1"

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
