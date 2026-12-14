# Personal Memory Skill

A small Codex skill for managing a local, private memory file. It records only information you explicitly ask it to remember, supports listing/searching/updating/deleting entries, and uses entries only when they relate to the current request.

中文说明见 [README.zh-CN.md](README.zh-CN.md)。

## Install

Run `./install.ps1` from PowerShell, or copy `SKILL.md` into `%USERPROFILE%\.codex\skills\personal-memory\SKILL.md`. The installer also adds a concise global instruction to `%USERPROFILE%\.codex\AGENTS.md`, so Codex checks the memory file at the beginning of conversations. It preserves existing AGENTS.md content and does not duplicate its own block.

The private memory file is stored outside the repository at `%LOCALAPPDATA%\PersonalMemory\memory.md`.

## Privacy

The repository must not contain private memory entries, access tokens, API keys, or user-specific absolute paths. `.gitignore` excludes common local secret and memory files. Review changes before publishing. Do not add your local memory file to this repository.

## Limits

The global instruction applies to Codex sessions that read `%USERPROFILE%\.codex\AGENTS.md` and can access the same local file. It does not sync memory across devices or make it available in unrelated chat products.
