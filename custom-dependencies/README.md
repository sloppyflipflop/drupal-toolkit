# Site dependencies and patches

Use this folder for Composer packages and fixes that your site needs in
addition to what Webspark provides. Keeping them here makes it easier to
see what you added when you update Webspark.

If a reusable module or theme needs a package, declare it in that project's
own `composer.json` so someone installing it elsewhere knows what it needs.

## Add or remove a package

Run the command you need from the repository root with DDEV running.
Replace `vendor/package` with the Composer package name.

To add a package, run

```sh
ddev composer custom-require vendor/package
```

Before removing a Drupal module's files, uninstall the module in Drupal
and review any data Drupal says it will delete. Then remove the package.

```sh
ddev composer custom-remove vendor/package
```

Check the change in [composer.json](composer.json), then follow
[Apply and review changes](#apply-and-review-changes).

## Add a patch

A patch changes a package's code when Composer installs it. Check that
the fix applies to the version your site uses.

Add an entry to [patches.custom.json](patches.custom.json). Keep any
existing entries. Replace the example values with the package name, a
short explanation of the fix and a link to the patch you reviewed.

```json
{
  "vendor/package": {
    "Fix the missing label on the edit form": "https://example.org/fix-label.patch"
  }
}
```

## Apply and review changes

A full Composer update can change unrelated packages. Start with a clean
working tree so you can identify everything the update changed.

```sh
ddev composer update
git status --short
git diff -- custom-dependencies composer.json composer.lock composer.patches.json
```

Check the versions in the lockfile. If you added a patch, look for it in
Composer's output and reproduce the original issue to confirm the fix.
Review any unexpected changes before committing.
