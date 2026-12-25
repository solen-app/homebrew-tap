cask "solen" do
  version "0.7.12"
  sha256 "891da71e763fc98751e936d8b9a0c1724095f6da0105cf7a0453db77741ee357"

  url "https://github.com/solen-app/solen/releases/download/v#{version}/Solen_#{version}_aarch64.dmg"
  name "Solen"
  desc "Video-first native desktop downloader built with Rust and GPUI"
  homepage "https://github.com/solen-app/solen"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Solen.app"

  zap trash: [
    "~/Library/Application Support/solen",
    "~/Library/Caches/io.github.solen-app.solen",
    "~/Library/Caches/solen",
    "~/Library/HTTPStorages/io.github.solen-app.solen",
    "~/Library/HTTPStorages/solen.binarycookies",
    "~/Library/Preferences/io.github.solen-app.solen.plist",
    "~/Library/Preferences/solen.plist",
    "~/Library/WebKit/io.github.solen-app.solen",
    "~/Library/WebKit/solen",
  ]
end
