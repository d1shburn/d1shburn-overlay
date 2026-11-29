# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )
inherit git-r3 python-single-r1

DESCRIPTION="Quickshell desktop shell for Hyprland"
HOMEPAGE="https://github.com/d1shburn/shinonome-shell"
EGIT_REPO_URI="https://github.com/d1shburn/shinonome-shell.git"
EGIT_BRANCH="main"

LICENSE="PolyForm-Noncommercial-1.0.0 Apache-2.0"
SLOT="0"
IUSE="vpn"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/dbus-python[${PYTHON_USEDEP}]
		dev-python/pygobject[${PYTHON_USEDEP}]
	')
	dev-libs/glib
	dev-libs/wayland
	>=gui-apps/quickshell-0.3.2[bluetooth,hyprland,layer-shell,mpris,networkmanager,notifications,pam,pipewire,session-lock,wayland]
	gui-apps/grim
	gui-apps/wf-recorder[pulseaudio]
	gui-apps/wl-clipboard
	gui-wm/hyprland
	media-fonts/nerdfonts[jetbrainsmono]
	media-libs/libpulse
	media-sound/cava[pulseaudio]
	>=media-video/pipewire-1.4[sound-server]
	>=media-video/wireplumber-0.5.2
	sys-libs/pam
	|| ( sys-auth/elogind sys-apps/systemd )
	x11-libs/libnotify
	x11-themes/papirus-icon-theme
	>=x11-misc/matugen-4.2.0
	x11-themes/sound-theme-freedesktop
	vpn? (
		net-firewall/nftables
		>=net-proxy/xray-core-26.10.31
		>=net-vpn/sing-box-bin-1.14.6
		sys-auth/polkit
	)
"

src_prepare() {
	default
	python_setup
	sed -i "/^set -eu$/a export SHINONOME_PYTHON=${PYTHON}" shinonome-shell || die
}

src_install() {
	insinto /usr/share/${PN}
	doins shell.qml
	doins -r assets services ui

	insinto /usr/share/${PN}/helpers
	doins helpers/*.py helpers/spectrum.conf
	exeinto /usr/share/${PN}/helpers
	doexe helpers/screenshot.sh

	exeinto /usr/share/${PN}
	doexe shinonome-shell
	if use vpn; then
		exeinto /usr/libexec
		newexe helpers/vpn.py shinonome-vpn
		insinto /usr/share/polkit-1/actions
		doins packaging/vpn/org.shinonome.vpn.policy
		newinitd packaging/vpn/shinonome-vpn.initd shinonome-vpn
	fi
	dosym -r /usr/share/${PN}/shinonome-shell /usr/bin/shinonome-shell
	dodoc LICENSE README.md DESIGN.md licenses/Material-Symbols-Apache-2.0.txt
}
