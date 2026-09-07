# Contributing

Personal Gentoo overlay (`quantum`). Keep changes small and package-focused.

## Commit messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>[optional scope]: <description>

[optional body]

[optional footer]
```

### Types

| Type | When |
|---|---|
| `feat` | New package, USE flag, or user-facing packaging capability |
| `fix` | Broken ebuild, wrong deps, Manifest/fetch, install layout |
| `docs` | README, comments-only docs |
| `chore` | Repo hygiene, masks/unmasks, layout, ignore rules |
| `refactor` | Ebuild cleanup with no behavior change |
| `revert` | Revert a prior commit |

Prefer `feat`/`fix` over `chore` when the change affects packages. Avoid vague types like `update` or `misc`.

### Scope

Optional; use the package atom basename or area when it helps:

- `feat(cursor): …`
- `fix(sonic-pi): …`
- `chore(profiles): …`

Omit scope for repo-wide changes.

### Description and body

- Imperative subject, lowercase after the type (unless a proper noun)
- ~72 characters max; no trailing period
- Subject = **why / outcome**, not a file list
- Optional body (blank line, then 1–3 short sentences) for masks, fetch quirks, or tradeoffs

```bash
git commit -m "$(cat <<'EOF'
feat(cursor): replace gentoo masked builds with 3.19.13

::gentoo still ships stale 2.6.x and has masked the atoms for removal.
Keep desktop plus optional Agent CLI in this overlay.

EOF
)"
```

### Examples

```
feat(cursor): replace gentoo masked builds with 3.19.13
fix(sonic-pi): link system qscintilla for the Qt 6 GUI
chore(profiles): unmask cursor atoms masked in gentoo
docs: document cursor license accept and fetch User-Agent
```

Avoid:

```
Add Cursor 3.19.13 and Agent CLI packages for Gentoo.
feat: update stuff
feat(cursor): add app-editors/cursor/cursor-3.19.13.ebuild and Manifest and README
```

## Packaging notes

- EAPI 8; thin Manifests (DIST-only); masters = `gentoo`
- Prefer official upstream artifacts (`.deb`, source tarballs) over third-party install scripts
- Document license accept requirements and non-obvious fetch quirks in `README.md`
- Put USE flag descriptions in each package's `metadata.xml`; regenerate profiles with egencache (below)

## After changing ebuilds

Refresh the committed Portage cache and local USE descriptions:

```
egencache --repo=quantum --update --update-use-local-desc --update-pkg-desc-index
```

Commit the resulting `metadata/md5-cache/`, `metadata/pkg_desc_index`, and `profiles/use.local.desc` with the package change.
