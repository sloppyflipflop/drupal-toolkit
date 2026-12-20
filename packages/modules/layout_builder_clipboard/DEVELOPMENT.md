# Developing Layout Builder Clipboard

Start by [copying a block](README.md#copy-and-paste-a-block) as an editor.
That gives you a way to check the same behavior after a code change.

Run commands from the Webspark Toolkit repository root with DDEV running.
The tests use Paragraphs and Entity Reference Revisions to check content
nested inside a block. Both are available in the sandbox.

## Run the tests

```sh
ddev exec env SIMPLETEST_DB=mysql://db:db@db/db \
  /var/www/html/vendor/bin/phpunit \
  -c /var/www/html/docroot/core/phpunit.xml.dist \
  --testdox \
  /var/www/html/docroot/modules/custom/layout_builder_clipboard/tests/src
```

Use absolute paths inside the container so PHPUnit can find the configuration
when it starts a separate process for a kernel test.

## Check code style

Limit the PHP check to PHP files. Otherwise, the coding standards tool
can flag valid JavaScript as a PHP error.

```sh
ddev exec vendor/bin/phpcs \
  --standard=Drupal,DrupalPractice \
  --extensions=php,module,inc,install,profile,theme \
  packages/modules/layout_builder_clipboard/
```

Check JavaScript and CSS formatting from the repository root.

```sh
npx prettier --check packages/modules/layout_builder_clipboard/js/actions.js \
  packages/modules/layout_builder_clipboard/css/actions.css
```

## Test a block type

### Check whether the menu should offer Copy block

After updating Webspark, run this read-only check.

```sh
ddev drush php:script \
  /var/www/html/docroot/modules/custom/layout_builder_clipboard/tests/scripts/check-inline-types.php
```

`ELIGIBLE` means the block type meets the menu rule for sample saved and
draft blocks. The check doesn't open a browser, check a real editor's
permissions or copy populated fields.

### Try it in Layout Builder

1. As an editor, add a block and fill in its optional fields. For Text
   Content, try once with a tooltip and once without one.
2. Copy the block before saving the layout. Paste it on the same page
   and on another page. Save both layouts and reload them.
3. Change one copy's text or tooltip. Save and reload. The original and
   the second copy should still have their previous values.
4. Copy a saved block. Paste it on another page and discard the layout
   changes. The new copy should disappear.

Also try pasting in a region that disallows the block. The layout should
stay unchanged. Sign in as a second editor in a separate browser session
and check that they can't paste from the first editor's clipboard.

## How copying works

[CopyBlockForm](src/Form/CopyBlockForm.php) checks the editor's access and
looks up the block in the current layout draft. The pencil menu sends a
protected POST request. Opening the fallback form alone leaves the clipboard
unchanged.

[ClipboardStorage](src/ClipboardStorage.php) uses Drupal's private temporary
storage. The `layout_builder_clipboard.storage` service stores one item per
editor. Call `put('block', $snapshot)` with trusted server data. Calling
`get()` leaves the item available for another paste. Use `clear()` to remove
it. Drupal manages expiration. Callers must check access separately.

[InlineBlockDuplicator](src/InlineBlockDuplicator.php) captures a draft or
a reference to a saved revision with `snapshot($component)`. Each call to
`duplicate($snapshot, $region)` creates a new unsaved block and copies its
supported Paragraphs. The saved revision must remain available. Media,
files, taxonomy terms and linked pages remain shared.

The duplicator rejects missing or mismatched revisions, circular references,
Paragraphs nested more than 16 levels deep, translated content and references
it can't safely duplicate. Inspect the field type and target before adding
support for a new reference.

[PasteBlockController](src/Controller/PasteBlockController.php) checks access
to the source again and verifies that the destination allows the block. It
updates the layout preview. Drupal saves the new content when the editor
selects **Save layout**.

## Update the pencil menu

When changing copy link markup or access rules, increment
`ClipboardMenu::MENU_VERSION` in [ClipboardMenu.php](src/Render/ClipboardMenu.php)
and run `ddev drush cr`. This gives the browser a fresh menu identifier on
the next layout load. Leave the version unchanged for unrelated changes.
