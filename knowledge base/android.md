# Android

1. [TL;DR](#tldr)
1. [Applications of interest](#applications-of-interest)
1. [On-device notifications vs push notifications](#on-device-notifications-vs-push-notifications)
1. [Hardware attestation](#hardware-attestation)
1. [Common operations](#common-operations)
   1. [Enable _Developer options_](#enable-developer-options)
   1. [Install a certificate](#install-a-certificate)
   1. [Toggle OEM unlocking](#toggle-oem-unlocking)
   1. [Toggle USB debugging](#toggle-usb-debugging)
1. [Multiple users](#multiple-users)
   1. [Guest user](#guest-user)
1. [Work profiles](#work-profiles)
1. [Devices' specifics](#devices-specifics)
   1. [Fairphone](#fairphone)
   1. [Google Pixel](#google-pixel)
1. [Distributions](#distributions)
   1. [Android Open Source Project (AOSP)](#android-open-source-project-aosp)
   1. [GrapheneOS](#grapheneos)
   1. [LineageOS](#lineageos)
1. [Troubleshooting](#troubleshooting)
    1. [An app cannot _register_ for notifications, even though it does have notification permissions](#an-app-cannot-register-for-notifications-even-though-it-does-have-notification-permissions)
1. [Further readings](#further-readings)
    1. [Sources](#sources)

## TL;DR

Prefer [OpenMTP] or [MacDroid] to Android File Transfer for transferring files to macOS.

_Archiving_ an app removes its software, permissions, and temporary files. The app is stopped, together with its
notifications. The system retains the app's icon and data. The app **must** still be available from where it was
installed to be able to restore it.\
_Disabling_ an app turns it off **without** removing its files. It cannot run, nor appear normally in the app drawer
until one enables it again. It will typically **not** receive updates while in the disabled state.

<details>
  <summary>Image flashing</summary>

1. Download the factory image to flash.\
   It **must** be appropriate for the device.
1. \[_recommended_] Verify the checksum of the image.

   <details style='padding: 0 0 1rem 0'>

   ```sh
   sha256sum 'some-ota.zip'
   ```

   </details>

1. Enable [OEM unlocking][Toggle OEM unlocking] on the device.
1. Enable [USB debugging][Toggle USB debugging] on the device.
1. Reboot the device into _Fastboot_ mode:

   <details>
     <summary>Via ADB</summary>

   ```sh
   adb reboot bootloader
   ```

   </details>

   <details style='padding: 0 0 1rem 0'>
     <summary>Via key combination</summary>

   1. Power off the device.
   1. Start the device again and hold the `volume down` button while it boots.
   1. Wait until the device displays a red warning triangle and the words "Fastboot Mode".

   </details>

   The device **must** remain paused in Fastboot mode for any WebUSB-based installer or CLI tools to connect to it.

1. Connect the device via USB.
1. Unlock the bootloader.

   > [!warning]
   > This will factory reset the device.

   <details>
     <summary>Via ADB</summary>

   ```sh
   fastboot oem unlock
   ```

   </details>

1. Reboot the device into _Recovery_ mode.

   <details>
     <summary>Via ADB</summary>

   ```sh
   adb reboot recovery
   ```

   </details>

   <details style='padding: 0 0 1rem 0'>
     <summary>Via key combination</summary>

   TODO

   </details>

1. Flash the factory image.

   <details>
     <summary>Via ADB</summary>

   ```sh
   adb sideload 'some-ota.zip'
   ```

   </details>

1. \[_recommended_] Re-lock the bootloader.

   <details>
     <summary>Via ADB</summary>

   ```sh
   fastboot oem lock
   ```

   </details>

1. Reboot into the new OS.\
   **Non**-stock images will warn about unverified key hashes. Verify the boot key hash is the wanted one.
1. Disable [OEM unlocking][Toggle OEM unlocking].
1. \[_recommended_] Verify the installation.

</details>

<details>
  <summary>ADB setup</summary>

```sh
brew install 'android-platform-tools' && brew install --cask 'openmtp'
```

</details>

<details>
  <summary>ADB usage</summary>

```sh
# List attached devices.
adb devices
adb devices -l

# Issue shell commands.
adb shell 'command'

# List user profiles.
adb shell pm list users

# Download files from an attached device.
adb pull '/path/to/device/file.img'
adb -s 'device_serial' pull '/path/to/device/file.img' '/path/to/local/file.img'

# Upload files to an attached device.
adb push 'path/to/local/file.img' 'path/to/device/dir'

# Install applications.
adb install 'path/to/file.apk'
adb -s 'device_serial' install 'path/to/file.apk'
adb install -r -d './backups/base.apk'  # restore from a backup

# List installed applications.
adb shell pm list packages
adb shell pm list packages | grep 'google'
adb shell pm list packages -3   # 3rd party apps only

# Backup applications.
adb shell pm path 'com.example.package'
adb pull '/data/app/…/base.apk' './backups/'

# Grant permissions to applications.
adb shell pm grant --user '10' 'digital.ventral.ips' 'android.permission.INTERACT_ACROSS_USERS'

# Gently stop applications.
# Only works with background ones that would be killed in time anyway.
adb shell am kill 'com.example.app'

# Forcefully stop applications.
adb shell am force-stop 'digital.ventral.ips'
adb shell am force-stop --user '10' 'digital.ventral.ips'

# Stop applications and wipe their data.
# Equals to Settings → Apps → Storage → "Clear storage".
adb shell pm clear 'com.example.app'

# Remove applications.
# Only for specific users. A factory reset restores them.
adb shell pm uninstall -k --user '0' 'com.example.package'

# Reboot devices to their 'fastboot' mode.
adb reboot bootloader

# Reboot devices to their 'recovery' mode.
adb reboot recovery

# Reset `adb` on the local host.
adb kill-server
```

With the device in fastboot mode:

```sh
# List attached devices.
fastboot devices

# Unlock the bootloader.
fastboot oem unlock
fastboot flashing unlock
fastboot flashing unlock_critical

# Lock the bootloader.
fastboot flashing lock_critical
fastboot flashing lock
fastboot oem lock

# Flash a recovery image.
fastboot flash recovery 'path/to/recovery.img'

# Flash a boot image.
fastboot flash boot 'path/to/boot.img'

# Reboot to 'system' mode.
fastboot reboot
```

</details>

## Applications of interest

| Application            | Summary                                                             |            Google Services             |        Ads         |
| ---------------------- | ------------------------------------------------------------------- | :------------------------------------: | :----------------: |
| [Adventure Lab]        | Gamified tour guides                                                |              **REQUIRED**              |        none        |
| [Aegis]                | Authenticator                                                       |                not used                |        none        |
| [Aftership]            | Package tracker                                                     |                 FIXME                  |       FIXME        |
| [Ampere]               | Monitor the battery's charging and discharging current              |                 FIXME                  |       FIXME        |
| [Aurora Reach]         | Notify when the aurora borealis might be visible                    |          _push notifications_          |      **YES**       |
| [Aurora Store]         | Download apps from Google's Play Store **without** a Google account |                not used                |        none        |
| [Binary Eye]           | QR code reader                                                      |                not used                |        none        |
| [CairnGPS]             | GNSS tool and a trip log                                            |                not used                |        none        |
| [Decisions]            | Weighted decision making helper                                     |                not used                |        none        |
| [F-Droid]              | App store offering free and open source mobile apps                 |                not used                |        none        |
| [FUTO keyboard]        | Offline, privacy-oriented keyboard                                  |                not used                |        none        |
| [Geocaching]           | Community treasure hunts                                            |              **REQUIRED**              |        none        |
| [Immich]               | Self-hosted photo and video management                              |                 FIXME                  |       FIXME        |
| [InterProfileSharing]  | Share files and clipboard between user profiles                     |                not used                |        none        |
| [K-9 Mail]             | Email client                                                        |                 FIXME                  |        none        |
| [Logseq]               | Diary, knowledge management                                         |                 FIXME                  |       FIXME        |
| [Molly]                | Improved [Signal] fork                                              |                 FIXME                  |       FIXME        |
| [ntfy]                 | Push notification distributor for [ntfy.sh] and [UnifiedPush]       |                not used                |        none        |
| [OpenKeychain]         | OpenPGP key manager                                                 |                not used                |        none        |
| [Organic Maps]         | Offline maps and GPS                                                |                not used                |        none        |
| [Phyphox]              | Use the device to take data for physics experiments                 |                not used                |        none        |
| [PingTools]            | Network utilities                                                   |                 FIXME                  |       FIXME        |
| [Rethink]              | DNS and firewall                                                    |                not used                |        none        |
| [Seedvault]            | System-level backup                                                 |                not used                |        none        |
| [SMS Backup & Restore] | Backup and restore SMSes                                            | if setting up Drive as backup location | **YES**, removable |
| [Sunup]                | Push notification distributor app for apps supporting [UnifiedPush] |                not used                |        none        |
| [Thunderbird]          | Email client (based on top off [K-9 Mail])                          |                 FIXME                  |        none        |

## On-device notifications vs push notifications

Android's delivery of _on-device_ notifications is a **local** system, and it is **separate** from the delivery system
of _push_ notifications, which requires a server on the Internet.

Applications that want to send **on-device** notification to the user only need to request **Android**'s
`android.permission.POST_NOTIFICATIONS` permissions at runtime.\
On Android 13 (API 33) and later, they just need to declare it in the manifest and request it while running. On Android
12L or older APIs, the prompt timing is handled differently by the system.

Application servers publish notifications in the form of short messages to a remote server. The distributor collects
and forwards them to the applications that register for them. The application then sends the on-device notification.

Android does **not** provide a built-in, Google-free push notifications service. Aside that, most applications **only**
support Google's Firebase Cloud Messaging (FCM), which relies on the Google services being available on the device.

Without Google's services, one needs (`or`):

- A different push notification system (e.g. [UnifiedPush]), a distributor (e.g. [Sunup] or [ntfy]), **and**
  support for them on the applications' side.
- Applications to provide their **own** delivery mechanism.\
  Disable battery optimization in case notifications are delayed.

<details>
  <summary>Support table</summary>

| Application      | FCM (Google) |              [UnifiedPush]               | Built-in |
| ---------------- | :----------: | :--------------------------------------: | :------: |
| [ABN AMRO]       | **REQUIRED** |                    no                    |    no    |
| [Adventure Lab]  | **REQUIRED** |                    no                    |    no    |
| [Aurora Compass] | **REQUIRED** |                    no                    |    no    |
| [Aurora Reach]   | **REQUIRED** |                    no                    |    no    |
| [Blinkist]       | **REQUIRED** |                    no                    |    no    |
| [DAVx5]          |   **yes**    |                 **yes**                  |    no    |
| [Geocaching]     | **REQUIRED** |                    no                    |    no    |
| [K-9 Mail]       |      no      |                    no                    | **yes**  |
| [Molly]          |   **yes**    |         **yes**, requires server         | **yes**  |
| [Musora]         | **REQUIRED** |                    no                    |    no    |
| [N26]            | **REQUIRED** |                    no                    |    no    |
| [OVpay]          | **REQUIRED** |                    no                    |    no    |
| [ProtonMail]     | **REQUIRED** |                    no                    |    no    |
| [Signal]         | **REQUIRED** |                    no                    |    no    |
| [Thunderbird]    |      no      |                    no                    | **yes**  |
| [Tuta Mail]      |      no      |                    no                    | **yes**  |
| [Uber Eats]      | **REQUIRED** |                    no                    |    no    |
| [Uber]           | **REQUIRED** |                    no                    |    no    |
| [Uw Zorg Online] | **REQUIRED** |                    no                    |    no    |
| [WhatsApp]       | **REQUIRED** | no, use [whatsapp-unifiedpush] as bridge |    no    |

</details>

## Hardware attestation

See also [Verify hardware-backed key pairs with key attestation] and
[GrapheneOS' attestation compatibility guide][grapheneos / attestation compatibility guide].

Hardware attestation APIs are designed to guarantee the **authenticity** and/or **integrity** of the full chain of
hardware, firmware, OS, and final app.\
They allow an app's service to make sure the app itself is genuine and unmodified, and that it is running on top of a
verified OS, firmware and hardware. This ensures users could **not** have potentially™ tempered the OS or installed
tools with high enough permissions to intercept data or spoof an app's environment.

The hardware keystore contains known trusted keys. Google publishes a Certificate Revocation Status List as a JSON file
that contains the serial numbers of compromised attestation keys. The verifier should™ check that list.\
The only practical ways to bypass hardware attestation are by:

- Exploiting the hardware keystore and obtaining the attestation signing keys.
- Intercepting the attestation request on a rooted device and "relaying" it to a separate, genuine, non-rooted device.\
  This prompts the genuine device to generate a valid hardware attestation, which can then be sent back to the app on
  the rooted device.

[AOSP] provides an hardware attestation API that has the ability to whitelist the keys of alternate OSes.\
See [Verify hardware-backed key pairs with key attestation].

Google's services offer their own hardware attestation API (_Integrity API_), different from AOSP's.\
The Integrity API's _Strong_ tier is based on AOSP's hardware attestation.\
This API considers a device "secure" when:

- The bootloader is **locked**.
- The system partition has **not** been modified.
- The software is signed by an OEM that **Google** trusts (the _vendor_).

  Google only certifies devices which vendors both accepted its licensing and forced Google's apps bundle on them
  **with** special system-level privileges.

Many applications that _claim_ to need compatibility or security will use **Google's** Play Integrity API to check for
hardware attestation.\
This means Google has control over what apps are allowed on what systems. Using AOSP's API would avoid an unnecessary
dependency on Google Play services and Google's Play Integrity servers.

Devices using a system that does **not** adhere to the conditions above (e.g., any ROM not sanctioned by Google) show
up as **not certified** in Google Play Services (and Play Protect specifically).\
Those are usually banking, government, and corporate application, and _will_ straight up refuse to run.

AOSP's hardware attestation API seems to provide a much stronger form of attestation than the Play Integrity API, which
are made to support older devices or broken implementations.

<details>
  <summary>Known apps requiring Google's integrity attestation</summary>

Also see [Apps banning GrapheneOS].

- [Authy]
- [Dott]
- [Egg, Inc.]
- [IO] from PagoPA S.p.A.
- [Mollie]
- [PosteID] from Poste Italiane S.p.A.
- [SwissID]
- [Volkswagen's WeConnect]

</details>

## Common operations

### Enable _Developer options_

> [!important]
> Must be done from **within** a working system.

1. Go to _Settings_ > _About phone_.
1. Click the _Build number_ menu entry repeatedly until it enables developer mode.

The new section will appear under _Settings_ > _System_, in the _Advanced_ section.

### Install a certificate

1. Transfer the certificate's file (usually ending in `.crt`, `.cer`, or `.pem`) to the device's internal storage.
1. Open _Settings_ > _Security and privacy_ > _More security settings_ > _Encryption and credentials_.
1. Select _Install a certificate_.
1. Choose the type of certificate.

   CA certificates are used **system-wide** (e.g., for a corporate proxy).\
   VPN and app user certificate set up specific authentication.
   Wi-Fi certificates only work for enterprise Wi-Fi networks.

1. Browse the internal storage, select the certificate's file, and provide a name for it.
1. Enter the device's PIN or password to confirm the installation.

### Toggle OEM unlocking

1. [Enable _Developer options_][Enable Developer options] if not already active.
1. Go to _Settings_ > _System_ > _Developer options_.
1. Toggle _OEM unlocking_ on or off.

### Toggle USB debugging

1. [Enable _Developer options_][Enable Developer options] if not already active.
1. Go to _Settings_ > _System_ > _Developer options_.
1. Toggle _USB debugging_ on or off.

## Multiple users

A.K.A. _user profiles_.

Refer to [Support multiple users].

Android **does** support multiple users on a single Android device.\
The **first** user one configures (while activating the device after factory resets) is considered the owner of that
device, and is also known as the _primary_ or _system user_. Additional users that the owner creates later are called
_secondary users_.

The system keeps users and their own data (contacts, media store, home directory, etc) **isolated** from each other.\
Each user has its **own** isolated space, where it can have its own instances of applications, app data, profile data,
and encryption keys. Apps in one user profile **cannot** see data in other user profiles, and can only communicate with
other apps within their same user profile (the other apps should **mutually** consent).\
There is currently **no** way to directly share data between user profiles.

The system only shows notifications for the user that is **currently** active.

The primary user calls itself _Owner_ by default.\
This user has special privileges over the device that secondary users lack. It is also the only one that can change
some device-wide settings.\
It can **only** be removed by executing a factory reset.

Creating a new user starts configuring the device for that user.\
Users can change their own display name after the first login.

_Secondary users_ are all those users that are added to a device other than the system user.\
These users can be removed by the system user or by themselves, and **cannot** impact other users set up on the same
device. They are usually intended for sharing a device between multiple physical people.\
Each user owns its own application data and _some_ user-level settings. They _can_ run in the background while other
users are active. The Owner user **always** keeps running, no matter other users are active in the foreground.

_Profiles_ own their own application data and share some system-wide settings. They are subsets of a single user and are
tied to it. Users can have multiple profiles. If a user is deleted, its profiles are removed with it.

_Accounts_ are contained within and owned by a single user. Users do **not** require accounts to be functional.

_Applications_ have their own data and live in a user sandbox. Apps installed within the **same** user profile can
interact with each other via IPC. Apps installed in different user profiles cannot communicate at all.

_Managed profiles_ are created by an app to contain work data and apps. Managed **exclusively** by the profile's owner.\
Launcher, notifications, and recent tasks are shared by the parent user and the managed profile.

_Restricted profiles_ use accounts defined in the parent user.\
Only that user can control what apps are available on the restricted profile. Available only on tablets and tvs.

_Clone profiles_ enables running multiple instances of a single app on one device.\
[AOSP] doesn't provide end-to-end support for the feature and requires OEMs to complete it before shipping.

_Private profiles_ are sandboxed spaces separate from rest of the device. They can be locked separately from the Owner.\
A private profile can exist **only** for the primary user (Owner), on the same device. It can exist along with managed
and clone profiles.\
Apps in these profiles become visible when the profile is unlocked. The system stops and hides them when the profile is
locked.

The secondary users can be thought as non-root users in a GNU/Linux system (with Owner being almost `root`).\
Separating profiles **by trust level** (e.g. _trusted_/_untrusted_/_work_) works _usually_ better than separating them
by function (e.g. _banking_/_gaming_/_social_).

By default, Android supports up to 4 total users (3 + guest).\
Vendors can customize this limit.

### Guest user

Temporary secondary user. There can be **only one** Guest user at any time.\
Its settings have an explicit option that enables quickly deleting it when its usefulness is over and its session
finishes.

## Work profiles

_Managed_ user profiles. They separate the data of registered apps from the primary user profile, but share some
system-wide settings like WiFi and Bluetooth.\
The primary goal of a work profile is to create a segregated and secure container to hold managed data. The
administrator of a work profile has full control over the scope, ingress, egress, and lifetime of data.

Refer to [Employ work profiles].

Any app in the **primary** user profile (Owner) can create a work profile. The user is notified of work profile
behaviors and policy enforcement before their creation.\
Apps known as _profile owners_ can programmatically invoke APIs to restrict use through policies. Profile owners are
defined during the initial profile setup.

Search for "work" in settings. The process will create a code that an IT team has to use to manage the profile.\
Use [Shelter], [Insular], or [Test DPC] to enable work profiles without needing corporate accounts. These still
require high level permissions, and **only** work from the Owner user profile.

Work profiles **badge** instances of apps they manage (with a small suitcase icon by default), so that an user can
identify and distinct them from personal instances.

## Devices' specifics

### Fairphone

[Register every product][Fairphone / Register your product] as soon as they arrive to start the extended warranty.\
Check their state in the [Summary page][Fairphone / Warranty summary].

Fairphone considers [unlocking the bootloader][How to unlock or lock your Fairphone's bootloader] an essential product
feature and allows users to [install alternative OSes][Alternative operating systems for Fairphone owners] on a phone.\
The warranty will **not** cover issues that occur while the phone runs any alternative OS, but
[it does continue as normal][How alternative operating systems affect your Fairphone warranty] as soon as one restores
the OS the phone came with. Fairphone's repair center can restore the original OS for a fee.

Refer to [How to manually install Android on your Fairphone] for instructions on how to restore the original OS.\
Refer to [/e/OS / Devices] instead if it came with /e/OS.

As of 2026-11-09, it supports only 1 active eSIM at any time, but can store up to 8.

### Google Pixel

Pixel devices ship with or support exclusive [closed-source
features][Pixel Drop: Here's everything new added to Google Pixel devices] like the following:

- Call and message screening with scam detection.
- Hardware-tailored camera app (Pixel Camera), which can take advantage of all the camera's features and ships with
  modes like astrophotography and time-lapse.
- [_Bypass charging_][Pixel phones now support bypass charging when set to the 80% charging limit].\
  Once the battery reaches the set charging limit (usually 80%), power from the charger is routed **directly** to the
  phone's components. It completely bypasses the battery, which sits idle and neither charges nor discharges.
- A [Native Linux terminal
  application][Android's Linux Terminal app is now widely available on Pixels, and here's how to get it] that grants
  access to a full-fledged Debian-based environment, similar to the Windows Subsystem for Linux.
- DisplayPort support with desktop and mirror modes.

Such features came to Pixel devices first, and only _some_ of them have been later ported to [AOSP].

Google provides the [Android Flash Tool] webUI to help flashing Pixel devices with official releases.

> [!important]
> Make sure no other `adb` process can connect to the device.\
> Close all other tabs that could do it (e.g., [GrapheneOS]' web installer), and kill the local server process with
> `adb kill-server`.

Refer to [Factory Images for Nexus and Pixel Devices] for manual operations.

As of 2026-11-09, it **seems** to support up to 2 active eSIMs at any time, and to store up to 8.

## Distributions

### Android Open Source Project (AOSP)

Refer to [Android Open Source Project].

### GrapheneOS

> [!warning]
> Only supports [Google Pixels][Google Pixel] and a few more devices.

[Website][GrapheneOS / Website]

Use the [WebUSB-based installer][GrapheneOS / Web installer] from a **chrome**-based browser (recommended approach).\
Fallback to the [CLI install guide][GrapheneOS / CLI install guide] in case it does not work.

[Multiple users]' management improves to allow to up to 31 secondary users, optionally configure them to forward their
notifications to the currently active profile, reuse apps already installed in the Owner profile, and other features.

Most of GrapheneOS' default apps are available in Google's Play Store (and hence in those app stores that mirror it).

> [!important] No attestation nor certification from Google
> GrapheneOS does **not** agree to Google's licensing nor forces Google's apps bundle into the system, and hence it is
> **not** certified by Google, it is **not** licensed for Google Mobile Services (GMS), and does **not** use Google's
> proprietary Play Integrity infrastructure.\
> Devices using GrapheneOS show up as an **uncertified** in Google Play Protect.
>
> Refer to [Hardware attestation].

The system [_allows_ running Google Play services in a sandbox][grapheneos / sandboxed google Play] to provide for
applications that require them to work.\
The sandbox does **not** grant Google's services the special system-level privileges they are usually given in certified
distributions.

GrapheneOS uses standard Android hardware attestation or its own remote attestation system at
<https://grapheneos.org/attestation.json>.

### LineageOS

Refer to its [website][LineageOS / Website] and [wiki][LineageOS / Wiki].

## Troubleshooting

### An app cannot _register_ for notifications, even though it does have notification permissions

It is probably trying to register to Google's **push** notification services and being unable to do so.

Check the following:

1. It can reach Google's Firebase servers, or the servers for the push notification system it is using.
1. It is able to register to the distributor (usually Google Services, if trying to reach Firebase).

Refer to [On-device notifications vs push notifications] for information.

## Further readings

- [ADB]
- [Using ADB and fastboot]

### Sources

- [How to Use ADB and Fastboot on Android]
- [System Purifier]
- [Hide sensitive apps with private space]
- [ADB man page]
- [Archive unused apps on Android]
- [Stop Android Apps from the Command Line]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
[AOSP]: #android-open-source-project-aosp
[Enable Developer options]: #enable-developer-options
[Google Pixel]: #google-pixel
[GrapheneOS]: #grapheneos
[Hardware attestation]: #hardware-attestation
[Multiple users]: #multiple-users
[On-device notifications vs push notifications]: #on-device-notifications-vs-push-notifications
[Toggle OEM unlocking]: #toggle-oem-unlocking
[Toggle USB debugging]: #toggle-usb-debugging

<!-- Upstream -->
[ADB man page]: https://android.googlesource.com/platform/packages/modules/adb/+/refs/heads/main/docs/user/adb.1.md
[ADB]: https://developer.android.com/studio/command-line/adb
[Archive unused apps on Android]: https://support.google.com/android/answer/15523443
[Hide sensitive apps with private space]: https://support.google.com/android/answer/15341885?hl=en
[Support multiple users]: https://source.android.com/docs/devices/admin/multi-user
[Verify hardware-backed key pairs with key attestation]: https://developer.android.com/privacy-and-security/security-key-attestation

<!-- Others -->
[/e/OS / Devices]: https://doc.e.foundation/devices/
[ABN AMRO]: https://play.google.com/store/apps/details/ABN_AMRO?id=com.abnamro.nl.mobile.payments
[Adventure Lab]: https://play.google.com/store/apps/details?id=com.groundspeak.react.adventures
[Aegis]: https://getaegis.app
[Aftership]: https://www.aftership.com/mobile-app
[Alternative operating systems for Fairphone owners]: https://support.fairphone.com/hc/en-us/articles/38232029008786-Alternative-operating-systems-for-Fairphone-owners
[Ampere]: https://play.google.com/store/apps/details?id=com.gombosdev.ampere
[Android Flash Tool]: https://flash.android.com
[Android Open Source Project]: https://source.android.com/
[Android's Linux Terminal app is now widely available on Pixels, and here's how to get it]: https://www.androidauthority.com/android-linux-terminal-app-available-3532999/
[Apps banning GrapheneOS]: https://grapheneos.org/articles/attestation-compatibility-guide#apps-banning-grapheneos
[Aurora Compass]: https://play.google.com/store/apps/details?id=com.auroracompass
[Aurora Reach]: https://play.google.com/store/apps/details?id=com.aurorareach.app
[Aurora Store]: https://auroraoss.com/aurora-store
[Authy]: https://play.google.com/store/apps/details?id=com.authy.authy
[Binary Eye]: https://github.com/markusfisch/BinaryEye
[Blinkist]: https://play.google.com/store/apps/details?id=com.blinkslabs.blinkist.android
[CairnGPS]: https://f-droid.org/en/packages/app.matthieu.cairngps/
[DAVx5]: https://www.davx5.com/
[Decisions]: https://github.com/markusfisch/Libra
[Dott]: https://play.google.com/store/apps/details?id=com.ridedott.rider
[Egg, Inc.]: https://play.google.com/store/apps/details?id=com.auxbrain.egginc
[Employ work profiles]: https://source.android.com/docs/devices/admin/managed-profiles
[F-Droid]: https://f-droid.org
[Factory Images for Nexus and Pixel Devices]: https://developers.google.com/android/images
[Fairphone / Register your product]: https://www.fairphone.com/warranty/start
[Fairphone / Warranty summary]: https://www.fairphone.com/warranty/summary
[FUTO keyboard]: https://keyboard.futo.org
[Geocaching]: https://play.google.com/store/apps/details?id=com.groundspeak.geocaching.intro
[GrapheneOS / Attestation compatibility guide]: https://grapheneos.org/articles/attestation-compatibility-guide
[GrapheneOS / CLI install guide]: https://grapheneos.org/install/cli
[GrapheneOS / Sandboxed Google Play]: https://grapheneos.org/features#sandboxed-google-play
[GrapheneOS / Web installer]: https://grapheneos.org/install/web
[GrapheneOS / Website]: https://grapheneos.org/
[How alternative operating systems affect your Fairphone warranty]: https://support.fairphone.com/hc/en-us/articles/14487777708946-How-alternative-operating-systems-affect-your-Fairphone-warranty
[How to manually install Android on your Fairphone]: https://support.fairphone.com/hc/en-us/articles/18896094650513-How-to-manually-install-Android-on-your-Fairphone
[How to unlock or lock your Fairphone's bootloader]: https://support.fairphone.com/hc/en-us/articles/10492476238865-How-to-unlock-or-lock-your-Fairphone-s-bootloader
[How to Use ADB and Fastboot on Android]: https://www.makeuseof.com/tag/use-adb-fastboot-android/
[Immich]: https://immich.app
[Insular]: https://f-droid.org/en/packages/com.oasisfeng.island.fdroid/
[InterProfileSharing]: https://github.com/VentralDigital/InterProfileSharing
[IO]: https://play.google.com/store/apps/details?id=it.pagopa.io.app
[K-9 Mail]: https://play.google.com/store/apps/details/K-9+Mail?id=com.fsck.k9
[LineageOS / Website]: https://lineageos.org/
[LineageOS / Wiki]: https://wiki.lineageos.org/
[Logseq]: https://logseq.com
[MacDroid]: https://www.macdroid.app/
[Mollie]: https://play.google.com/store/apps/details?id=com.mollie.android
[Molly]: https://molly.im/
[Musora]: https://play.google.com/store/apps/details?id=com.drumeo
[N26]: https://play.google.com/store/apps/details?id=de.number26.android
[ntfy.sh]: https://ntfy.sh/
[ntfy]: https://github.com/binwiederhier/ntfy-android
[OpenKeychain]: https://www.openkeychain.org
[OpenMTP]: https://openmtp.ganeshrvel.com/
[Organic Maps]: https://organicmaps.app
[OVpay]: https://play.google.com/store/apps/details?id=nl.tls.ovpay
[Phyphox]: https://phyphox.org
[PingTools]: https://www.pingtools.org
[Pixel Drop: Here's everything new added to Google Pixel devices]: https://www.androidauthority.com/google-pixel-feature-drop-3360934/
[Pixel phones now support bypass charging when set to the 80% charging limit]: https://www.androidauthority.com/pixel-bypass-charging-3507373/
[PosteID]: https://play.google.com/store/apps/details?id=posteitaliane.posteapp.appposteid
[ProtonMail]: https://play.google.com/store/apps/details?id=ch.protonmail.android
[Rethink]: https://rethinkdns.com/app
[Seedvault]: https://github.com/seedvault-app/seedvault
[Shelter]: https://f-droid.org/en/packages/net.typeblog.shelter/
[Signal]: https://signal.org/
[SMS Backup & Restore]: https://play.google.com/store/apps/details?id=com.riteshsahu.SMSBackupRestore
[Stop Android Apps from the Command Line]: https://skills-guides.com/en/blog/adb-shell-am-force-stop-android-apps
[Sunup]: https://codeberg.org/Sunup/android
[SwissID]: https://play.google.com/store/apps/details?id=com.swisssign.swissid.mobile
[System Purifier]: https://github.com/orailnoor/sys-purifier
[Test DPC]: https://play.google.com/store/apps/details?id=com.afwsamples.testdpc
[Thunderbird]: https://play.google.com/store/apps/details?id=net.thunderbird.android
[Tuta Mail]: https://play.google.com/store/apps/details?id=de.tutao.tutanota
[Uber Eats]: https://play.google.com/store/apps/details?id=com.ubercab.eats
[Uber]: https://play.google.com/store/apps/details?id=com.ubercab
[UnifiedPush]: https://unifiedpush.org/
[Using ADB and fastboot]: https://wiki.lineageos.org/adb_fastboot_guide
[Uw Zorg Online]: https://play.google.com/store/apps/details?id=nl.mediapp.pharmeon
[Volkswagen's WeConnect]: https://play.google.com/store/apps/details?id=com.volkswagen.weconnect
[whatsapp-unifiedpush]: https://github.com/sheepymeh/whatsapp-unifiedpush
[WhatsApp]: https://play.google.com/store/apps/details?id=com.whatsapp
