# Copyright 2026 d1shburn
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker xdg

DESCRIPTION="Manage Unity Editor installations and projects"
HOMEPAGE="https://unity.com/hub"
SRC_URI="https://hub.unity3d.com/linux/repos/deb/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${PV}-amd64.deb"
S="${WORKDIR}"

LICENSE="Unity-Hub"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gnome-keyring"
RESTRICT="bindist mirror strip"

BDEPEND="app-arch/zstd"
RDEPEND="
	app-crypt/libsecret
	app-misc/ca-certificates
	dev-libs/glib
	dev-libs/libxml2-compat
	dev-libs/openssl:0/3
	media-libs/fontconfig
	media-libs/vulkan-loader
	sys-apps/dbus
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	x11-misc/xdg-utils
	gnome-keyring? ( gnome-base/gnome-keyring )
"

QA_PREBUILT="usr/lib/unityhub/*"

src_unpack() {
	unpack_deb "${A}"
}

src_install() {
	dodir /usr/lib
	cp -a usr/lib/unityhub "${ED}/usr/lib/" || die
	dosym ../lib/unityhub/unityhub /usr/bin/unityhub
	domenu usr/share/applications/unityhub.desktop
	doicon usr/share/pixmaps/unityhub.png
	insinto /usr/share/icons
	doins -r usr/share/icons/hicolor
	insinto /usr/share/metainfo
	doins usr/share/metainfo/com.unity3d.unityhub.metainfo.xml
	dodoc usr/share/doc/unityhub/copyright
}
