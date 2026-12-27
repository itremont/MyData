# Installing and updating biostat-methods

The plugin installs from this repository's marketplace, which is named `mydata`. No file needs to be copied by hand.

## Install

In a Claude Code session (version 2.1.275 or later):

```
/plugin install biostat-methods --marketplace itremont/MyData
```

From a terminal (version 2.1.292 or later):

```
claude plugin install biostat-methods --marketplace itremont/MyData
```

On an older version, add the marketplace first:

```
claude plugin marketplace add itremont/MyData
claude plugin install biostat-methods@mydata
```

## Update

```
claude plugin marketplace update mydata
claude plugin update biostat-methods@mydata
```

Then start a new session, or run `/reload-plugins` in an open one. Claude Code leaves automatic updates off for marketplaces like this one. To turn them on, run `/plugin`, open the **Marketplaces** tab, and select `mydata`.

## Check the installed version

```
claude plugin list
```

The version shown must match `version` in `.claude-plugin/plugin.json` and `metadata.version` in `skills/biostat-methods/SKILL.md`. Those two values must always agree.

## claude.ai

Do not upload a zip made from this repository to claude.ai. The claude.ai copy of the skill comes from the source edition, and this repository is an export of it. The prebuilt 2.0.0 upload zip that used to sit in this folder was removed because it was out of date.

## Editing

Do not edit files under `skills/` here. Changes are made in the source edition and exported to this repository, so an edit made here is lost at the next export.

## Reference numbers

References 1300 to 1343 (`references/bayes-across-disciplines.md`) were numbered 300 to 343 in versions before 2.2.0. The current 300-series is a different list that starts with odds ratios and Bayesian survival. Operating rule 9 in `SKILL.md` describes every number series.

`VERIFICATION.md` is a dated record of the 2.0.0 installation. It does not describe the current version.
