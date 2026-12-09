cask "solen" do
  version "0.6.1"
  sha256 "51f59355cc00b54bbc6c9f56db48cca8cb50d0f6b63def2c6e3a3868812d006b"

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
