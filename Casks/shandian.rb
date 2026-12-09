cask "shandian" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.22.75"
  sha256 arm:   "cc4ff49054921da320248c73d69cb333c4d7452cb399481454d9ec714d734786",
         intel: "d1ea513e4bb571d776bf741906295d4d74e6612f7f8ce26ef48c4847ea0d19ac"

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
