# quantum

Personal Gentoo ebuild repository (`profiles/repo_name`: **quantum**).

## Enable

Example `/etc/portage/repos.conf/quantum.conf`:

```
[quantum]
location = /var/db/repos/quantum
sync-type = git
sync-uri = https://github.com/retsamedoc/portage.git
auto-sync = yes
priority = 50
```

Or clone this tree and point `location` at it. Masters: `gentoo` (see `metadata/layout.conf`).

## Packages

| Package | Notes |
|---|---|
| `app-editors/cursor` | Cursor 3.19.13 desktop (official `.deb`, `/opt/cursor`); `USE=agent` pulls CLI |
| `dev-util/cursor-agent` | Cursor Agent CLI (`agent` / `cursor-agent` from [cursor.com/install](https://cursor.com/install)) |
| `media-fonts/material-design-icons` | Material Design icon fonts |
| `media-sound/sonic-pi` | Sonic Pi 5.0.0 (SuperSonic engine, Qt 6) |

## Cursor notes

`::gentoo` still carries outdated, masked `app-editors/cursor` / `dev-util/cursor-agent`. This overlay unmasks them via `profiles/package.unmask` and ships current releases.

```
# Accept the Cursor EULA (license from ::gentoo)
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

## Not in this overlay

Use `::gentoo` for SuperSlicer, miniz, and qhull. The old Cura 4.6.1 archive stack was removed from this repo.
