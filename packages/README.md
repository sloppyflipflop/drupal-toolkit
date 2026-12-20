# Packages

This is where I keep the modules, themes and other projects I develop for Drupal.

Each project is kept separate so you can use it on your own site independently of the rest of this repository.

## Package categories

| Category            | Description                                       |
| ------------------- | ------------------------------------------------- |
| [Modules](modules/) | Additional features and functionality for Drupal. |
| [Themes](themes/)   | Custom themes for Drupal.                         |

Each project includes its own documentation with information on how to install and use it.

## Development status

- **Experimental** — The package is still being developed and tested.
- **Stable** — The package is ready for use on live sites.
- **Deprecated** — The package is no longer recommended for use.

## Adding a package

If you're developing a new package, start by creating a folder under the appropriate category.

For example, a new module would go in `packages/modules/my_module/`, while a new theme would go in `packages/themes/my_theme/`.

Each package should include its own README with information on what it does, how to install it and any requirements it may have.

Once you've added your package, update the README for its category so others can find it.

## Testing a package

You can use the [Drupal Toolkit sandbox](../sandbox/) to develop and test your package locally.

For instructions on adding a package to the sandbox, see [Developing a package](../docs/development/adding-a-package.md).
