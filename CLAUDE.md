# Claude Code guidance for xppAI

This repository contains three independent X++ guidance packages. Choose the package that matches the user's ERP version before reading skills, changing code, or running tests. Do not apply one generation's rules to another.

| ERP version | Package directory | CLI | Canonical skills |
| --- | --- | --- | --- |
| AX 2009 | repository root | `node bin/xppai.js` | `assets/skills/` |
| AX 2012 R3 | `packages/xppai-ax2012/` | `node packages/xppai-ax2012/bin/xppai-ax2012.js` | `packages/xppai-ax2012/assets/skills/` |
| D365FO | `packages/xppai-365/` | `node packages/xppai-365/bin/xppai-365.js` | `packages/xppai-365/assets/skills/` |

Each package has its own CLI, tests, assets, and version-specific evidence rules. The repository [README](README.md) links to each package guide. Read the selected package's `*-core` skill before applying its specialist guidance. AX 2009 uses `xppai-core`; `xppai-init` is a deprecated compatibility entry.

## Use the skills in Claude Code

From the repository root, install the package for the ERP version in use:

```powershell
node .\bin\xppai.js install --target claude
node .\packages\xppai-ax2012\bin\xppai-ax2012.js install --target claude
node .\packages\xppai-365\bin\xppai-365.js install --target claude
```

Run only the command or commands for the versions needed. The `claude` target installs skills in `~/.claude/skills` and command files in `~/.claude/commands`. The `copilot` target installs project skills in the current directory's `.github/skills`; run it from the intended project directory. The `codex` and `qwen` targets are also supported. Skills are Markdown files with YAML frontmatter; edit the canonical package asset, then reinstall to update a copy installation.

The CLI distributes guidance and supports package-specific file workflows. It does not run an AI model, compile X++, deploy to ERP, or prove runtime behavior.

## Development checks

```powershell
npm test
npm --prefix packages/xppai-ax2012 test
npm --prefix packages/xppai-365 test
```

Run checks for the package you changed and follow any additional gate documented in that package. Keep changes package-local unless the task explicitly spans versions. Preserve the other packages' assets and installed skills.
