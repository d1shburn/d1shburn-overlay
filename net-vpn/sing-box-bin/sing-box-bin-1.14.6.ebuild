# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Universal proxy and TUN backend with uTLS and REALITY"
HOMEPAGE="https://sing-box.sagernet.org/"
SRC_URI="
	amd64? ( https://github.com/SagerNet/sing-box/releases/download/v${PV}/sing-box-${PV}-linux-amd64.tar.gz )
	arm64? ( https://github.com/SagerNet/sing-box/releases/download/v${PV}/sing-box-${PV}-linux-arm64.tar.gz )
"
S="${WORKDIR}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="strip"
QA_PREBUILT="usr/bin/sing-box"

RDEPEND="
	!net-proxy/sing-box
	!net-vpn/sing-box
"

src_install() {
	local release=( sing-box-"${PV}"-linux-* )
	dobin "${release[0]}/sing-box"
	dodoc "${release[0]}/LICENSE"
}
