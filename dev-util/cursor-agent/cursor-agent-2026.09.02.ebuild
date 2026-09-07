# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Version string embedded in upstream download path (see cursor.com/install).
MY_PV="${PV}-c22c1a3"

DESCRIPTION="Cursor Agent CLI - interact with AI agents from the terminal"
HOMEPAGE="https://cursor.com/docs/cli/overview"
SRC_URI="
	amd64? ( https://downloads.cursor.com/lab/${MY_PV}/linux/x64/agent-cli-package.tar.gz -> ${P}-x64.tar.gz )
	arm64? ( https://downloads.cursor.com/lab/${MY_PV}/linux/arm64/agent-cli-package.tar.gz -> ${P}-arm64.tar.gz )
"
S="${WORKDIR}"/dist-package

LICENSE="cursor"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
RESTRICT="bindist mirror strip"

RDEPEND="
	>=net-libs/nodejs-22
	sys-apps/ripgrep
"

QA_PREBUILT="opt/cursor-agent/*"

src_install() {
	# Prefer system node and ripgrep over the bundled copies.
	rm -rf rg node || die
	sed -i 's|NODE_BIN="$SCRIPT_DIR/node"|NODE_BIN="node"|' cursor-agent || die

	insinto /opt/${PN}
	doins -r .
	fperms +x /opt/${PN}/{${PN},cursorsandbox}

	dosym ../${PN}/${PN} /opt/bin/${PN}
	# Upstream install script also exposes the shorter `agent` name.
	dosym ../${PN}/${PN} /opt/bin/agent
}
