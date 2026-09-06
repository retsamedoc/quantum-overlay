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
| `media-fonts/material-design-icons` | Material Design icon fonts |
| `media-sound/sonic-pi` | **WIP** — unfinished ebuild skeleton; deferred until an x86_64 build is worked on |

## Not in this overlay

Use `::gentoo` for SuperSlicer, miniz, and qhull. The old Cura 4.6.1 archive stack was removed from this repo.
