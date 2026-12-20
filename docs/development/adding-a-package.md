# Adding a package to the sandbox

I keep each module and theme in its own folder under `packages/`. That way,
I can edit the files in one place and see how the same project works on
different Drupal sites.

[Set up the sandbox](../../sandbox/) and choose the site you want to use.
Replace `example` with the machine name of your module or theme. It should
match the name of the folder and the first part of the `.info.yml` filename.

| Package | File to look for |
| --- | --- |
| Module | `packages/modules/example/example.info.yml` |
| Theme | `packages/themes/example/example.info.yml` |

## Use the original site

From the repository root, link the package to Drupal. You only need to do
this once. If the destination already exists, check where it points before
continuing. Skip this step if it already links to your package.

For a module, run this command.

```bash
ln -s ../../../packages/modules/example docroot/modules/custom/example
```

For a theme, use the theme script.

```bash
bash packages/themes/link-theme example
```

Stay in the repository root and skip to [Install the package](#install-the-package).

## Use a separate site

Open the site's folder under `sandbox/environments/`. For example, to work
on the separate Webspark site, run this from the repository root.

```bash
cd sandbox/environments/webspark
```

Open `.ddev/docker-compose.packages.yaml` in that folder. Each entry under
`services.web.volumes` makes a folder from the toolkit available to Drupal.
If your package is already listed, skip to [Install the package](#install-the-package).

To try a new package on this site, add the matching line below to the
existing list. Keep the other entries and match their indentation.

For a module, add this line.

```yaml
      - "${DDEV_APPROOT}/../../../packages/modules/example:/var/www/html/docroot/modules/custom/example:ro"
```

For a theme, add this line.

```yaml
      - "${DDEV_APPROOT}/../../../packages/themes/example:/var/www/html/docroot/themes/custom/example:ro"
```

The `:ro` at the end makes the files read-only inside the container.
Make your changes in the original package folder.

If the site uses Mutagen, check `upload_dirs` in `.ddev/config.packages.yaml`.
Include `modules/custom` for modules or `themes/custom` for themes so Mutagen
skips those folders. Keep `sites/default/files` first and preserve any
other entries. See [Sandbox troubleshooting](../../sandbox/troubleshooting.md)
if you run into sync issues.

Restart the site from its folder to apply the changes.

```bash
ddev restart
```

These settings only affect this site. To include a package in future
installations, update the matching files under
[`sandbox/templates/`](../../sandbox/templates/). Setup copies those files
when it creates a site. It leaves existing sites alone.

## Install the package

From the site's folder, check the site URI before rebuilding Drupal's cache.

```bash
ddev drush status
ddev drush cr
ddev launch
```

- **Module** — Open **Extend**, select the module and choose **Install**.
- **Theme** — Open **Appearance** and choose **Install and set as default**.
  If the theme is already installed, choose **Set as default**. You can
  switch back by setting your previous theme as the default again.

Each site has its own settings. Changes to the source files affect every
site that uses them.

## Before sharing your package

Explain what the package does, what it needs and how to install it in its
README. Try installing it on a separate site to catch any requirements
your usual setup already provides.
