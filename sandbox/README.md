# Webspark sandbox

I use the sandbox to try changes on my computer before using them on a
live site. It runs Webspark with the Renovation theme.

If you already have a site and just want to install a module, follow
the instructions in the [module catalog](../packages/modules/).

## Local setup

You'll need Git, DDEV and a running Docker provider. The folder containing
`composer.json` and `.ddev/` is the repository root. Run the commands
below from there.

### First time setting up the site

If you haven't downloaded the project yet, open a terminal and run

```sh
git clone https://github.com/sloppyflipflop/webspark-toolkit.git
cd webspark-toolkit
```

This checkout uses the DDEV project name `webspark-toolkit` and the default
MariaDB database `db`. If another checkout already uses that project name,
resolve the conflict before starting setup.

**Before confirming an installation**, stop if Drush proposes dropping
existing tables. When reviewing module removal, expect the SiteFactory
installer and Purge modules. Cancel if unrelated modules appear.

```sh
ddev setup
```

- **Empty database.** Setup installs the dependencies and Webspark. It
  enables [Playground Isolation](modules/playground_isolation/) to block
  ASU sign-in routes locally. CAS stays installed.
- **Existing database.** Setup checks the site and skips installation.
  If you have a fresh checkout with an existing database, run
  `ddev start`, `ddev composer install` and `ddev exec npm ci` before
  running setup if the dependencies are missing.

When setup reports **Webspark is ready**, run `ddev launch`.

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
`webspark` install profile. The link checks should show the same paths
on your computer and inside DDEV.

### Setup stopped partway through

Once the database contains tables, setup switches to verification only.
Run `ddev drush status` and `ddev drush pm:list --status=enabled` to see
what finished. Check the [setup steps](scripts/setup) before resuming.
Keep the existing database while you investigate.

### Drupal can't find a module or theme

Check the two link results above. A missing link can prevent Drupal from
seeing files under `packages/`. After fixing the link, run `ddev drush cr`
and check **Extend** for modules or **Appearance** for themes.
