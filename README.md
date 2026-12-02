# Task Manager for Mac

**A Windows 11-style Task Manager for macOS.** Processes, Performance, App history, Startup apps, Users, Details and
Services, laid out and behaving like the Task Manager in Windows 11, built natively for macOS with live graphs,
per-process GPU, network and power use, and optional advanced pages for drivers, connections, disk space, power
sensors, Apple silicon internals and installed apps.

This repository is the [Homebrew](https://brew.sh) tap that distributes it. It holds the cask, the release
downloads and the documentation; the app's source code is not published.

![Task Manager for Mac: the Processes page](docs/images/processes.jpg)

| | |
|---|---|
| Latest version | **1.26** (build 120), 1 December 2026 ([what's new](#whats-new-in-126)) |
| Requires | macOS 14 Sonoma or later |
| Runs on | Apple silicon and Intel (universal app) |
| Price | Free for personal, non-commercial use in the United States ([license](#license)) |
| Signing | Signed with a Developer ID and notarized by Apple (since 1.23) |
| Author | [lxndrdndkv](https://github.com/lxndrdndkv) |

[Install](#install) · [First launch](#first-launch) · [What's new](#whats-new-in-126) · [Features](#features) · [Screenshots](#screenshots) ·
[Permissions and privacy](#permissions-and-privacy) · [Known limits](#known-limits) · [License](#license) ·
[Technical overview](docs/technical-overview.md) · [Release history](CHANGELOG.md)

## Install

```bash
brew install --cask alexd-gh/tap/win-task-manager
```

If Homebrew refuses to load a cask from an untrusted tap (Homebrew 7 and later), trust this tap first:

```bash
brew trust alexd-gh/tap
```

Without Homebrew, download `TaskManager-<version>.zip` from [Releases](https://github.com/alexd-gh/homebrew-tap/releases),
unzip it and drag **Task Manager** to Applications.

| Task | Command |
|---|---|
| Update | `brew upgrade --cask win-task-manager` |
| Uninstall | `brew uninstall --cask win-task-manager` |
| Uninstall and delete settings, app history, process samples and the administrator helper | `brew uninstall --zap --cask win-task-manager` |

## First launch

1. **Opens like any app.** Since 1.23 Task Manager is signed with a Developer ID and notarized by Apple, so macOS
   opens it without a warning. (Versions up to 1.22 were ad-hoc signed and needed **Open Anyway** in System Settings ›
   Privacy & Security.)
2. **License.** Task Manager shows its license and asks you to accept it before any window opens. Scroll to the end
   of the text to turn on **Accept**, which continues and is remembered; **Quit** (or Escape) closes the app. You're
   asked again only if the license terms change. The text is always available under Task Manager › About Task
   Manager › License….
3. **Administrator helper (since 1.25).** Task Manager then offers to set up its administrator helper, so every
   process shows its numbers and can be ended without a password each time. **Set Up Helper** opens System Settings ›
   General › Login Items, where you switch on **Task Manager** under Allow in the Background, once. **Not Now** skips
   it; you can set it up later in Settings › Administrator helper. See [Administrator helper](#administrator-helper).

<table>
  <tr>
    <td><img src="docs/images/license-prompt.jpg" alt="License prompt with Accept off"><br><sub>Accept is off until you reach the end</sub></td>
    <td><img src="docs/images/license-prompt-end.jpg" alt="License prompt at the end, Accept on"><br><sub>At the end, Accept turns on</sub></td>
  </tr>
</table>

## What's new in 1.26

Task Manager has a new app identifier, `com.region03.wintaskmanager` (it was `local.alexd-gh.wintaskmanager`).
Nothing looks different, and your settings come with it.

- **Settings carry over** on the first launch: license, theme, columns and the rest.
- **Approve Task Manager once more** in System Settings › General › Login Items › Allow in the Background. macOS
  ties background items to the identifier, so it treats this as a new app. If you had the administrator helper, Task
  Manager offers to set it up again; if you had Control-Shift-Escape when closed, it's switched on again by itself.
- **Open at login** needs switching on again in Settings, and macOS may ask again for Location (used only for the
  Wi-Fi name).
- An old "Task Manager" entry may stay listed in Login Items for a while; it no longer runs anything.

### 1.25

The administrator helper: approve it once, and Task Manager sees and manages every process without asking for your
password ([screenshots](docs/screenshots.md#administrator-helper-125)).

- **Every process shows its numbers.** System and other users' processes show CPU, memory, disk, power, threads and
  handles in Processes, Details and Users, instead of "—".
- **End task, priority and Efficiency mode work on any process**, and Properties › Network and Files list the open
  sockets and files of system processes too. Ending a critical system process still asks first.
- **System services without a password.** Services starts, stops and restarts System services, and Startup apps
  turns system daemons on and off, with no password prompt.
- **Offered once, after the license**, and from Settings › Administrator helper later. It updates itself with Task
  Manager. **Restart as administrator** stays available for anyone who doesn't set it up.
- **Fixed:** after Restart as administrator, the window comes to the front instead of opening behind other apps.

<table>
  <tr>
    <td><img src="docs/images/helper-prompt.jpg" alt="Set up the administrator helper? prompt"><br><sub>Offered once, after the license</sub></td>
    <td><img src="docs/images/details-system-processes.jpg" alt="Details with system processes showing memory"><br><sub>System processes show their numbers</sub></td>
  </tr>
</table>

### 1.24

Safety fixes from a second code review; nothing looks different.

- **Actions reach only the process you saw.** If an app quits and a new process gets its process ID before the list
  refreshes, End task, Force quit, Efficiency mode, priority and process samples now refuse instead of acting on the
  new process. This covers Connections, right-click menus and the Details selection.
- **Restart as administrator** starts the copy for the same processor type (Apple silicon or Intel) that was checked.

### 1.23

Task Manager is now signed and notarized, and the Not responding group asks before it force quits
([screenshots](docs/screenshots.md#force-quit-asks-first-123)).

- **No more Open Anyway.** The app is signed with a Developer ID and notarized by Apple, so it opens straight away
  after installing or updating. Because the signature changed, macOS may ask once more for Location access (used
  only for the Wi-Fi name), and if Open at login or Control-Shift-Escape stops working, switch it off and on in
  Settings. After that, permissions carry over to later updates.
- **Force quit asks first.** The button on a frozen app's row now says **Force quit**, which is what it does, and
  asks before closing the app, since unsaved work is lost. It acts on exactly the app the row showed.
- **Two copies of one app each get a row.** If you run a second copy of an app and only that copy freezes, it now
  shows up in the Not responding group instead of hiding under the first copy.
- **Safer Restart as administrator.** The administrator copy is staged in its own folder and checked against the
  running app by the kernel's own record of it; only copies Task Manager marked are cleaned up. Find open file,
  Connections and screenshot Copy act on exactly what they showed.

<table>
  <tr>
    <td><img src="docs/images/processes-not-responding.jpg" alt="Processes with a Not responding group and its Force quit button"><br><sub>A frozen app at the top, with Force quit</sub></td>
    <td><img src="docs/images/force-quit-confirm.jpg" alt="Force quit TextEdit? confirmation"><br><sub>Force quit asks first</sub></td>
  </tr>
</table>

### 1.22

A frozen app goes to the top, and the graph summary can be a slim strip
([screenshots](docs/screenshots.md#not-responding-group-122)).

- **Apps that stop responding move to the top.** Processes shows a red **Not responding** group above Apps, with
  how long the app has been frozen and a button on the row that force quits it (labelled **Force quit** since 1.23). It's on by default
  (Settings › Move apps that stop responding to the top), so the Status column now shows Not responding without
  Show advanced readings.
- **Summary as a horizontal strip.** The graph summary window can be a strip to leave on top of a game or a
  terminal. Right-click it (or View › Summary layout) to choose Vertical or Horizontal strip, show the title bar,
  set the opacity and turn single graphs on and off.
- **⌥⌘G shows and hides the summary**, and both layouts keep a steady size as the numbers change.

<table>
  <tr>
    <td><img src="docs/images/summary-strip.jpg" alt="Summary as a horizontal strip"><br><sub>The summary strip</sub></td>
    <td><img src="docs/images/summary-strip-menu.jpg" alt="Summary strip and its right-click menu"><br><sub>The summary strip and its menu</sub></td>
  </tr>
</table>

### 1.21

- **Restart as administrator works again for Homebrew and downloaded installs.** After you entered your password,
  macOS showed "Task Manager.app Not Opened" and stopped the administrator copy, because the copy kept the
  download's quarantine flag. The flag is now removed from the copy, which is still checked to be the exact program
  you already opened.

### 1.20

- **License prompt scrolls by trackpad.** On first launch, the license text now scrolls with a trackpad or Magic
  Mouse swipe, not only with a mouse wheel, so you can read it to the end and turn on **Accept**.

### 1.19

- **Smoother graphs.** With Extended graphs and Smooth motion on, the Performance graphs now slide evenly instead of
  pausing for a moment every second. Updates arrive on a steady beat, and an update that comes early carries on from
  where the graph is instead of making it jump.

### 1.18

Screenshots from the menus, a new license, and the last round of code-review fixes
([screenshots](docs/screenshots.md#screenshots-of-any-page-118)).

- **Screenshots of any page.** File › Screenshot and the menu bar icon's Screenshot menu save or copy a picture of
  any page, a chosen Performance graph, or every page at once (⇧⌘S saves the page you're on, ⌃⇧⌘S copies it). No
  Screen Recording permission is needed. Settings › Screenshots picks the folder, whole window or page only, and PNG
  or JPEG.
- **Menus stay open.** Submenus such as View › Update speed no longer close by themselves after a second.
- **Less background work.** Open handles are counted every second only while Details is open, nettop stops while
  updates are paused, and app icons are kept. The Processes page uses about a fifth less CPU.
- **Sturdier.** Commands Task Manager runs can't stall it or fill memory, App history loads in the background, Disk
  space reads large folders as a stream (Stop works at once), lookups and caches are capped, and readings from
  undocumented interfaces are range-checked.
- **Smaller fixes.** A process that starts another program shows the new name within 30 s; Properties no longer
  shows an environment variable as an argument; a second Move to Trash in one Disk space scan works again; Update in
  Terminal is offered only for the Homebrew copy and says when brew fails.
- **License version 3.** Free for personal, non-commercial use in the United States only, as is, with a privacy
  section: no personal information is collected or shared. You're asked once to accept it.
- **About** names the author as lxndrdndkv and links this tap for downloads, docs and issues.

### 1.17

More fixes from the code review ([screenshots](docs/screenshots.md#administrator-copy-acts-for-you-117)).

- **Restart as administrator works for you.** The administrator copy now acts for your account, not root's:
  Services and Startup apps list and change your own agents (before, they were empty there), Installed apps' Open
  starts apps as you, and `~` in Run new task means your home folder.
- **Safer settings handover.** The administrator copy takes your settings only from a small file you own, and only
  Task Manager's own settings. A cancelled restart deletes the file.
- **App history is yours only.** It records only your own processes, stops counting network use when readings go
  stale, drops days older than 30 while running, and keeps its file private. A damaged file loads what's valid and
  is set aside.
- **Installed apps checks signatures.** Apple and App Store status come from the app's signature, not its name or a
  receipt file. Files of apps that share an ID are no longer ticked for Uninstall.
- **Safer Move to Trash in Disk space.** It checks the item is still the one scanned, before and after moving it,
  and puts it back if not.
- **Connections:** a program listening on one network address counts as open to the network ("Open on one
  address").

### 1.16

Safety fixes from a code review; nothing looks different.

- **Actions reach only the process you chose.** End task, End process tree, Efficiency mode, priority and process
  samples remember which process you picked. If it quits and macOS gives its ID to a new process, for example while
  a confirmation is open, Task Manager leaves the new one alone.
- **Safer Run new task as administrator.** The output is written to your log by your own account, never by the
  administrator one, and the log is private to you.
- **Safer Restart as administrator.** Task Manager runs a checked copy of itself from a folder only the
  administrator can change.
- **Smaller fixes.** Restart is offered only for the real Finder, Dock and the other system apps it applies to.
  Changing kernel_task's priority no longer changes Task Manager's own. The download no longer contains folder names
  from the Mac it was built on.

### 1.15

- **Clearer Wi-Fi name note.** With Location Services turned off for the whole Mac, the Wi-Fi page said Task
  Manager's own Location access was off. It now says Location Services is off for this Mac, and its link opens
  System Settings.
- **Not responding checked.** With Show advanced readings on, an app whose main thread is stuck (here, waiting on a
  server that never answers) shows "Not responding" once macOS flags it as hung.

![Wi-Fi page with Location Services off](docs/images/wifi-location-services-off.jpg)

### 1.14

- **Startup apps' Running now column sorts properly.** Click its header to put the running items together; it used
  to sort by the item's name.
- **Clearer NPU page.** On some Macs macOS reports no Neural Engine energy at all, even to an administrator. The page
  now says so, instead of suggesting Restart as administrator.

![Startup apps sorted by Running now](docs/images/startup-running-now.jpg)

### 1.13

- **View network details fits every column.** 1.12 meant to fix this but didn't: Packets out, Errors and MTU were
  still cut off. The sheet is wider now and all ten columns show without scrolling.

![View network details with all ten columns](docs/images/network-details.jpg)

### 1.12

- **Efficiency mode shows.** Turning it on worked, but on macOS 27 the Status column and the leaf never said so, and
  the button couldn't turn it off again. Now the process shows the leaf and "Efficiency mode" while it's on, and the
  same button turns it off.
- **Smaller fixes:** Startup apps' Disabled time column fits the whole date, and the View and Window menus no longer
  offer window-tab commands.

![Details page with a process in Efficiency mode](docs/images/details-efficiency-mode.jpg)

### 1.11

- **Check for updates.** Task Manager › Check for Updates… asks GitHub for the latest release and shows what's new.
  Installed with Homebrew? **Update in Terminal** runs `brew upgrade --cask` for you. Downloaded? **Download** opens
  the release. Skip a version or be reminded later. Also in Settings › Updates (Check now) and in About.
- **Automatic checks are opt-in.** Once a day, with a bar at the top of the window when a new version is out. New
  installs get an unticked box on the first-run license prompt; if you already have Task Manager, turn it on in
  **Settings › Updates**, where it starts off. A check sends nothing about you or your Mac.

![Task Manager 1.11 is available](docs/images/update-window.jpg)

### 1.10


- **No Apple silicon page on Intel Macs.** The Advanced section leaves out the Apple silicon page on an Intel Mac,
  where it has nothing to show. The other Advanced pages keep their shortcuts (Installed apps stays ⌥⌘6, System info
  ⌥⌘7).

### 1.9


- **License version 2.** Liability is now capped at US $1 in direct damages instead of excluded outright. New
  clauses cover sensitive information in what you save or copy, no data collection, no support, California law and
  your consumer rights. It's still free to use, also commercially ([summary](#license)). Everyone is asked once to
  accept the new text, and **Accept turns on after you scroll to the end of the license**.
- **A smaller download.** The Control-Shift-Escape helper is now its own 177 KB program instead of a second copy of
  the app: the installed app drops from 37 MB to 20 MB and the ZIP from 12 MB to 7.7 MB.
- **Installed apps** finds folders named after an app's vendor (such as `Application Support/BraveSoftware`), marked
  "vendor" and unticked in Uninstall, and the Opened column shows "Now" or "Unknown" with the reason instead of "—".

1.8 added the **System info** page (⌥⌘7), the full report of Apple's System Information app; see the
[screenshot tour](docs/screenshots.md#system-info-18) and the [release history](CHANGELOG.md).

1.7 added the Installed apps page with Uninstall; 1.6 made End task and publishers safer; 1.5 added core kinds on
the CPU page and a memory graph split by type; earlier releases added open handles per process, Find open file or
port and background Disk space scans. Every change is in the [release history](CHANGELOG.md), with pictures in the
[screenshot tour](docs/screenshots.md#new-in-12-to-111).

## Features

### Pages

| Page | What it shows | What you can do |
|---|---|---|
| **Processes** | Apps (with their helpers nested), background processes and macOS processes, with apps that stopped responding in their own group at the top; CPU, memory, disk, network and GPU as a heat map with totals in the header; power usage and its trend (Very low … Very high) | End task, force quit, efficiency mode, switch to, create a process sample, open file location, search online, properties; choose columns by right-clicking the header |
| **Performance** | CPU (overall or per core, each core tagged efficiency or performance), memory (in use, or split by type), one tile per disk, each Wi-Fi and Ethernet adapter, GPU (3D and tiler), and battery on Macs that have one; 60 seconds of history each | Copy a summary, graph summary view, network details |
| **App history** | CPU time, network and energy per app over the last 30 days, recorded while Task Manager runs | Delete usage history |
| **Startup apps** | Launch agents and daemons with publisher, status, whether running now, when disabled, type and command | Enable or disable, properties, open file location |
| **Users** | Each signed-in user, including remote sessions, plus grouped system accounts | Process actions, sign out |
| **Details** | Every process, with open handles split into files, sockets and pipes (hover for the breakdown), and optional columns such as architecture, CPU time, peak memory, disk read/written, GPU, elevated, parent PID and start time | End task or process tree, set priority, efficiency mode, process sample, properties with Network and Files tabs |
| **Services** | launchd services: your agents (User) and system daemons (System), with PID, description and state | Start, stop, restart |
| **Settings** | Theme, start page, update speed, open at login, always on top, menu bar icon, hide when minimized, Control-Shift-Escape, graph style, advanced readings and pages, update checks | — |

### Advanced pages

Switched on in Settings, an **Advanced** section adds pages that Windows Task Manager doesn't have:

| Page | What it shows |
|---|---|
| **Drivers** | Loaded kernel extensions, installed kernel and driver extensions, and system extensions |
| **Connections** | Every open network connection by process, with remote host names, service names and traffic, plus a Firewall settings shortcut |
| **Disk space** | A scan of a volume as a treemap and folder list, with file categories and a history of earlier scans; a scan keeps running while you use other pages |
| **Power and frequency** | Power, voltage, current, temperature and fan sensors as a tree, with live values and their minimum and maximum |
| **Apple silicon** | The CPU cluster layout, GPU performance states with their frequencies and voltages, energy per chip block, and media engine activity (Apple silicon Macs only) |
| **Installed apps** | Every installed app with its size, version, last-opened date, publisher and the files it keeps in Library; Uninstall moves the app and the files you choose to the Trash |
| **System info** | The full hardware, network and software report of Apple's System Information app, searchable, with Copy and Save as text |

### Also

- **Find open file or port** (Edit menu, ⇧⌘O): which processes hold a file, folder, volume or network port open.
- **Open handles** per process: Properties › Network shows live sockets with state and traffic, Properties › Files
  every open file, folder, device and pipe.
- **Double-click the title row** to fill the screen, leaving the menu bar and Dock visible, as maximizing does on
  Windows.
- **Menu bar icon** with live CPU use, a floating **graph summary** window (a vertical list or a horizontal strip,
  with opacity and a choice of graphs) and a compact **Fewer details** window.
- **Extended graphs**: an optional graph style with smooth glowing curves coloured by level and LED meters.
- **Show advanced readings**: CPU clock speed, Neural Engine (NPU) power, temperatures and "Not responding" status.
- **Administrator helper** (since 1.25): approve it once and every process shows its numbers and can be ended,
  without a password each time. Without it, **Restart as administrator** (File menu) does the same for one session.
  Ending a critical system process asks first.
- **Control-Shift-Escape** brings Task Manager forward and, if you switch it on, also opens it when it isn't running.
- **Screenshots** (File menu and the menu bar icon, ⇧⌘S): a picture of any page, a Performance graph or every page,
  saved or copied, without Screen Recording permission.
- **Check for updates** (Task Manager menu): shows what's new and updates a Homebrew install in Terminal; daily
  checks are opt-in.
- **One copy only**, as on Windows: launching it again brings the running window forward.
- **Light and dark app icon**; on macOS 26 and later the Dock and Finder switch with dark mode.

### Administrator helper

macOS shows a process's CPU, memory and disk use, and lets it be ended, only to its owner or an administrator. The
administrator helper is a small part of Task Manager that runs as root, started by macOS when Task Manager needs it
and stopped after a minute without use.

- **Setting it up:** at first launch, or Settings › Administrator helper › **Set up helper…**, then switch on
  **Task Manager** in System Settings › General › Login Items › Allow in the Background. The card says **On** when
  it works.
- **What it does:** readings and open handles for every process; End task, End process tree, Restart, priority
  and Efficiency mode on any process; starting, stopping and restarting system services and turning system daemons
  on and off. Task Manager asks it only for what macOS won't let it do itself.
- **What it won't do:** it answers only Task Manager signed by the same developer, never runs a command you type,
  never ends launchd or itself, and checks that a process is still the one you chose. Services registered by other
  apps from their own bundles still ask for your password.
- **Removing it:** Settings › Administrator helper › **Remove helper**, or switch Task Manager off in Login Items.
  `brew uninstall --zap` removes it too. Without it, **Restart as administrator** works as before.

<table>
  <tr>
    <td><img src="docs/images/settings-helper-on.jpg" alt="Settings: Administrator helper On"><br><sub>Settings › Administrator helper</sub></td>
    <td><img src="docs/images/properties-root-files.jpg" alt="Properties › Files of a system process"><br><sub>Open files of a system process</sub></td>
  </tr>
</table>

### Keyboard shortcuts

| Shortcut | Action | Shortcut | Action |
|---|---|---|---|
| ⌘F | Search | ⌘N | Run new task |
| ⌘1 – ⌘8 | Switch page | ⌥⌘1 – ⌥⌘7 | Advanced pages (when on) |
| ⌘R | Refresh now | ⌘⌫ | End task |
| ⌘E | Efficiency mode | ⌘I | Properties (Details) |
| ⇧⌘C | Copy summary | ⌥⌘D | Fewer details |
| ⌥⌘G | Show or hide graph summary | ⌥⌘T | Always on top |
| ⇧⌘O | Find open file or port | ⌃⇧⎋ | Show Task Manager |

## Screenshots

Every page, with a caption, is in the [screenshot tour](docs/screenshots.md). Personal details are covered with
grey bars.

<table>
  <tr>
    <td width="33%"><a href="docs/screenshots.md#cpu"><img src="docs/images/performance-cpu.jpg" alt="Performance: CPU"></a><br><sub>Performance: CPU</sub></td>
    <td width="33%"><a href="docs/screenshots.md#memory"><img src="docs/images/performance-memory.jpg" alt="Performance: Memory"></a><br><sub>Performance: Memory</sub></td>
    <td width="33%"><a href="docs/screenshots.md#gpu"><img src="docs/images/performance-gpu.jpg" alt="Performance: GPU"></a><br><sub>Performance: GPU</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#disk"><img src="docs/images/performance-disk.jpg" alt="Performance: Disk"></a><br><sub>Performance: Disk</sub></td>
    <td><a href="docs/screenshots.md#wi-fi"><img src="docs/images/performance-wifi.jpg" alt="Performance: Wi-Fi"></a><br><sub>Performance: Wi-Fi</sub></td>
    <td><a href="docs/screenshots.md#battery"><img src="docs/images/performance-battery.jpg" alt="Performance: Battery"></a><br><sub>Performance: Battery</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#app-history"><img src="docs/images/app-history.jpg" alt="App history"></a><br><sub>App history</sub></td>
    <td><a href="docs/screenshots.md#startup-apps"><img src="docs/images/startup-apps.jpg" alt="Startup apps"></a><br><sub>Startup apps</sub></td>
    <td><a href="docs/screenshots.md#users"><img src="docs/images/users.jpg" alt="Users"></a><br><sub>Users</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#details"><img src="docs/images/details.jpg" alt="Details"></a><br><sub>Details</sub></td>
    <td><a href="docs/screenshots.md#services"><img src="docs/images/services.jpg" alt="Services"></a><br><sub>Services</sub></td>
    <td><a href="docs/screenshots.md#settings"><img src="docs/images/settings.jpg" alt="Settings"></a><br><sub>Settings</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#about-and-license"><img src="docs/images/about.jpg" alt="About Task Manager"></a><br><sub>About</sub></td>
    <td><a href="docs/screenshots.md#settings"><img src="docs/images/settings-other.jpg" alt="Settings: other options"></a><br><sub>Settings: other options</sub></td>
    <td><a href="docs/screenshots.md#about-and-license"><img src="docs/images/about-license.jpg" alt="License"></a><br><sub>License</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#drivers"><img src="docs/images/advanced-drivers.jpg" alt="Advanced: Drivers"></a><br><sub>Advanced: Drivers</sub></td>
    <td><a href="docs/screenshots.md#connections"><img src="docs/images/advanced-connections.jpg" alt="Advanced: Connections"></a><br><sub>Advanced: Connections</sub></td>
    <td><a href="docs/screenshots.md#disk-space"><img src="docs/images/advanced-disk-space.jpg" alt="Advanced: Disk space"></a><br><sub>Advanced: Disk space</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#power-and-frequency"><img src="docs/images/advanced-power.jpg" alt="Advanced: Power and frequency"></a><br><sub>Advanced: Power and frequency</sub></td>
    <td><a href="docs/screenshots.md#apple-silicon"><img src="docs/images/advanced-apple-silicon.jpg" alt="Advanced: Apple silicon"></a><br><sub>Advanced: Apple silicon</sub></td>
    <td><a href="docs/screenshots.md#installed-apps"><img src="docs/images/advanced-installed-apps.jpg" alt="Advanced: Installed apps"></a><br><sub>Advanced: Installed apps</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#system-info"><img src="docs/images/advanced-system-info.jpg" alt="Advanced: System info"></a><br><sub>Advanced: System info</sub></td>
    <td><a href="docs/screenshots.md#system-info"><img src="docs/images/system-info-graphics.jpg" alt="System info: Graphics/Displays"></a><br><sub>System info: Graphics/Displays</sub></td>
    <td></td>
  </tr>
</table>

### With Extended graphs

The same app with Settings › Extended graphs on: glowing curves coloured by level, LED meters, status lights and
level bars on every page. All of them are in the [tour](docs/screenshots.md#extended-graphs).

<table>
  <tr>
    <td width="33%"><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-cpu.jpg" alt="Extended graphs: CPU"></a><br><sub>CPU</sub></td>
    <td width="33%"><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-memory.jpg" alt="Extended graphs: Memory"></a><br><sub>Memory</sub></td>
    <td width="33%"><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-gpu.jpg" alt="Extended graphs: GPU"></a><br><sub>GPU</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-disk.jpg" alt="Extended graphs: Disk"></a><br><sub>Disk</sub></td>
    <td><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-wifi.jpg" alt="Extended graphs: Wi-Fi"></a><br><sub>Wi-Fi</sub></td>
    <td><a href="docs/screenshots.md#extended-performance"><img src="docs/images/extended-performance-battery.jpg" alt="Extended graphs: Battery"></a><br><sub>Battery</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#extended-processes"><img src="docs/images/extended-processes.jpg" alt="Extended graphs: Processes"></a><br><sub>Processes</sub></td>
    <td><a href="docs/screenshots.md#extended-pages-without-graphs"><img src="docs/images/extended-app-history.jpg" alt="Extended graphs: App history"></a><br><sub>App history</sub></td>
    <td><a href="docs/screenshots.md#extended-pages-without-graphs"><img src="docs/images/extended-startup-apps.jpg" alt="Extended graphs: Startup apps"></a><br><sub>Startup apps</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#extended-advanced-pages"><img src="docs/images/extended-advanced-power.jpg" alt="Extended graphs: Power and frequency"></a><br><sub>Power and frequency</sub></td>
    <td><a href="docs/screenshots.md#extended-advanced-pages"><img src="docs/images/extended-advanced-apple-silicon.jpg" alt="Extended graphs: Apple silicon"></a><br><sub>Apple silicon</sub></td>
    <td><a href="docs/screenshots.md#extended-graphs"><img src="docs/images/extended-settings.jpg" alt="Extended graphs settings"></a><br><sub>Extended graphs settings</sub></td>
  </tr>
  <tr>
    <td><a href="docs/screenshots.md#extended-advanced-pages"><img src="docs/images/extended-advanced-installed-apps.jpg" alt="Extended graphs: Installed apps"></a><br><sub>Installed apps</sub></td>
    <td></td>
    <td></td>
  </tr>
</table>

## Permissions and privacy

Task Manager has **no telemetry, no analytics and no accounts**, and checks for updates only when you ask or switch
it on. It reads the state of your own Mac and keeps what it records on your Mac.

| Access | When | Why |
|---|---|---|
| Administrator helper (Login Items) | Only if you set it up, at first launch or in Settings › Administrator helper | A small part of Task Manager runs as root so it can read and manage every process; approved once in System Settings › General › Login Items, removed with **Remove helper** |
| Administrator password or Touch ID | Without the helper: when you disable a system startup item, control a system service or restart as administrator | These change system-wide settings or need root |
| Location | Only if you allow it, for the Performance page's Wi-Fi tile | macOS shows the Wi-Fi network name only to apps with Location access. Your location itself is never read |
| Login items | Only if you switch on Open at login or Control-Shift-Escape when closed | Registers the app, or its small hotkey helper, as a login item; switch it off in Settings |
| Other apps' data | Only if macOS asks, when you select a sandboxed app on Advanced › Installed apps | Sizing an app's container in `~/Library/Containers` reads another app's data; if you don't allow it, the size shows "—" |
| App Management | Only if macOS asks, when you uninstall an app | macOS may require this permission before one app can delete another; Task Manager says so if the move is blocked |
| Network | Only on the Advanced › Connections page | Looks up the names of remote hosts you're already connected to (reverse DNS); switch it off with **Look up host names**. **Search online** opens your web browser |
| Network (updates) | Only when you choose Check for Updates, or once a day if you switch on **Check for updates automatically** (off unless you tick it) | Asks GitHub's public API for the latest release of this tap. No account, identifier or details about your Mac are sent; GitHub sees your IP address, as with any download |

**Files it writes:**

| Location | Contents |
|---|---|
| `~/Library/Preferences/com.region03.wintaskmanager.plist` | Settings, license acceptance, startup-item disable dates, disk scan history (`local.alexd-gh.wintaskmanager.plist` before 1.26) |
| `~/Library/Application Support/Task Manager/` | App history (30 days; older days are deleted) |
| `~/Library/Logs/Task Manager/` | Process samples you create, and the output of commands run as administrator |

`brew uninstall --zap` deletes all three, and the settings files of earlier versions
(`local.alexd-gh.wintaskmanager.plist` before 1.26, `local.alexander.wintaskmanager.plist` before 1.2).

## Known limits

These are macOS rules, not bugs.

- **Other users' and root processes** show "—" for CPU, memory, disk and power, and can't be ended, unless the
  administrator helper is on or you restart as administrator. The helper needs the notarized download or Homebrew
  install; a copy built yourself without a Developer ID can't use it.
- **Per-process network** updates about every 5 seconds and can miss processes that live shorter than that.
- **Open handles** (Handles columns, Network and Files tabs, Find open file or port) are readable only for your own
  processes, unless the administrator helper is on (Handles columns and Properties) or you restart as administrator.
  Find open file or port still searches only your own processes with the helper; it says how many it couldn't search.
- **CPU speed** on Apple silicon needs Show advanced readings; otherwise "Load average" stands in for "Speed".
- **GPU** shows overall, 3D and tiler use. macOS has no Copy or Video engine breakdown, GPU temperature or driver version.
- **Startup changes** take effect at the next sign-in or restart.
- **Advanced readings and the Apple silicon and Power pages** use undocumented macOS interfaces, so a macOS update
  can change or break individual readings. Some energy readings need administrator rights on recent macOS.

Where each number comes from is in the [technical overview](docs/technical-overview.md).

## License

Task Manager for Mac is **freeware** (license version 3). The full text is in [LICENSE](LICENSE).

- **By installing or using it you agree to the license.** If you don't agree, don't use it, and delete every copy
  immediately.
- **You may** use it free of charge for your own **personal, non-commercial use, in the United States only**, and
  give unmodified copies free of charge to other people in the US for their personal use, with the license included.
- **You may not** use it for any commercial purpose (including in or for a business, government or other
  organization), install, use or distribute it **outside the United States** (including the EU and EEA), sell, rent
  or sublicense it, modify or reverse engineer it (except where the law allows), remove its copyright notice, or
  present it as your own.
- **It's provided as is,** with all faults and no warranty of any kind, express or implied. The author takes no
  responsibility for it, its results or its effects on your Mac or data. Task Manager can end processes, change
  startup items and services, move apps and files to the Trash and run commands as administrator: you alone are
  responsible for what you do with it.
- **No liability.** To the maximum extent the law allows, the author isn't liable for any damages, direct or
  indirect. If you're dissatisfied, your only remedy is to stop using it and delete it.
- **Your privacy.** Task Manager **doesn't collect, store, sell or share any personal information**. It has no
  accounts, analytics, tracking, ads or crash reports, and sends nothing about you or your Mac to the author or
  anyone else. The optional daily update check asks GitHub for the latest version and sends nothing about you.
- **Your responsibility for what you share.** What you save or copy from it, such as process samples, summaries and
  exported lists, can contain user names, paths and network addresses: sharing them is up to you.
- **No support** is promised. The license is governed by **California and US federal law**.
- **The source code is not licensed** and is not part of this repository.

The app is written in Swift with Apple's frameworks only and contains **no third-party code or libraries**, so no
other licenses apply to it. Installing through this tap uses Homebrew, a separate project under its
[own license](https://github.com/Homebrew/brew/blob/master/LICENSE.txt).

Windows is a trademark of Microsoft Corporation; macOS and Mac are trademarks of Apple Inc. Task Manager for Mac is
not affiliated with, endorsed or sponsored by Microsoft or Apple.

## Support

Found a problem or have an idea? [Open an issue](https://github.com/alexd-gh/homebrew-tap/issues) with your macOS
version, your Mac model and the Task Manager version shown in About.
