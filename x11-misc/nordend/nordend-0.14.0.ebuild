# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake xdg

DESCRIPTION="Fast, native file manager for Wayland, made for photographers"
HOMEPAGE="https://github.com/0rgl/nordend-fm"
SRC_URI="https://github.com/0rgl/nordend-fm/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-fm-${PV}"

LICENSE="MIT || ( MIT Apache-2.0 )"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="
	dev-cpp/sdbus-c++:=
	dev-libs/libpcre2:=
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz:=
	media-libs/libglvnd
	media-libs/libjxl:=
	media-libs/libwebp:=
	sys-libs/zlib:=
	x11-libs/libxkbcommon
	x11-misc/shared-mime-info
	x11-themes/hicolor-icon-theme
"
DEPEND="
	${RDEPEND}
	dev-cpp/tomlplusplus
	dev-libs/wayland-protocols
	test? ( dev-cpp/doctest )
"
BDEPEND="
	dev-util/wayland-scanner
	sys-devel/gettext
	virtual/pkgconfig
"

src_configure() {
	local mycmakeargs=(
		-DNORDEND_WERROR=OFF
		-DNORDEND_BUILD_TESTS=$(usex test)
	)
	cmake_src_configure
}
