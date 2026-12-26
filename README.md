# quantum

Personal Gentoo ebuild repository (`profiles/repo_name`: **quantum**).

Software I want that is missing, outdated, or unsupported upstream in `::gentoo` — best-effort, no SLA.

See [CONTRIBUTING.md](CONTRIBUTING.md) for commit style and packaging notes.

## Enable

With [app-eselect/eselect-repository](https://wiki.gentoo.org/wiki/Eselect/Repository):

```
eselect repository add quantum git https://github.com/retsamedoc/quantum-overlay.git
emaint sync -r quantum
```

Or write `/etc/portage/repos.conf/quantum.conf` manually:

```
[quantum]
location = /var/db/repos/quantum
sync-type = git
sync-uri = https://github.com/retsamedoc/quantum-overlay.git
auto-sync = yes
priority = 50
```

Masters: `gentoo` (see `metadata/layout.conf`). After cloning or editing ebuilds locally, refresh the cache with:

```
egencache --repo=quantum --update --update-use-local-desc --update-pkg-desc-index
```

## Packages

| Package | Notes |
|---|---|
| `app-editors/cursor` | Grok Build desktop 3.36.4 (official `.deb`, `/opt/cursor`); `USE=agent` pulls CLI |
| `dev-util/cursor-agent` | Cursor Agent CLI 2026.12.23 (`agent` / `cursor-agent` from [cursor.com/install](https://cursor.com/install)) |
| `media-fonts/material-design-icons` | Material Design icon fonts |
| `media-sound/sonic-pi` | Sonic Pi 5.1.0 (SuperSonic + Clockwork, Qt 6) |

## Cursor / Grok Build notes

Cursor was renamed **Grok Build** in November 2026. Linux packages, download hosts, settings folders, and these Portage atoms still use the Cursor names. The desktop menu entry is Grok Build; the package installs both `cursor` and `grok-build`.

`::gentoo` treecleaned `app-editors/cursor` and `dev-util/cursor-agent` in June 2026 and later dropped `licenses/cursor`. This overlay ships current releases and `licenses/cursor`.

The Grok Build TUI (`grok`) is a separate terminal product and is not packaged here. This overlay still ships the Cursor Agent CLI that [cursor.com/install](https://cursor.com/install) publishes.

```
# Accept the Cursor EULA (license from this overlay)
echo 'app-editors/cursor cursor' >> /etc/portage/package.license
echo 'dev-util/cursor-agent cursor' >> /etc/portage/package.license

emerge app-editors/cursor                  # desktop only
emerge app-editors/cursor[agent]           # desktop + Agent CLI
emerge dev-util/cursor-agent               # CLI only
```

If distfile fetches return HTTP 403, Cloudflare is blocking the default User-Agent. Use something like:

```
FETCHCOMMAND='curl -A Mozilla/5.0 -L -o "${DISTDIR}/${FILE}" "${URI}"'
RESUMECOMMAND='curl -A Mozilla/5.0 -L -C - -o "${DISTDIR}/${FILE}" "${URI}"'
```

## Support / scope

This is a **personal** overlay. Packages land here when I want them and `::gentoo` (or upstream) does not support them yet — or ships something too old/masked to use. Expect breakage, delayed bumps, and no guaranteed compatibility matrix. Issues and PRs are welcome; fixes are best-effort.

## Not in this overlay

Use `::gentoo` for SuperSlicer, miniz, and qhull. The old Cura 4.6.1 archive stack was removed from this repo.
