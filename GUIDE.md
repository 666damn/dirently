<div align="center">
  <a href="GUIDE.zh-CN.md">简体中文</a> · <a href="GUIDE.md">English</a>
</div>

# Dirently user guide

Control your own computers from another computer, a phone or a tablet. Your
devices connect directly to each other. No account needed.

[Getting started](#getting-started) ·
[macOS](#macos-first-launch) ·
[Windows](#windows-first-launch) ·
[Android](#android) ·
[iPhone and iPad](#iphone-and-ipad) ·
[Remote microphone](#remote-microphone) ·
[AI tools](#ai-tools) ·
[Shortcuts](#keyboard-shortcuts) ·
[Data usage](#data-usage) ·
[Can't connect?](#cant-connect) ·
[Updates](#updates) ·
[Uninstall](#uninstall)

## Getting started

1. **Install Dirently** on the computer you want to control and on the device
   you connect from. Download the Windows, Mac and Android versions from
   [dirently.com](https://dirently.com/#download) (they are also on
   [Releases](../../releases)). For iPhone and iPad, see
   [iPhone and iPad](#iphone-and-ipad).
2. **Create a group** on one of them: on the **Devices** page, click
   **Create group**. Enter a **Group name** and a **Group password** (at least
   10 characters and not a common one; **Generate strong password** makes one), keep
   **Private group**, and click **Create and join**.
3. **Join the group** on the other device: click **Find group**, search for the
   name, click **Join**, type the password and click **Join group**. If the
   search does not find it, type the full group name: some groups are hidden
   from the lobby. With a
   one-time invitation from the group's administrator, click **Use an
   invitation** in **Find group** instead and paste the code or link.
4. **Check that the computer is shared.** Sharing is on by default: the
   computer's own card then shows **Stop sharing**. If it shows
   **Share this device**, click it.
5. **Connect:** on the other device, click **Connect** on that computer's card.

Good to know:

- A new group is shown in the lobby: anyone who opens **Find group** sees its
  name. Use a strong password and share it only with people you trust.
- To keep a group out of the lobby, an administrator opens **Manage group** →
  **Settings and permissions** → **Lobby visibility** on Windows or Android
  (0.2.66 or later), picks one of these and clicks **Save lobby visibility**.
  Whichever you pick, joining from the lobby needs the group password.

  | Choice | Who can find it |
  |---|---|
  | **Show in the lobby** (default) | Anyone who opens **Find group** sees it. |
  | **Hide from the lobby, allow search** | Not in the list, but any part of its name or ID finds it. |
  | **Hide from the lobby, full name only** | Only the full group name or the full ID finds it. |
- To add a device without giving out the password, open **Manage group** →
  **Invitations and protection** → **Invite a new device**. Each invitation
  (code, link or QR code) admits one device once. There you can also turn on
  **Require administrator approval**: a correct password then only sends an
  application, which an administrator approves. If someone keeps guessing the
  password, administrators see a warning there.
- After 10 wrong passwords, a device is blocked from that group until the
  group's administrator unbans it (**Manage group** → **Bans** → **Unban**).
- In **Manage group**, an administrator can set a computer to **Only be
  controlled**: the group can still connect to it, but it cannot connect to
  other devices. **Allow controlling others** undoes it.
- Update your devices when a new version comes out (see [Updates](#updates)).
  Older versions still connect.

## macOS first launch

You need an Apple Silicon Mac with macOS 13 or later.

1. Open `Dirently-<version>-arm64.pkg` and follow the installer. The package is
   signed with our Developer ID and notarized by Apple, so macOS opens it
   without a warning.
2. Dirently then starts in the background. Click its menu bar icon and choose
   **Show Dirently**, or open it from Applications.
3. Turn on these permissions in **System Settings → Privacy & Security**. A Mac
   that only controls other devices does not need the first two.

| Permission | Why |
|---|---|
| Screen Recording (macOS 15 and later: Screen & System Audio Recording) | To send this Mac's screen and sound. |
| Accessibility | So the other device's mouse and keyboard can control this Mac, and for the F12 emergency disconnect. |
| Input Monitoring | Recommended: makes the F12 emergency disconnect more reliable and avoids stuck keys after a session. macOS does not ask for it; click **+** below the list and add Dirently yourself. |
| Microphone | Only to send this Mac's microphone to a computer you control. |
| Local Network | To connect directly to devices on your network. Allow it when asked. |

If macOS asks you to quit and reopen Dirently, do it. The lists show it as
Dirently; if you also see dirently-host, turn that on too.

Closing the window does not quit Dirently; it stays in the menu bar so the Mac
stays reachable. To quit, choose **Exit** from the menu bar icon.

## Windows first launch

You need Windows 10 or 11, 64-bit.

1. Run `Dirently-Setup-<version>.exe`.
2. If you see **Windows protected your PC**, click **More info**, then
   **Run anyway**. The beta installer is not code-signed.
3. Click **Yes** to allow changes. Setup adds a background service, firewall
   rules, a virtual display driver (so a PC without a monitor can be shared)
   and, if missing, the ViGEmBus driver for remote gamepads.
4. Dirently opens and from now on starts with Windows (**Settings → General →
   Start Dirently with Windows**). Closing the window keeps it running in the
   notification area.

## Android

The Android app controls your computers. The phone itself can't be controlled.
You need Android 12 or later.

1. On the phone, download the `.apk` from
   [dirently.com](https://dirently.com/#download) (it is also on
   [Releases](../../releases/latest)) and open it. Allow your browser or file
   manager to install apps (**Allow from this source**), then tap **Install**. If Play Protect warns
   about an unknown app, you can still install it.
2. Create or join a group as in [Getting started](#getting-started). Computers
   that are online and shared appear in the list. Tap **Connect**.
3. In a session, tap the small tab at the top for the session menu:
   **Keyboard**, **Input** (touch, trackpad or virtual mouse), **Screen
   orientation**, **Gamepad** (on-screen, Windows computers only),
   **Microphone passthrough**, **Files** and **Disconnect**.

Good to know:

- **Zoom:** spread two fingers to enlarge the picture, up to 4 times; pinch to
  make it smaller. While it is enlarged, move your finger or the pointer to
  the edge of the screen to move the picture. **Reset zoom** in the session
  menu brings back the normal size; it appears only while the picture is
  enlarged. Turning the phone resets it too. Dragging with two fingers still
  scrolls.
- **Screen orientation:** choose **Auto landscape**, **Portrait** or **Follow
  system** in the session menu, or in **Settings** → **General** → **Session
  screen orientation**; it is the same setting. In portrait the picture fits
  the width of the screen and keeps its landscape shape.
- The on-screen **Gamepad** is shown only in landscape. In portrait the button
  is greyed out and says **Available in landscape.** A connected gamepad works
  in both.
- The network latency shown in a session is the full round trip. 0.2.65 and
  earlier showed half of it, so after the update the number is about twice as
  high. Nothing got slower.

## iPhone and iPad

The iPhone and iPad app controls your computers. The iPhone or iPad itself
can't be controlled. You need iOS or iPadOS 17 or later; the same app works on
both.

1. Install Dirently from the
   [App Store](https://apps.apple.com/app/id6817623617). The App Store version
   is not yet available in mainland China: there, install Apple's TestFlight
   app first, then join the
   [public beta on TestFlight](https://testflight.apple.com/join/cQFb6pPh).
2. Open Dirently. When iOS asks to find devices on your local network, allow
   it.
3. Create or join a group as in [Getting started](#getting-started). Computers
   that are online and shared appear in the list. Tap **Connect**.
4. In a session, tap the small tab at the top for the session menu:
   **Input** (direct touch, trackpad or virtual mouse), **Keyboard** with the
   [phone shortcut bar](#keyboard-shortcuts), **Gamepad** (on-screen, Windows
   computers only), **Files**, **Microphone passthrough** and **Disconnect**.
   You can also change the resolution, refresh rate, codec and bandwidth there.

Good to know:

- The clipboard is shared with the computer.
- In **Files** you can upload photos, videos and documents to the computer.
  Files you download from it are saved in the Files app, under
  **On My iPhone** (or **On My iPad**) → **Dirently**.
- Hardware keyboards, mice and trackpads work too. Game controllers work with
  Windows computers.
- After you switch to another app, iOS keeps the session for only about 30
  seconds.

## Remote microphone

You can send your microphone to the computer you control, so its apps (a call,
a game) hear you. That computer, Windows or Mac, needs the free **VB-CABLE**
driver. Dirently does not include it.

1. On the computer you control, install VB-CABLE from
   https://vb-audio.com/Cable/ and restart. VB-CABLE is donationware under
   VB-Audio's own license.
2. There, **Settings → Sound → Virtual microphone bridge** should say
   **VB-CABLE detected: …**. If it says **VB-CABLE was not detected on this
   device.**, finish the install, restart, and click **Check again**.
3. On the device you control from, turn on **Microphone passthrough** in
   **Settings → Sound** or in the session menu.

In the session menu, **Microphone - Ready** means it works. With
**(remote default input)**, Dirently also made VB-CABLE the remote default
microphone for the session. **Remote virtual microphone missing** means
VB-CABLE is not installed there: use **Get VB-CABLE**, then
**Retry detection**. If an app still can't hear you, pick the VB-CABLE
microphone in that app (on Windows: **CABLE Output**).

## AI tools

An AI tool that supports MCP can see and control another Windows computer in
your group through Dirently, for example to change settings there, sort files
or check how far a program has got. The computer to be controlled allows this by
default, with nothing to set up there; you can turn it off on that computer.

What you need:

- Two Windows computers with 0.2.66 or later, in the same group. Macs, phones
  and tablets can't be used for this yet.
- Dirently running on both. The computer you control from must be signed in to
  Windows; the one to be controlled may be locked, or have nobody signed in.
- The AI tool runs on the computer you control from and can start a local MCP
  server (stdio). AI tools that only accept a web address don't work.

**The controlled computer: allowed by default, and how to turn it off**

**Allow AI control** is on by default, also after the update to 0.2.66. Every
device in your group that may connect to this computer can let an AI tool see
its screen, read window titles and interface text, use its mouse and keyboard,
and read and write its text clipboard, also in windows with administrator
rights, on Windows' permission prompts and in Dirently's settings.

- **To keep AI tools out:** open **Settings → Sharing** on this computer and
  turn off **Allow AI control**. A running AI connection ends at once and no new
  one can start. Turn it off if there is anyone in the group you don't trust.
- **To decide each time:** turn on **Ask on every AI connection**. Whenever an
  AI tool wants to connect, this computer then shows **Approve AI connection**
  with the device it comes from and the permissions. It connects only if someone
  clicks **Approve** within 15 seconds, so not while nobody is at the computer.

**Add Dirently to your AI tool**

Do this on the computer you control from, once for each AI tool.

1. In the AI tool, find the place where MCP servers are added. It is usually in
   its settings, or a configuration file.
2. Add a local (stdio) server with these values:

   | Field | Value |
   |---|---|
   | Name | `dirently` |
   | Command | `C:\Program Files\Dirently\dirently-mcp.exe` |
   | Arguments | leave empty |
   | Environment variables, password, token | none needed |

   Tools with a JSON configuration file usually take it like this; write each
   backslash in the path twice:

   ```json
   {
     "mcpServers": {
       "dirently": {
         "command": "C:\\Program Files\\Dirently\\dirently-mcp.exe"
       }
     }
   }
   ```

   If the file already has `mcpServers`, add only the `dirently` part to it.
3. Restart the AI tool. Its list of tools then has some whose names start with
   `dirently_`.
4. Try it, for example: "Use Dirently to list my devices, connect to 'Study PC'
   and show me a screenshot."

From then on, Dirently does not ask on this computer whether the AI tool may
use it. To stop that, remove the server from the AI tool.

**What it can and can't do**

- It can list the devices in your group, connect to a computer in the
  background (no session window opens), take screenshots, move and click the
  mouse, scroll, drag, type, press key combinations, and read and write the text
  on that computer's clipboard.
- It can list the windows that are open on that computer, read the buttons,
  boxes and text in them, also where another window covers them or the program
  runs with administrator rights, and bring a window to the front, even a
  minimized one.
- It can also press buttons, tick boxes, choose list rows, open menus and fill
  in text fields in these windows directly. The pointer stays where it is,
  though a few classic menus and lists get one short click.
- On the lock screen, the sign-in screen and Windows' permission prompts it only
  has the screenshot, the mouse and the keyboard.
- Sometimes it can't read everything: games and a few programs don't offer this
  text, and in a very long list that has been scrolled the rows may be missing;
  the AI tool then only has the screenshot and the mouse. Windows often doesn't let it bring a window that isn't minimized straight to the
  front; the AI tool then has to click it with the mouse.
- It can't read what is in password boxes or in windows that can't be captured
  in a screenshot, and it never fills in a password box directly. A few programs
  don't mark their password boxes as such, and the text in those may be read.
  When a password is needed, enter it yourself.
- It can't transfer files with Dirently, hear sound, switch to another display,
  press F11, F12 or the shortcuts you set in Dirently, or type into Dirently's
  own password boxes.
- It uses the whole desktop, like a person sitting there, and can open the
  programs and files on that computer. Use only AI tools you trust, and watch
  the important steps yourself.
- One AI tool at a time can use Dirently on a computer, and a computer accepts
  one AI connection at a time.

**Who gets the picture and the text.** The controlled computer's screen, the
titles and program names of its open windows, the text in those windows and,
when the AI tool reads it, the text on its clipboard go directly to the AI tool
you chose, not through our servers. The tool also gets the names of the devices
in your group. How it handles all this is covered by its own privacy policy.
Before it starts work, close the windows you don't want to give it; covering or
minimizing them is not enough.

**See it and end it**

- **On the controlled computer:** the screen shows **AI is controlling · From**
  and the device name. Press **F12** on that computer's own keyboard, or click
  **Disconnect** on the notice, to end this connection at once. To keep AI tools
  out from then on, turn off **Allow AI control**.
- **On the computer you control from:** while an AI tool uses Dirently,
  **Settings → General** has a section **AI tool use** with the program's name.
  Click **End current AI use** to end it. Connecting to another device yourself
  from this computer also ends the AI tool's connection.
- After 5 minutes without an action the connection ends by itself. The AI tool
  connects again when it needs to.

**If it does not connect**

The error the AI tool gets gives the reason in English and Chinese. If the tool
only says that it failed, ask it to show you the error text.

| What you see | What to do |
|---|---|
| No tools that start with `dirently_`, or the MCP server does not start | Check that the command is the path above and the arguments are empty, then restart the AI tool. |
| Dirently on this computer did not respond | Open Dirently on this computer, wait until it has connected to the service and try again. |
| It stopped working after Dirently was updated or restarted | Restart this MCP server in the AI tool, or restart the AI tool. |
| AI control is off on the other computer | It was turned off there. To use it, turn **Allow AI control** back on in **Settings → Sharing** on that computer. |
| The other computer's version is too old or does not offer AI control | Update that computer to 0.2.66 or later. |
| The device is unavailable | Check that the computer is online and that in its **Settings → Sharing**, **Allow connections to this device** is on and **Block all remote control** is off. |
| Declined, or not approved in time | **Ask on every AI connection** is on there: have someone click **Approve**, or turn it off. |
| Nobody can answer at the Windows sign-in screen | **Ask on every AI connection** is on there and nobody is signed in. Sign in on that computer, then connect again. If you signed in through Dirently, end that session and wait a minute first. |
| Another AI tool is using Dirently on this computer | Wait for it to finish, or click **End current AI use** in **Settings → General**. |
| This computer already has an outgoing session | Disconnect the session you started from this computer. |
| No complete picture arrived | Check that the other computer is unlocked and has a working display, then try again. |
| No direct connection | See [Can't connect?](#cant-connect) |

## Keyboard shortcuts

In the session window:

| Action | Windows | Mac |
|---|---|---|
| Disconnect | F12 | ⌘W |
| Fullscreen on/off | F11 | **Fullscreen** in the session menu |
| Release mouse and keyboard | Ctrl+Alt+Z | ⌃⌥Z (Control+Option+Z) |

- To change these shortcuts or the emergency-disconnect key below, open
  **Settings → Shortcuts**.
- The session menu is the movable Dirently icon in the session window.
- Release is for when **Immersive mode** (Settings → Shortcuts) or a game
  holds the mouse and keyboard. Click in the window to capture them again.
- On a Mac, F11 and F12 go to the remote computer like other keys.

**Emergency disconnect.** If someone is controlling your computer, press
**F12** on that computer's own keyboard (Mac: usually **fn+F12**; needs the
Accessibility permission). It ends every incoming session at once. It only
disconnects, so they can connect again: to keep everyone out, click
**Stop sharing** or turn on **Block all remote control** (Settings → Sharing).
It does not work on the Windows lock screen or admin prompts, or in Mac
password fields.

**Phone shortcut bar.** In a session, open the session menu and tap
**Keyboard**. A bar above the keyboard adds keys that phones lack, matching the
computer you control:

| | Windows computer | Mac |
|---|---|---|
| Held keys (tap, then the next key) | Ctrl, Alt, Shift, Win | ⌃ Control, ⌥ Option, ⌘ Command, ⇧ Shift |
| Keys | Esc, Tab, Del, arrows | Esc, Tab, Del, arrows |
| Shortcuts | Win, Ctrl+Alt+Del, Ctrl+Shift+Esc, Alt+Tab, Copy, Paste | ⌘Space, ⌥⌘Esc, ⌘Tab, Copy, Paste |

Tap **Shift** twice (on, then off) with no key in between to switch the
computer's input method between Chinese and English (if it switches on Shift).

## Data usage

The table shows the highest video bitrate with **Auto** bandwidth, and the data one hour at that bitrate would use. Only constant full-screen motion (games, full-screen video) reaches it. Browsing and typing usually use a small part of it, and a still picture sends almost nothing. On a weaker network, Auto bandwidth goes lower still.

| Resolution | Refresh rate | HEVC or AV1 | Per hour, at most | H.264 | Per hour, at most |
|---|---|---|---|---|---|
| 1080p | 60 Hz | 15 Mbps | 6.8 GB | 22 Mbps | 9.9 GB |
| 1080p | 120 Hz | 28 Mbps | 12.6 GB | 41 Mbps | 18.4 GB |
| 1080p | 144 Hz | 33 Mbps | 14.8 GB | 48 Mbps | 21.6 GB |
| 1080p | 165 Hz | 37 Mbps | 16.7 GB | 55 Mbps | 24.8 GB |
| 1080p | 240 Hz | 52 Mbps | 23.4 GB | 77 Mbps | 34.6 GB |
| 2K | 60 Hz | 24 Mbps | 10.8 GB | 35 Mbps | 15.8 GB |
| 2K | 120 Hz | 44 Mbps | 19.8 GB | 65 Mbps | 29.3 GB |
| 2K | 144 Hz | 52 Mbps | 23.4 GB | 77 Mbps | 34.6 GB |
| 2K | 165 Hz | 59 Mbps | 26.6 GB | 87 Mbps | 39.1 GB |
| 2K | 240 Hz | 83 Mbps | 37.4 GB | 121 Mbps | 54.5 GB |
| 4K | 60 Hz | 45 Mbps | 20.3 GB | 67 Mbps | 30.2 GB |
| 4K | 120 Hz | 85 Mbps | 38.3 GB | 124 Mbps | 55.8 GB |
| 4K | 144 Hz | 100 Mbps | 45.0 GB | 147 Mbps | 66.2 GB |
| 4K | 165 Hz | 113 Mbps | 50.9 GB | 166 Mbps | 74.7 GB |
| 4K | 240 Hz | 158 Mbps | 71.1 GB | 232 Mbps | 104.4 GB |

- 2K means 2560×1440, 4K means 3840×2160.
- For the same picture quality, H.264 needs about half again the bitrate of HEVC and AV1.
- To use less data, pick a smaller value under **Bandwidth** in the session menu (**Bandwidth limit** on phones), for example 10 Mbps. A value you choose stays. A lower resolution or refresh rate also helps.

## Can't connect?

Dirently has no relay. Our server only helps your devices find each other;
picture, sound and input go straight between them, never through our servers,
not even as a fallback. So the two networks must be able to reach each other.
Most home networks can. When they can't, Dirently explains why, starting with
"The two networks cannot reach each other directly."

1. **Basics.** Both devices are online and in the same group. The computer
   shows **Stop sharing**, and **Block all remote control** is off
   (Settings → Sharing).
2. **Automatic port mapping.** In Dirently, keep **Enable UPnP automatic port
   mapping** on (Settings → Network, on by default). Dirently then asks the
   router for its own port mapping. The same page shows the result,
   for example **Port mapping: UDP …**.
3. **Mapping table full.** If Dirently says that the router's mapping table is
   full, or may be full, click
   **Review router mappings** (Settings → Network) and delete the mappings you
   no longer need. If the message comes back, use ZeroTier (next step).
4. **Use ZeroTier (easiest).** Install the free [ZeroTier](https://www.zerotier.com/)
   on both devices and join them to the same ZeroTier network. Dirently finds
   the ZeroTier addresses by itself and connects over them, with no router
   setup. After turning ZeroTier on, give it a few seconds before connecting.
   If your phone just switched between Wi-Fi and mobile data, turn ZeroTier
   off and on again.
   ZeroTier usually connects the devices directly, so latency stays the
   same; only when it can't get through either does it relay through its own
   servers, which adds delay (`zerotier-cli peers` shows DIRECT or RELAY). On
   Android only one VPN app can run at a time, so ZeroTier can't run alongside
   another VPN.
5. **Strict networks.** If Dirently says one side is behind its provider's NAT
   (CGNAT), the connection relies on the other side: keep automatic port
   mapping on there (step 2). If both sides are on strict networks (mobile
   data, office, school, hotel, some VPNs), a direct connection may be
   impossible; use ZeroTier, or move one side to a home network.
6. **Firewall.** Allow Dirently in any third-party firewall or security app.

**No picture?** If you see **The remote device sent no video**, set **Display**
to **Virtual display** in Settings → Sharing on that Windows computer.

**Report a problem:** tell us which devices you used (for example "Windows 11
PC → MacBook"), what went wrong, and the message Dirently showed. On Android
you can attach **Settings → General → Diagnostics → Export diagnostics** (it leaves out
passwords, keys, IDs and IP addresses).
[Discord](https://discord.gg/6UeurVTxzt) · support [at] dirently.com ·
[GitHub Issues](../../issues)

## Updates

From 0.2.64 on, Dirently for Windows and Android tells you about new
versions and can install them. In **Settings → General**, find **Updates** and
pick one:

| Choice | What happens |
|---|---|
| **Notify only** (default) | A banner shows when a new version is out. Close it with **×** to hide it for that version; the notice of a security update stays. |
| **Automatic** | Windows installs the update in the background when nobody is connected and the computer is idle. Android downloads it when nobody is connected, then asks you to confirm the install. |
| **Never notify** | No new-version notices, except for security updates. |

On Windows, if the version you run has a security problem that must be
fixed, Dirently installs the update by itself when nobody is connected and
the computer is idle, whichever choice you made.

In every mode, **Check for updates** looks for a new version right away, and
**Update now** installs it:

- **Windows:** no permission prompt. If someone is connected, Dirently asks
  first, because the update ends the session. Dirently is back a few minutes
  later.
- **Android:** confirm the install when Android asks.

From 0.2.66 on, Dirently shows what changed the first time you open it after an
update; click **Got it** to close it. To read it again, open **Settings → General**
and click **What's new** (under **Updates** on Windows, under **About** on
Android). The notes for every version are in the
[changelog on dirently.com](https://dirently.com/changelog.html).

The Mac and iPhone/iPad apps get their own update settings in a later
update. Until then, download the Mac version from [dirently.com](https://dirently.com/#download),
and update the iPhone and iPad app through the App Store (or TestFlight).

On Windows and Android, updates come only from download.dirently.com, and
the latest version is always on [dirently.com](https://dirently.com/#download).

## Uninstall

**Windows:** Settings → Apps → Installed apps (Windows 10: Apps & features) →
**Dirently** → **Uninstall**. This removes the app, its service, firewall rules
and virtual display driver. It keeps the ViGEmBus driver (other apps may use
it; remove it from the same list if not), VB-CABLE if you installed it, and
this PC's identity and settings in `C:\ProgramData\Dirently` (so a reinstall
is back in its group). For a clean removal, delete that folder and
`C:\ProgramData\DirentlyUpgradeBackups`, which holds copies made by updates.

**macOS:** choose **Exit** from the menu bar icon, then drag **Dirently** from
Applications to the Trash. You can also remove it from the lists in System
Settings → Privacy & Security. Its identity and settings stay in
`~/Library/Application Support/dirently`; delete that folder for a clean removal.

**Android:** touch and hold the Dirently icon and choose **Uninstall**. This
deletes the phone's identity; after reinstalling, join your group again.

**iPhone and iPad:** touch and hold the Dirently icon and choose
**Remove App** → **Delete App**. The device's key can stay in the iOS
keychain after the app is deleted, so a reinstall on the same iPhone or iPad
may still be in its groups. To take the device out of a group, use
**Leave group** before deleting the app.
