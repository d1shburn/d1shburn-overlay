# d1shburn-overlay

A Gentoo overlay for amd64 with Unity Hub and Happ. It uses the Gentoo
repository as its master and fetches vendor packages directly from upstream.

## Enable the overlay

Install `app-eselect/eselect-repository` and `dev-vcs/git`, then run as root.

```sh
eselect repository add d1shburn-overlay git https://github.com/d1shburn/d1shburn-overlay.git
emaint sync --repo d1shburn-overlay
```

Run the same `emaint sync` command to update the overlay. If you already have a
local repository with this name, use its existing repository configuration or
back it up before switching to Git sync.

## Unity Hub

Enable the testing keyword and accept the vendor terms for Unity Hub in your
Portage configuration.

| Portage configuration | Entry |
| --- | --- |
| `package.accept_keywords` | `dev-util/unityhub::d1shburn-overlay ~amd64` |
| `package.license` | `dev-util/unityhub::d1shburn-overlay Unity-Hub` |
| `package.use` (optional) | `dev-util/unityhub::d1shburn-overlay gnome-keyring` |

```sh
emerge --ask '=dev-util/unityhub-3.22.5-r1::d1shburn-overlay'
```

Start Hub as your desktop user. For persistent sign-in, the desktop session
needs a session D-Bus and an unlocked Secret Service default collection.
The optional `gnome-keyring` USE flag installs a provider. With GNOME Keyring
on OpenRC, the desktop login method controls how the login keyring is unlocked.
Password-based PAM login can unlock it when the keyring and login passwords
match. See the [GNOME Keyring documentation](https://wiki.gentoo.org/wiki/GNOME/Keyring).

The native Hub 4.0.1 is masked pending sign-in persistence verification.
Its Secret Service backend loads `libsecret` at runtime.

## Happ

The Happ package targets OpenRC. Set `net-vpn/happ::d1shburn-overlay ~amd64`
in `package.accept_keywords` and `net-vpn/happ::d1shburn-overlay all-rights-reserved`
in `package.license`.

Happ 4.7.2 is masked pending review of the vendor daemon's privileged IPC.
Its vendor socket is accessible to other local users. The closed-source GUI
also contains a systemd-oriented fallback for an unavailable daemon.

To opt in, add `=net-vpn/happ-4.7.2-r1::d1shburn-overlay` to
`package.unmask`. Start
the service as root once before launching the GUI as your desktop user.

```sh
emerge --ask net-vpn/happ::d1shburn-overlay
rc-service happd start
rc-update add happd default
```

Boot-time activation with `rc-update` is optional. Restart `happd` after an
upgrade. Before removing Happ, stop the service and remove any runlevel link
you added. The VPN mode requires kernel TUN support.

## License

Overlay packaging and helper scripts are licensed under GPL-2.0-only.
Happ and Unity Hub are governed by their respective upstream terms. Their
binaries are fetched by Portage from the vendors.
