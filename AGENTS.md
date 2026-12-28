# Installing Miko for a client (instructions for an AI assistant)

You are on the client's own computer, helping them install Miko, a live
character studio by Omik Tech. Everything you need is in this public repo.
The Miko source code is private and is not needed: never try to clone
`TifeDiceeyy/Miko`.

## 1. Install the app

Check the operating system first.

- **Windows 10/11 (64-bit)**, in PowerShell:
  `irm https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.ps1 | iex`
- **macOS 13 or later** (Apple silicon or Intel), in Terminal:
  `curl -fsSL https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.sh | bash`

The script downloads the latest release from this repo, installs it for the
current user, and opens Miko. Read the script before running it if you
haven't seen it. If it fails, report the exact error line to the client.
On macOS, the first time Miko uses the camera, macOS asks for permission:
the client must click Allow.

## 2. The client's account (the client does this, not you)

The client must create their own account at
https://facemeifaceyou.space/signup. Open that page for them, but **they**
type their details, confirm they are 18 or older, and accept the Terms,
Privacy Policy and Acceptable Use Policy. Never type, ask for, or store their
password, and never tick the consent boxes for them.

They then verify their email (link sent by support@facemeifaceyou.space) and
buy a credit pack at https://facemeifaceyou.space/dashboard (card, bank
transfer or crypto; they pay).

## 3. Link the app to the account

In Miko the client presses **Sign in with your browser**. The website opens
showing a code; the client checks it matches the one in Miko and clicks
**Approve**. Each account can link two computers.

## 4. First live test (optional)

In Miko: choose a camera, pick a portrait the client owns or has permission
to use, tick the permission box (the client does this), choose a session
length, press **Start Live**. Live video uses 1 credit per second.

For WhatsApp and other calls on **Windows 11**: turn on **Miko Camera** in
Miko's Settings (the client clicks Yes when Windows asks), then choose "Miko
Camera" in the call app. No OBS needed. On Windows 10 and Mac, WhatsApp calls
go through OBS: the client's setup guide is at https://facemeifaceyou.space/setup.

For OBS: Miko's Settings show an OBS page file and a URL; add it in OBS as a
Browser source, 1280 × 720.

## Help

Support: support@facemeifaceyou.space. Miko is for adults, for live
streaming and education only.
