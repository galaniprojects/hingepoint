<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/wordmark-dark.svg">
    <img src="assets/wordmark-light.svg" alt="Hingepoint." height="56">
  </picture>
</h1>

An agent skill for the **Hingepoint way of working**: AI agents write the code, and a human
architect can own it and stand behind it. Work moves from an agreed **intent** to a
**signed-off spec** and a **calibrated plan**, then through milestone delivery with gated
human review. Where progress depends on a human decision, approval or delivery, the plan
names the spot in advance as a *Hingepoint*.

Learn more about the method at **[hingepoint.ai](https://hingepoint.ai)**.

The skill works in any harness that supports [Agent Skills](https://agentskills.io) (Claude
Code, claude.ai, Claude Desktop, Codex, Cursor, Gemini CLI, GitHub Copilot and others). This
repository also ships as a plugin or extension for the harnesses that have plugin formats.

## Install

### Claude Code

```text
/plugin install hingepoint --marketplace galaniprojects/hingepoint
```

That needs Claude Code 2.1.275 or later. On older versions:

```text
/plugin marketplace add galaniprojects/hingepoint
/plugin install hingepoint@hingepoint
```

Get updates with `/plugin marketplace update hingepoint`.

### claude.ai, Claude Desktop and Cowork

Add this repository as a marketplace, then install the plugin from it:

1. Open **Customize → Plugins → Add → Add marketplace**.
2. Enter `galaniprojects/hingepoint` (or the repository URL) and sync.
3. Install **hingepoint** from the marketplace.

If your client doesn't offer **Add marketplace**, upload the plugin instead:

1. Download `hingepoint-plugin-X.Y.Z.zip` from the [latest release](https://github.com/galaniprojects/hingepoint/releases/latest).
2. Open **Customize → Plugins → Add → Upload plugin** and choose the zip.

A plugin uploaded this way syncs to Claude Code too. If your plan or organisation doesn't
allow plugin uploads, you can upload `hingepoint-skill-X.Y.Z.zip` under **Customize → Skills**
instead. Skills need code execution enabled.

### Any Agent Skills harness (skills CLI)

```bash
npx skills add galaniprojects/hingepoint
```

The [skills CLI](https://github.com/vercel-labs/skills) installs the skill into the agents it
detects (Codex, Cursor, Copilot, Claude Code and others), per project or globally.

### Cursor

Cursor reads `.cursor-plugin/marketplace.json`, which points to the plugin in
`plugins/hingepoint/`. Team admins can add it under **Dashboard → Plugins → Team Marketplaces
→ Import from Repo** using this repository's URL. To try it locally:

```bash
git clone https://github.com/galaniprojects/hingepoint ~/src/hingepoint
mkdir -p ~/.cursor/plugins/local
ln -s ~/src/hingepoint/plugins/hingepoint ~/.cursor/plugins/local/hingepoint
```

### Gemini CLI

```bash
gemini extensions install https://github.com/galaniprojects/hingepoint
```

On Windows, this needs Git with symlinks enabled. Otherwise use the skills CLI.

### Codex

```bash
codex plugin marketplace add galaniprojects/hingepoint
```

Then install **hingepoint** from the Plugins directory in the Codex app.

### Manual installation

Unzip `hingepoint-skill-X.Y.Z.zip` from the [latest release](https://github.com/galaniprojects/hingepoint/releases/latest),
or copy `plugins/hingepoint/skills/hingepoint/` from this repository, into a skills directory:

| Harness | Project | Personal |
| --- | --- | --- |
| Codex, Cursor, others | `.agents/skills/hingepoint/` | `~/.agents/skills/hingepoint/` |
| Claude Code | `.claude/skills/hingepoint/` | `~/.claude/skills/hingepoint/` |

## Use

Once installed, the agent picks the skill up when you start planning, specifying or
implementing a change against an agreed intent. You can also invoke it directly as
`/hingepoint`. On first use in a repository, it offers to create an Insight register and asks
where it should live (it suggests `hingepoint/`).

## Repository layout

Everything that ships is in `plugins/hingepoint/`. The rest of the repository lists that
plugin for each harness or builds the release.

```text
plugins/hingepoint/                   the plugin; exactly what ships
├── .claude-plugin/plugin.json          Claude Code / claude.ai manifest
├── plugin.json                         Agent Plugins manifest (Cursor, Codex)
├── skills/hingepoint/                  the skill: SKILL.md, assets/ (templates), references/
└── README.md, LICENSE, NOTICE

.claude-plugin/marketplace.json       Claude Code marketplace  → plugins/hingepoint
.cursor-plugin/marketplace.json       Cursor marketplace       → plugins/hingepoint
.agents/plugins/marketplace.json      Codex marketplace        → plugins/hingepoint
gemini-extension.json, skills         Gemini CLI extension (skills is a symlink to the plugin's skills/)
scripts/build-bundles.sh              builds the release zips from plugins/hingepoint/
.github/workflows/release.yml         publishes a release for each vX.Y.Z tag
CHANGELOG.md                          release notes
```

Releases are tagged `vX.Y.Z`. Each tag builds the two download bundles and publishes them on
the GitHub release: `hingepoint-plugin` is `plugins/hingepoint/` and `hingepoint-skill` is
`plugins/hingepoint/skills/hingepoint/`. See [CHANGELOG.md](CHANGELOG.md).

## Contributing

Insights from using the method, requests and bug reports are very welcome: please
[open an issue](https://github.com/galaniprojects/hingepoint/issues/new/choose). See
[CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

Copyright 2026 Anastasia Galani and Ingo Rübe. Licensed under the
[Apache License, Version 2.0](LICENSE). "Hingepoint" is a trade mark of the authors. The
licence grants no trade mark rights; see [NOTICE](NOTICE).
