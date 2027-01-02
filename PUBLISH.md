# Publishing

Publishing a GitHub release runs [release.yml](.github/workflows/release.yml). It builds and
tests the tag, attaches the `.vsix` to the release, and publishes that same file to each
registry that is turned on.

## Release a version

Open the draft on the [releases page](https://github.com/blowndotnet/blowndotnet-esphome-vscode/releases),
check its notes and publish it. Every push to `dev` updates the draft's version and notes.

Versions are `year.month.patch`, like ESPHome's own. The first release of a month is `v2027.1.0`,
the next one `v2027.1.1`, and the first one of the next month `v2027.2.0`. The month is in UTC.

Dependabot updates don't need a release by hand. Once the first release is out, they go out every
Monday if nothing else is unreleased.

The version comes from the tag, so `package.json` does not need to change. A pre-release
gets the `.vsix` attached but is not sent to the registries.

A release that another workflow publishes with `GITHUB_TOKEN` does not start this one. Run the
Release workflow by hand for those, and choose the tag, not a branch, to run it from.

If one registry fails, use "Re-run failed jobs" on the workflow run. A version that is already
published is skipped.

## Set up a registry

Nothing is sent to a registry until its repository variable is `true`. The publisher and name
come from `package.json`.

| Registry | Variable |
| --- | --- |
| [Open VSX](https://open-vsx.org) | `PUBLISH_TO_OPEN_VSX` |
| [Visual Studio Marketplace](https://marketplace.visualstudio.com) | `PUBLISH_TO_MARKETPLACE` |

Both use trusted publishing, so there are no tokens to store. On each registry, add this
repository and the workflow `release.yml` as a trusted publisher for the namespace or publisher,
then set the variable under Settings > Secrets and variables > Actions > Variables.
