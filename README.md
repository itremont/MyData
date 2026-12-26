# MyData

Personal Claude Code plugin marketplace of Ivo W. Tremont-Lukats, MD. The marketplace name is `mydata`.

## What it holds

| Plugin | Purpose |
|---|---|
| [`biostat-methods`](plugins/biostat-methods/README.md) | Biostatistics and Bayesian methods reference for trial design, peer review, and expert-witness work |

The current version of each plugin is in its `.claude-plugin/plugin.json`.

## Install

In a Claude Code session (version 2.1.275 or later):

```
/plugin install biostat-methods --marketplace itremont/MyData
```

## Update

In a terminal:

```
claude plugin marketplace update mydata
claude plugin update biostat-methods@mydata
```

Then start a new session, or run `/reload-plugins` in an open one.

Other install routes, checks, and the rule for claude.ai are in [INSTALL.md](plugins/biostat-methods/INSTALL.md).

## Editing

The skill files here are exported from a separate source edition. Do not edit anything under `plugins/biostat-methods/skills/` in this repository: the next export overwrites it.
