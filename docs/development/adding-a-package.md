# Adding a package to the sandbox

I keep each project in its own folder under `packages/`. To try it in
the sandbox, I link that folder to Drupal so I can edit the files in one
place and see the changes on the site.

Start the [sandbox](../../sandbox/) and run the commands below from the
repository root. Replace `example` with the name Drupal uses for your
module or theme. You only need to create the link once.

## Add a module

For a module named `example`, check that
`packages/modules/example/example.info.yml` exists.

If `docroot/modules/custom/example` already exists, check where it points
before continuing. If it already links to your module, skip the link command.

```bash
ln -s ../../../packages/modules/example docroot/modules/custom/example
ddev drush cr
```

Open **Extend** in Drupal. Find your module, select it and choose **Install**.
Try the feature on a test page.

## Add a theme

For a theme named `example`, check that
`packages/themes/example/example.info.yml` exists.

```bash
bash packages/themes/link-theme example
ddev drush cr
```

Open **Appearance** in Drupal. Linking the theme makes it available in
the list. To see it on the site, choose **Install and set as default**.
If it's already installed, choose **Set as default**. You can switch back
by setting your previous theme as the default again.

## Before sharing your package

Add installation instructions to your project's README and link to it
from the [module list](../../packages/modules/) or
[theme list](../../packages/themes/). Try installing it on a separate
site to catch any requirements the sandbox already provides.
