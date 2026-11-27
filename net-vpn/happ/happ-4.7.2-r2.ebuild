# Copyright 2026 d1shburn
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker xdg

DESCRIPTION="Happ proxy and VPN client"
HOMEPAGE="https://github.com/Happ-proxy/happ-desktop"
SRC_URI="https://github.com/Happ-proxy/happ-desktop/releases/download/${PV}/Happ.linux.x64.deb -> ${P}-amd64.deb"
S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="bindist mirror strip"

BDEPEND="app-arch/zstd"
RDEPEND="
	dev-libs/libgpg-error
	dev-libs/openssl:0/3
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/freetype
	media-libs/libglvnd
	sys-apps/dbus
	sys-apps/iproute2
	sys-apps/openrc
	sys-fs/e2fsprogs
	sys-libs/glibc
	virtual/zlib
	x11-libs/libX11
	x11-libs/libxcb
"

QA_PREBUILT="opt/happ/*"

src_unpack() {
	unpack_deb "${A}"
}

src_install() {
	# The vendor omits the legacy wl_shell plugin's private Qt library.
	rm opt/happ/lib/plugins/wayland-shell-integration/libwl-shell-plugin.so || die
	# QtDBus uses the public libdbus ABI. Use Gentoo's D-Bus library.
	rm opt/happ/lib/{libdbus-1.so.3,libsystemd.so.0} || die
	dodir /opt
	cp -a opt/happ "${ED}/opt/" || die

	sed -i 's|^Exec=/opt/happ/bin/Happ |Exec=happ |' usr/share/applications/Happ.desktop || die
	domenu usr/share/applications/Happ.desktop
	doicon -s 256 usr/share/icons/hicolor/256x256/apps/happ.png
	insinto /usr/share/mime/packages
	doins usr/share/mime/packages/happ-mime.xml

	newbin "${FILESDIR}/happ-launcher" happ
	newinitd "${FILESDIR}/happd.initd" happd
	insinto /usr/share/polkit-1/rules.d
	doins "${FILESDIR}/49-happ-openrc.rules"
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "On OpenRC, start happd before launching Happ: rc-service happd start"
	elog "Restart happd after upgrades: rc-service happd restart"
}
