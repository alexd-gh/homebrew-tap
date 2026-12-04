cask "paintdotmac" do
  version "0.9.4"
  sha256 "e0d4d4c1390de349d57699373242d1057f446d20ecbb792140d7bc74edbddcf0"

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
