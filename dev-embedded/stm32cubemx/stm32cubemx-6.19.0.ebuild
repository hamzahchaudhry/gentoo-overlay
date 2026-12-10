# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit desktop

DESCRIPTION="Graphical configuration and code generation tool for STM32"
HOMEPAGE="https://www.st.com/en/development-tools/stm32cubemx.html"
SRC_URI="https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${PV//./}-lin.zip"
S="${WORKDIR}/MX"
LICENSE="STM32CubeMX"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"
BDEPEND="app-arch/unzip"

src_prepare() {
	unzip "${WORKDIR}/JavaJre.zip" -d "${S}" || die
	default
}

src_install() {
	insinto "/opt/${PN}"
	cp -r . "${ED}/opt/${PN}" || die
	dobin "$FILESDIR/stm32cubemx"
	newicon "help/STM32CubeMX.png" stm32cubemx.png
	make_desktop_entry ${PN} -n STM32CubeMX
}
