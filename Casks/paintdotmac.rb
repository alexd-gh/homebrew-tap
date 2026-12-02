cask "paintdotmac" do
  version "0.5"
  sha256 "f25ce42f2f5bffd3a903270a7796efcb8a204e3c0bf7be91b50011f416f83fc5"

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
