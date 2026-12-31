# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/).

## [0.2.1] - 2026-12-31

### Fixed

- Sessions for projects in hidden folders, such as `.dots`, are named without the leading
  dot. Zellij does not find sessions that start with one, so no action worked in them.
- Names that start with a dot are refused when creating or renaming a session.

## [0.2.0] - 2026-12-31

### Added

- `Ctrl R` renames a running session. The renamed session keeps its place in the list
  and its folder. Renaming the current session works too.
- `AGENTS.md` with notes for working on the code.

### Fixed

- Sessions whose name starts with `-` can be previewed, killed and deleted.

## [0.1.0] - 2026-12-29

### Added

- First release: switching sessions in last used order, live previews, new sessions,
  projects from zoxide, layouts, and killing, deleting and resurrecting sessions.

[0.2.1]: https://github.com/codeeno/zellij-quickswitch/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/codeeno/zellij-quickswitch/compare/9c7b239...v0.2.0
[0.1.0]: https://github.com/codeeno/zellij-quickswitch/commit/9c7b239
