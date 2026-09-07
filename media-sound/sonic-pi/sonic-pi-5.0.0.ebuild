# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# SuperSonic audio engine (git submodule pin for Sonic Pi v5.0.0)
SUPERSONIC_COMMIT="2652a28eb6cb51a4fb696fca2f04b3e073bd26c2"
# Ableton Link 4.0 ships asio-standalone as a submodule; pin matches Link-4.0
ASIO_COMMIT="231cb29bab30f82712fcd54faaea42424cc6e710"

CARGO_OPTIONAL=1
CRATES="
	alsa@0.11.0
	alsa-sys@0.4.0
	android-build@0.1.4
	bitflags@2.13.0
	block@0.1.6
	block2@0.6.2
	bumpalo@3.20.3
	bytes@1.11.1
	cc@1.2.63
	cesu8@1.1.0
	cfg-if@1.0.4
	cfg_aliases@0.2.1
	combine@4.6.7
	core-foundation@0.10.1
	core-foundation-sys@0.8.7
	coremidi@0.9.0
	coremidi-sys@3.2.0
	dispatch2@0.3.1
	find-msvc-tools@0.1.9
	fnv@1.0.7
	futures-core@0.3.32
	futures-task@0.3.32
	futures-util@0.3.32
	gilrs@0.11.2
	gilrs-core@0.6.8
	glob@0.3.3
	inotify@0.11.2
	inotify-sys@0.1.5
	java-locator@0.1.9
	jni@0.21.1
	jni-min-helper@0.3.2
	jni-sys@0.3.1
	jni-sys@0.4.1
	jni-sys-macros@0.4.1
	js-sys@0.3.99
	lazy_static@1.5.0
	libc@0.2.186
	libloading@0.7.4
	libudev-sys@0.1.4
	lock_api@0.4.14
	log@0.4.32
	memchr@2.8.1
	ndk-context@0.1.1
	nix@0.31.3
	objc2@0.6.4
	objc2-app-kit@0.3.2
	objc2-core-foundation@0.3.2
	objc2-encode@4.1.0
	objc2-foundation@0.3.2
	objc2-game-controller@0.3.2
	objc2-io-kit@0.3.2
	once_cell@1.21.4
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pin-project-lite@0.2.17
	pkg-config@0.3.33
	proc-macro2@1.0.106
	quote@1.0.45
	redox_syscall@0.5.18
	rustversion@1.0.22
	rusty-xinput@1.3.0
	same-file@1.0.6
	scopeguard@1.2.0
	shlex@2.0.1
	slab@0.4.12
	smallvec@1.15.1
	socket2@0.6.4
	syn@2.0.117
	thiserror@1.0.69
	thiserror-impl@1.0.69
	unicode-ident@1.0.24
	uuid@1.23.3
	vec_map@0.8.2
	walkdir@2.5.0
	wasm-bindgen@0.2.122
	wasm-bindgen-macro@0.2.122
	wasm-bindgen-macro-support@0.2.122
	wasm-bindgen-shared@0.2.122
	web-sys@0.3.99
	winapi@0.3.9
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	windows@0.62.2
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-numerics@0.3.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.45.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.42.2
	windows-targets@0.52.6
	windows-threading@0.2.1
	windows_aarch64_gnullvm@0.42.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.42.2
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.42.2
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.42.2
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.42.2
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.42.2
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.42.2
	windows_x86_64_msvc@0.52.6
"

inherit cargo cmake desktop xdg

DESCRIPTION="Code-based music creation and live performance tool"
HOMEPAGE="https://sonic-pi.net/ https://github.com/sonic-pi-net/sonic-pi"
SRC_URI="
	https://github.com/sonic-pi-net/sonic-pi/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/samaaron/supersonic/archive/${SUPERSONIC_COMMIT}.tar.gz
		-> sonic-pi-supersonic-${SUPERSONIC_COMMIT}.tar.gz
	https://github.com/Ableton/link/archive/refs/tags/Link-4.0.tar.gz
		-> ableton-link-4.0.tar.gz
	https://github.com/chriskohlhoff/asio/archive/${ASIO_COMMIT}.tar.gz
		-> asio-${ASIO_COMMIT}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT Apache-2.0 BSD BSD-2 CC-BY-SA-4.0 CC0-1.0 GPL-2+ GPL-3+ ISC ZLIB"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="test"

RDEPEND="
	dev-lang/ruby
	dev-libs/openssl:=
	dev-qt/qtbase:6[concurrent,gui,network,opengl,widgets,xml]
	dev-qt/qtsvg:6
	media-libs/alsa-lib
	media-libs/aubio
	media-libs/libglvnd
	media-libs/libsndfile
	media-sound/sox
	sys-libs/zlib
	virtual/jack
	virtual/opengl
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/qscintilla:=
"
DEPEND="
	${RDEPEND}
	media-libs/libpng
	virtual/libudev:=
	x11-libs/libXcursor
	x11-libs/libXinerama
	x11-libs/libXrandr
	x11-libs/libxkbcommon
"
BDEPEND="
	${RUST_DEPEND}
	dev-ruby/rake
	dev-vcs/git
	virtual/pkgconfig
	dev-qt/qttools:6[linguist]
"

# App tree under /usr/lib/${PN}; samples/docs under /usr/share/${PN}
SONIC_PI_INSTALL_ROOT="/usr/lib/${PN}"

CMAKE_USE_DIR="${S}/app"
BUILD_DIR="${S}/app/build"

src_unpack() {
	cargo_src_unpack

	# Place SuperSonic where the CMake ExternalProject expects it
	rm -rf "${S}/app/external/supersonic" || die
	mv "${WORKDIR}/supersonic-${SUPERSONIC_COMMIT}" \
		"${S}/app/external/supersonic" || die

	# Assemble Ableton Link 4.0 + asio-standalone (tag tarballs omit submodules)
	rm -rf "${WORKDIR}/ableton-link" || die
	mv "${WORKDIR}/link-Link-4.0" "${WORKDIR}/ableton-link" || die
	rm -rf "${WORKDIR}/ableton-link/modules/asio-standalone" || die
	mv "${WORKDIR}/asio-${ASIO_COMMIT}" \
		"${WORKDIR}/ableton-link/modules/asio-standalone" || die
}

src_prepare() {
	cmake_src_prepare

	# Apply SuperSonic's Link patches (same as FetchContent PATCH_COMMAND)
	pushd "${WORKDIR}/ableton-link" >/dev/null || die
	cmake \
		-DLINK_PATCH_DIR="${S}/app/external/supersonic/external" \
		-P "${S}/app/external/supersonic/external/apply-link-patches.cmake" || die
	popd >/dev/null || die

	# Prefer system Hack fonts when present (GUI also ships bundled copies)
	if [[ -d ${EPREFIX}/usr/share/fonts/hack ]]; then
		mkdir -p app/gui/fonts || die
		ln -sf "${EPREFIX}"/usr/share/fonts/hack/*.ttf app/gui/fonts/ || die
	fi

	# Pre-generate translations and Qt help content (packaging/debian/rules)
	ruby app/server/ruby/bin/i18n-tool.rb -t || die
	cp app/gui/utils/ruby_help.tmpl app/gui/utils/ruby_help.h || die
	ruby app/server/ruby/bin/qt-doc.rb || die
}

src_configure() {
	# Nested SuperSonic cargo build must see the cargo.eclass vendor dir
	export CARGO_HOME="${ECARGO_HOME}"
	export CARGO_NET_OFFLINE=true

	local mycmakeargs=(
		-DSONIC_PI_INSTALL_ROOT="${SONIC_PI_INSTALL_ROOT}"
		-DBUILD_IMGUI_INTERFACE=OFF
		-DQSCINTILLA_ROOT="${EPREFIX}/usr/include/qt6"
		# Vendored kissfft must be static; cmake.eclass caches BUILD_SHARED_LIBS=ON
		-DBUILD_SHARED_LIBS=OFF
		-DKISSFFT_STATIC=ON
		-DSUPERSONIC_SYSTEM_SNDFILE=ON
		-DSUPERSONIC_CARGO_OFFLINE=ON
		-DFETCHCONTENT_FULLY_DISCONNECTED=ON
		-DFETCHCONTENT_SOURCE_DIR_ABLETONLINK="${WORKDIR}/ableton-link"
	)
	cmake_src_configure
}

src_compile() {
	export CARGO_HOME="${ECARGO_HOME}"
	export CARGO_NET_OFFLINE=true
	# Skip vendored Ruby C extensions; pure-Ruby fallbacks are used at runtime
	export SP_SKIP_RUBY_EXTS=1
	cmake_src_compile
}

src_install() {
	# GUI binary on PATH
	dobin "${BUILD_DIR}/gui/sonic-pi"

	# Version stamp + Ruby server (vendored gems included)
	insinto "${SONIC_PI_INSTALL_ROOT}"
	doins VERSION

	insinto "${SONIC_PI_INSTALL_ROOT}/app/server"
	doins -r app/server/ruby

	# Native engine helpers must remain executable
	exeinto "${SONIC_PI_INSTALL_ROOT}/app/server/native"
	doexe app/server/native/sonic-pi-supersonic
	doexe app/server/native/aubio_onset
	insinto "${SONIC_PI_INSTALL_ROOT}/app/server/native"
	doins app/server/native/piano_wavetable.dat

	# Prune non-lib content from vendored Ruby gems (mirrors linux-release.sh)
	local gemdir="${ED}${SONIC_PI_INSTALL_ROOT}/app/server/ruby/vendor"
	if [[ -d ${gemdir} ]]; then
		find "${gemdir}" -mindepth 2 -maxdepth 2 ! -name lib -exec rm -rf {} + || die
	fi
	rm -rf "${ED}${SONIC_PI_INSTALL_ROOT}/app/server/ruby/rb-native" || die

	# GUI theme + compiled translations (.qm); language picker scans lang/
	insinto "${SONIC_PI_INSTALL_ROOT}/app/gui"
	doins -r app/gui/theme
	doins -r app/gui/lang

	# Example user configs
	if [[ -d app/config/user-examples ]]; then
		insinto "${SONIC_PI_INSTALL_ROOT}/app/config"
		doins -r app/config/user-examples
	fi

	# Shared data; Paths.etc_path resolves via ${SONIC_PI_INSTALL_ROOT}/etc symlink
	insinto /usr/share/${PN}
	doins -r etc/examples
	doins -r etc/snippets
	doins -r etc/samples
	doins -r etc/doc
	[[ -d etc/buffers ]] && doins -r etc/buffers
	insinto /usr/share/${PN}/synthdefs
	doins -r etc/synthdefs/compiled

	dosym -r /usr/share/${PN} "${SONIC_PI_INSTALL_ROOT}/etc"

	newicon app/gui/images/icon.png sonic-pi.png
	make_desktop_entry sonic-pi "Sonic Pi" sonic-pi "AudioVideo;Audio;Education;"

	dodoc README.md CHANGELOG.md LICENSE.md
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "Sonic Pi 5 uses the SuperSonic engine (not SuperCollider)."
	elog "On Linux it prefers PipeWire; JACK is dlopened when available."
	elog "User config lives in ~/.sonic-pi/ (v5 keeps its own settings)."
}
