# Webspark

I use Webspark in the sandbox to develop and test projects within an environment similar to the ASU websites I work with.

## Getting started

From the root of the repository, run the following command.

```bash
ddev setup webspark
```

This creates an independent Webspark installation with its own database, dependencies and site files.

If Webspark is already installed, the setup command checks the existing installation.

## Managing the environment

| Command               | Description                       |
| --------------------- | --------------------------------- |
| `ddev setup webspark` | Set up or verify the environment. |
| `ddev start webspark` | Start the environment.            |
| `ddev stop webspark`  | Stop the environment.             |
| `ddev list`           | View available environments.      |

Once the environment is running, you can access it at [webspark.ddev.site](https://webspark.ddev.site).

## Local configuration

Since the sandbox runs locally, some features included with Webspark aren't needed.

During setup, the sandbox makes the following adjustments.

- Disables access to ASU authentication routes.
- Removes the SiteFactory installation wizard.
- Removes Acquia Purge and its related modules.

These adjustments are specific to the sandbox and leave the original Webspark distribution unchanged.

## Working with Webspark

To run Drupal-specific commands, open the environment directory.

```bash
cd sandbox/environments/webspark
```

For example, you can check the installation or rebuild Drupal's cache.

```bash
ddev drush status
ddev drush cr
```

## Resources

- [Sandbox documentation](../README.md)
- [Sandbox troubleshooting](../troubleshooting.md)
- [Webspark distribution](../../distributions/webspark/)
- [Webspark source code](https://github.com/ASUWebPlatforms/webspark)
