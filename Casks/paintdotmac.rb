cask "paintdotmac" do
  version "0.3"
  sha256 "f109ff82695083d0eb9ec6bc52bb08aec4f426be0fc002872a8a5506f8987e06"

  url "https://github.com/alexd-gh/paint-dot-mac/releases/download/v#{version}/Paint.MAC-#{version}.zip"
  name "Paint.MAC"
  desc "Raster image editor with Paint.NET's workflow"
  homepage "https://github.com/alexd-gh/paint-dot-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Paint.MAC.app"

  uninstall quit: "com.region03.paintdotmac"

  zap trash: [
    "~/Library/Application Support/Paint.MAC",
    "~/Library/Preferences/com.region03.paintdotmac.plist",
    "~/Library/Saved Application State/com.region03.paintdotmac.savedState",
  ]
end
