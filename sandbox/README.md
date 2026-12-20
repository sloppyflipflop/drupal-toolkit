# Drupal Toolkit sandbox

I use the sandbox to see how the projects I develop look and work within Drupal. It gives me a place to try out new ideas, test functionality and make adjustments as I go.

The sandbox supports multiple independent Drupal installations, allowing me to test modules, themes and distributions in different environments.

## Getting started

You'll need Git, DDEV and a running Docker provider. To set up a separate
site, you'll also need Python 3 and unzip.

If you haven't downloaded the toolkit yet, run these commands.

```sh
git clone https://github.com/sloppyflipflop/drupal-toolkit.git
cd drupal-toolkit
```

## Choose a site

Run setup from the repository root. That's the folder you just opened.

| I want to… | Command |
| --- | --- |
| See which sites are already registered | `ddev list` |
| Set up or check the original site | `ddev setup` |
| Set up or check a separate site | `ddev setup <distribution>` |

Replace `<distribution>` with the name in the [setup notes](distributions/).
Check that another project on your computer isn't using that name.

The original site uses the [distribution setting](distribution). Changing
that file won't convert an existing site. A separate site starts with a
copy of the starter from your latest commit. Running setup again keeps
that copy and any local changes.

**Before confirming an installation**, check which site and database
you're using. If Drush asks to drop tables, continue only after verifying
the target database is empty. Review any module removals against the
setup notes for your distribution.

## Start and stop a site

Once setup is complete, use these commands from the repository root.

| Action | Original site | Separate site |
| --- | --- | --- |
| Start | `ddev start` | `ddev start <distribution>` |
| Stop | `ddev stop` | `ddev stop <distribution>` |

Starting a site leaves your terminal in the same folder. Before running
Drush, Composer or `ddev launch`, open the folder for the site you want
to work on.

- **Original site** — Stay in the repository root.
- **Separate site** — Open `sandbox/environments/<distribution>/`.

Run `ddev drush status` and check the site URI and install profile.
Then run `ddev launch` to open the site. For an administrator login,
run `ddev drush uli --no-browser` and open the one-time link privately.

## Troubleshooting

### Setup stopped partway through

If the database contains tables, setup checks the site and skips
installation. Run `ddev drush status` and `ddev drush pm:list --status=enabled`
from the site's folder to see what finished. Review the
[setup notes](distributions/) before resuming.

If you have an existing database in a fresh checkout, start the site
and run `ddev composer install` and `ddev exec npm ci` from its folder
to restore missing dependencies.

### Drupal can't find a module or theme

For the original site, follow the [package guide](../docs/development/adding-a-package.md).
Check that the links point to the same files on your computer and in DDEV.

```sh
bash sandbox/scripts/check-links
ddev exec bash sandbox/scripts/check-links
```

For a separate site, check the distribution's setup notes to see which
packages it shares. Run `ddev setup <distribution>` from the repository
root to verify the configured module mounts on an installed site.

For sync issues with shared modules, see [Sandbox troubleshooting](troubleshooting.md).
