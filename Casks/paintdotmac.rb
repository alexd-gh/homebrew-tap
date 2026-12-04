cask "paintdotmac" do
  version "0.9.2"
  sha256 "8679ec575c3de01edf5891d91b6cc18eb0b547d651a5fb99e507a0e1b14ee10d"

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
