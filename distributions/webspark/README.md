# Webspark

Webspark is Arizona State University's Drupal distribution. It includes the themes, modules and configurations used to build and maintain ASU websites.

I use Webspark as a starting point for developing and testing my own Drupal projects.

## Getting started

If you're interested in running Webspark locally to develop or test a project, see the [sandbox documentation](../../sandbox/).

## Creating a separate project

You can export the files needed to start a separate Webspark project without including the sandbox or custom packages developed for Webspark Toolkit.

From the root of this repository, run the following command.

```bash
bash distributions/webspark/export > webspark-starter.zip
```

The ZIP contains the project files from your latest commit. It does not include your database, site content or local environment settings.

## Resources

- [Webspark source code](https://github.com/ASUWebPlatforms/webspark)
