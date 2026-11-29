# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.85"
ECARGO_EXTRA_ARGS=( --locked )
inherit cargo git-r3 xdg

DESCRIPTION="Lightweight GTK4 file manager for Wayland desktops"
HOMEPAGE="https://github.com/d1shburn/shinonome-files"
EGIT_REPO_URI="https://github.com/d1shburn/shinonome-files.git"
EGIT_BRANCH="main"

LICENSE="PolyForm-Noncommercial-1.0.0"
# Rust crate dependencies
LICENSE+=" Apache-2.0-with-LLVM-exceptions MIT Unicode-3.0"
SLOT="0"

DEPEND="
	>=dev-libs/glib-2.72:2
	>=gui-libs/gtk-4.8:4[wayland]
"
RDEPEND="
	${DEPEND}
	gnome-base/gvfs[udev,udisks]
"
BDEPEND="virtual/pkgconfig"

src_unpack() {
	git-r3_src_unpack
	cd "${S}" || die
	cargo_live_src_unpack
}

src_install() {
	cargo_src_install

	insinto /usr/share/applications
	doins data/*.desktop
	insinto /usr/share/icons/hicolor/scalable/apps
	doins data/*.svg

	dodoc README.md LICENSE
}
