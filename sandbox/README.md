# Drupal Toolkit sandbox

I use the sandbox to develop and test modules, themes and other Drupal
projects on my computer before making changes to a live site.

If you're working on a module or theme, see
[Adding a package to the sandbox](../docs/development/adding-a-package.md).

## Local setup

You'll need Git, DDEV and a running Docker provider. The folder containing
`composer.json` and `.ddev/` is the repository root. Run the commands
below from there.

### First time setting up the site

If you haven't downloaded the project yet, open a terminal and run

```sh
git clone https://github.com/sloppyflipflop/drupal-toolkit.git
cd drupal-toolkit
```

This checkout uses the DDEV project name `drupal-toolkit` and the default
MariaDB database `db`. If another checkout already uses that project name,
resolve the conflict before starting setup.

Check the [distribution setting](distribution) to see which distribution
the sandbox uses. Read the [setup notes for that distribution](distributions/)
before you start. Changing the setting won't convert an existing site.

**Before confirming an installation**, stop if Drush proposes dropping
existing tables or removing modules you didn't expect.

```sh
ddev setup
```

- **Empty database.** Setup installs the dependencies and the selected
  distribution, then applies its local settings.
- **Existing database.** Setup checks the site and skips installation.
  If you have a fresh checkout with an existing database, run
  `ddev start`, `ddev composer install` and `ddev exec npm ci` before
  running setup if the dependencies are missing.

When setup finishes, run `ddev launch` to open the sandbox.

### Open an existing sandbox

```sh
ddev start
ddev launch
```

To sign in as an administrator, run `ddev drush uli --no-browser`.
Open the one-time link privately. Keep it out of screenshots and issue reports.

## Check the site

```sh
ddev drush status
bash sandbox/scripts/check-links
ddev exec bash sandbox/scripts/check-links
```

Look for a connected database, a successful Drupal bootstrap and the
expected install profile for your distribution. The link checks should
show the same paths on your computer and inside DDEV.

### Setup stopped partway through

Once the database contains tables, setup switches to verification only.
Run `ddev drush status` and `ddev drush pm:list --status=enabled` to see
what finished. Review the [setup steps](scripts/setup) and your
[distribution’s setup notes](distributions/) before resuming.
Keep the existing database while you investigate.

### Drupal can't find a module or theme

Check the two link results above. A missing link can prevent Drupal from
seeing files under `packages/`. After fixing the link, run `ddev drush cr`
and check **Extend** for modules or **Appearance** for themes.
