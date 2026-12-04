cask "win-task-manager" do
  version "1.28"
  sha256 "d9545e2bb5f08c33d8ed468b24fb1ef33f5100ffd3ef35e19ea1e3d90165f09c"

  url "https://github.com/alexd-gh/task-manager-mac/releases/download/v#{version}/TaskManager-#{version}.zip"
  name "Task Manager"
  desc "Windows 11-style task manager"
  homepage "https://github.com/alexd-gh/task-manager-mac"

  depends_on macos: :sonoma

  app "Task Manager.app"

  uninstall quit: [
    "com.region03.wintaskmanager",
    "com.region03.wintaskmanager.hotkey",
    "local.alexd-gh.wintaskmanager",
    "local.alexd-gh.wintaskmanager.hotkey",
  ]

  # The administrator helper (a launchd daemon registered by the app). Only on zap: `uninstall` also runs on every
  # upgrade, and removing the helper then would ask for a password at each update.
  zap launchctl: [
        "com.region03.wintaskmanager.helper",
        "local.alexd-gh.wintaskmanager.helper",
      ],
      trash:     [
        "~/Library/Application Support/Task Manager",
        "~/Library/Logs/Task Manager",
        "~/Library/Preferences/com.region03.wintaskmanager.plist",
        "~/Library/Preferences/local.alexander.wintaskmanager.plist",
        "~/Library/Preferences/local.alexd-gh.wintaskmanager.plist",
      ]
end
