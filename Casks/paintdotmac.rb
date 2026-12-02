cask "paintdotmac" do
  version "0.1.1"
  sha256 "60d1de9af864cb58ddb6942da027d00307bda394e3a99b138b96f85c63f38b93"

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
