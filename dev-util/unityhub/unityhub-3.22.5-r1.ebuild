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
	app-accessibility/at-spi2-core
	app-arch/unzip
	app-arch/zip
	app-crypt/libsecret
	app-misc/ca-certificates
	dev-libs/expat
	dev-libs/glib[utils]
	dev-libs/nspr
	dev-libs/nss
	dev-libs/openssl:0/3
	media-libs/alsa-lib
	media-libs/mesa[opengl]
	net-print/cups
	sys-apps/dbus
	sys-apps/util-linux
	virtual/libudev
	virtual/zlib
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libnotify
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/libdrm
	x11-libs/libxkbcommon
	x11-libs/pango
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
	insinto /usr/share/icons
	doins -r usr/share/icons/hicolor
	insinto /usr/share/metainfo
	doins usr/share/metainfo/com.unity3d.unityhub.metainfo.xml
	dodoc usr/share/doc/unityhub/copyright
}
