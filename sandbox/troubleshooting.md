# Sandbox troubleshooting

## Mutagen reports “scan crossed filesystem boundary”

If `ddev list` shows `running (problems)`, open the affected site's folder
and run `ddev mutagen status -l`. Look for the paths under **Scan problems**.

If the paths point to shared modules, Mutagen may be trying to sync files
that DDEV already makes available inside the container.

### Check the package settings

For a separate site, look in `sandbox/templates/<distribution>/` for
`config.packages.yaml`. If the template exists, compare it with the file
in the site's `.ddev/` folder. If you already have a local file, review
any differences before changing it.

If the local file is missing, copy the template. Here's how to do that for
Webspark from the repository root. The copy skips an existing file.

```sh
cp -n sandbox/templates/webspark/config.packages.yaml sandbox/environments/webspark/.ddev/
```

### Verify the fix

After updating the settings, restart the affected site and check Mutagen
again. For Webspark, run these commands from the repository root.

```sh
(cd sandbox/environments/webspark && ddev restart && ddev mutagen status -l)
```

Once the scan problems are gone, run `ddev setup webspark` to check the
site and its shared modules.

If DDEV asks where to import Drupal uploads, choose `sites/default/files`.
