cask "solen" do
  version "0.7.11"
  sha256 "35c00e372e66ce9a80c7b99c44f18ed98bc5e89705ba48ce6d10a223ff2f00b2"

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
