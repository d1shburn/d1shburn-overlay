# Copyright 2026 d1shburn
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop

DESCRIPTION="Epic Games' precompiled Unreal Engine editor for Linux"
HOMEPAGE="https://www.unrealengine.com/linux"
SRC_URI="Linux_Unreal_Engine_${PV}.zip"
S="${WORKDIR}"

LICENSE="Unreal-Engine-EULA"
SLOT="0"
KEYWORDS="~amd64"
REQUIRED_USE="elibc_glibc"
RESTRICT="bindist fetch mirror strip"

BDEPEND="
	app-arch/unzip
	dev-util/patchelf
"
RDEPEND="
	app-accessibility/at-spi2-core
	dev-libs/expat
	dev-libs/glib
	dev-libs/nspr
	dev-libs/nss
	dev-libs/wayland
	media-libs/alsa-lib
	media-libs/mesa
	media-libs/vulkan-loader
	sys-apps/dbus
	>=sys-libs/glibc-2.28
	sys-libs/libxcrypt[compat]
	virtual/libudev
	x11-libs/cairo
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXcursor
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXi
	x11-libs/libxkbcommon
	x11-libs/libXrandr
	x11-libs/libXtst
	x11-libs/pango
"

QA_PREBUILT="opt/${PN}/*"

pkg_nofetch() {
	einfo "Sign in to Epic Games at ${HOMEPAGE}."
	einfo "Download the Unreal Engine ${PV} Linux x86-64 ZIP."
	einfo "Place ${A} in your configured distfiles directory (DISTDIR)."
}

src_prepare() {
	default

	local -a onnx_tools=(
		Engine/Binaries/Linux/libNNEEditorOnnxTools.so
		Engine/Source/Editor/NNEEditor/Bin/Linux/libNNEEditorOnnxTools.so
	)
	local lld=Engine/Plugins/Experimental/NNERuntimeIREE/Binaries/ThirdParty/IREE/Linux/ld.lld

	# A trailing colon in DT_RPATH lets the loader search the working directory.
	chmod u+w "${onnx_tools[@]}" "${lld}" || die
	patchelf --remove-rpath "${onnx_tools[@]}" || die
	patchelf --force-rpath --set-rpath '$ORIGIN/../lib' "${lld}" || die
	chmod u-w "${onnx_tools[@]}" "${lld}" || die
}

src_compile() { :; }

src_install() {
	local editor=Engine/Binaries/Linux/UnrealEditor
	local icon=Engine/Source/Runtime/Launch/Resources/Linux/UnrealEngine.png
	local dest="/opt/${PN}"

	[[ -x ${editor} ]] || die "Executable not found in the Epic archive: ${editor}"
	dodir "${dest}"
	cp -a --no-preserve=ownership -- . "${ED}${dest}/" || die
	fperms 0755 "${dest}"

	dosym -r "${dest}/${editor}" /usr/bin/unreal-editor
	domenu "${FILESDIR}/unreal-editor.desktop"
	newicon "${icon}" unreal-editor.png
}
