cask "win-task-manager" do
  version "1.25"
  sha256 "dd1c37da992c929e8a116e664c3bd8436d1a892ac6586ad92c1ac37bf0e36f19"

  url "https://github.com/alexd-gh/homebrew-tap/releases/download/v#{version}/TaskManager-#{version}.zip"
  name "Task Manager"
  desc "Windows 11-style task manager"
  homepage "https://github.com/alexd-gh/homebrew-tap"

  depends_on macos: :sonoma

  app "Task Manager.app"

  uninstall quit: [
    "local.alexd-gh.wintaskmanager",
    "local.alexd-gh.wintaskmanager.hotkey",
  ]

  # The administrator helper (a launchd daemon registered by the app). Only on zap: `uninstall` also runs on every
  # upgrade, and removing the helper then would ask for a password at each update.
  zap launchctl: "local.alexd-gh.wintaskmanager.helper",
      trash:     [
        "~/Library/Application Support/Task Manager",
        "~/Library/Logs/Task Manager",
        "~/Library/Preferences/local.alexander.wintaskmanager.plist",
        "~/Library/Preferences/local.alexd-gh.wintaskmanager.plist",
      ]
end
