# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CHROMIUM_LANGS="de en-GB es es-419 fr hu it ja ko nl pt-BR pt-PT ru sv tr zh-CN zh-TW"

inherit chromium-2 desktop pax-utils unpacker xdg optfeature shell-completion

# curl -sL "https://www.cursor.com/api/download?platform=linux-x64&releaseTrack=latest" | jq -r '.commitSha'
BUILD_ID="5bc9968f8fd296fb222e9752a5194c9ae05aa76c"
DESCRIPTION="Grok Build (Cursor) - AI-first coding environment"
HOMEPAGE="https://cursor.com/"
SRC_URI="
	amd64? (
		https://downloads.cursor.com/production/${BUILD_ID}/linux/x64/deb/amd64/deb/cursor_${PV}_amd64.deb
			-> ${P}-amd64.deb
	)
	arm64? (
		https://downloads.cursor.com/production/${BUILD_ID}/linux/arm64/deb/arm64/deb/cursor_${PV}_arm64.deb
			-> ${P}-arm64.deb
	)
"
S="${WORKDIR}"

LICENSE="cursor"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
IUSE="agent egl kerberos wayland"
RESTRICT="bindist mirror strip"

RDEPEND="
	|| (
		sys-apps/systemd
		sys-apps/systemd-utils
	)
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-crypt/libsecret[crypt]
	app-misc/ca-certificates
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/libglvnd
	media-libs/mesa
	net-misc/curl
	sys-apps/dbus
	sys-process/lsof
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libxkbcommon
	x11-libs/libxkbfile
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/pango
	x11-misc/xdg-utils
	agent? ( dev-util/cursor-agent )
	kerberos? ( app-crypt/mit-krb5 )
"

QA_PREBUILT="*"

CURSOR_HOME="usr/share/cursor"

src_prepare() {
	default

	# Locales ship as Chromium language packs under resources/app/ (deb layout).
	if [[ -d ${CURSOR_HOME}/locales ]]; then
		pushd "${CURSOR_HOME}/locales" >/dev/null || die
		chromium_remove_language_paks
		popd >/dev/null || die
	fi
}

src_install() {
	# Disable embedded update server; Portage owns upgrades.
	sed -e "/updateUrl/d" -i "${CURSOR_HOME}/resources/app/product.json" || die

	if ! use kerberos; then
		rm -r "${CURSOR_HOME}/resources/app/node_modules/kerberos" || die
	fi

	# Drop foreign-arch ripgrep binaries when present (layout varies by release).
	local rg_vendor="${CURSOR_HOME}/resources/app/extensions/cursor-agent/dist/claude-agent-sdk/vendor/ripgrep"
	if [[ -d ${rg_vendor} ]]; then
		if use amd64; then
			rm -rf "${rg_vendor}/arm64-linux" || die
		elif use arm64; then
			rm -rf "${rg_vendor}/x64-linux" || die
		fi
	fi

	# Official wrappers look only in ~/.local/bin; prefer the Portage CLI.
	local wrapper
	for wrapper in cursor grok-build; do
		if [[ -f ${CURSOR_HOME}/bin/${wrapper} ]]; then
			sed -i 's|~/.local/bin/cursor-agent|cursor-agent|g' \
				"${CURSOR_HOME}/bin/${wrapper}" || die
		fi
	done

	dodir /opt/cursor
	cp -ar "${CURSOR_HOME}/." "${D}/opt/cursor/" || die

	fperms 4711 /opt/cursor/chrome-sandbox
	pax-mark m /opt/cursor/cursor
	dosym ../cursor/bin/cursor /opt/bin/cursor
	dosym ../cursor/bin/grok-build /opt/bin/grok-build

	local EXEC_EXTRA_FLAGS=()
	if use wayland; then
		EXEC_EXTRA_FLAGS+=( "--ozone-platform-hint=auto" "--enable-wayland-ime" "--wayland-text-input-version=3" )
	fi
	if use egl; then
		EXEC_EXTRA_FLAGS+=( "--use-gl=egl" )
	fi

	sed -e "s|^Exec=/.*/cursor|Exec=cursor ${EXEC_EXTRA_FLAGS[*]}|" \
		-e "s|^Icon=.*|Icon=cursor|" \
		usr/share/applications/cursor.desktop >"${T}/cursor.desktop" || die
	domenu "${T}/cursor.desktop"

	sed -e "s|^Exec=/.*/cursor|Exec=cursor ${EXEC_EXTRA_FLAGS[*]}|" \
		-e "s|^Icon=.*|Icon=cursor|" \
		usr/share/applications/cursor-url-handler.desktop >"${T}/cursor-url-handler.desktop" || die
	domenu "${T}/cursor-url-handler.desktop"

	local size
	for size in 16 24 32 48 64 128 256 512 1024; do
		newicon -s "${size}" usr/share/pixmaps/co.anysphere.cursor.png cursor.png
	done

	insinto /usr/share/mime/packages
	doins usr/share/mime/packages/cursor-workspace.xml

	insinto /usr/share/metainfo
	newins usr/share/appdata/cursor.appdata.xml cursor.metainfo.xml

	newbashcomp usr/share/bash-completion/completions/cursor cursor
	newbashcomp usr/share/bash-completion/completions/grok-build grok-build
	if [[ -f usr/share/zsh/vendor-completions/_cursor ]]; then
		newzshcomp usr/share/zsh/vendor-completions/_cursor _cursor
	fi
	if [[ -f usr/share/zsh/vendor-completions/_grok-build ]]; then
		newzshcomp usr/share/zsh/vendor-completions/_grok-build _grok-build
	fi
}

pkg_postinst() {
	xdg_pkg_postinst

	optfeature "desktop notifications" x11-libs/libnotify
	optfeature "keyring support inside cursor" "virtual/secret-service"
	optfeature "Cursor Agent CLI (agent / cursor-agent)" "dev-util/cursor-agent"
}
