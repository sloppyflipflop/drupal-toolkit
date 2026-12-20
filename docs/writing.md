# Writing for Webspark Toolkit

Write as if a coworker asked how to do something and you have a few
minutes to walk them through it. Start with the task they came to finish.

## Choose where to put the answer

| Reader's question | Where to answer it |
| --- | --- |
| What is Webspark Toolkit? | [Root README](../README.md) |
| What kinds of packages can I use? | [Package guide](../packages/) |
| Which projects are available? | The category README, such as [Drupal modules](../packages/modules/) |
| Can I use this on my site? | The package README |
| How do I run the local site? | [Sandbox guide](../sandbox/) |
| How do I test or change the code? | A developer guide inside the package |

## When you add a project

Write the instructions in the project's folder so they travel with it.
Add one entry to its category page. Update the package guide only if
you're introducing a category. The root README can stay the same.

## Write for the person doing the work

Use **I** when explaining why you built something. Use **you** when
explaining what someone can do with it.

> I kept rebuilding the same layout on different pages. I wanted to
> reuse the design and still be able to edit each page separately.

Give readers something they can try and a way to tell whether it worked.

> Paste a Quote block on another page and change the speaker's name.
> The original page should still show the first speaker's name.

An editor needs to know where to find **Copy block** in the pencil menu.
A developer working on that menu may also need to know that Drupal calls
those actions *contextual links*. Put that detail in the developer guide.

## Organize a package README

Start with the package name and a short explanation of what it does.
Put the most common task near the top. Use the sections that fit the project.

- **Requirements** covers supported versions, dependencies and permissions.
- **Installation** says where the files go and how to enable the package.
- **Configuration** covers settings someone needs to change. Skip it when
  the defaults work.
- **Using the package** walks through a real example and its expected result.
- **Troubleshooting** uses symptoms as headings so readers can find a fix.
- **Development** links to tests, implementation notes and known limits.

For a theme, explain which base theme it needs and how to preview it.
For a distribution, explain what setup installs and what happens to an
existing database. Put warnings before the step that changes data.

## Check the page before committing

- Use one page title and nest headings in order. Use sentence case.
- Number steps that have to happen in order. Use bullets for choices.
- Match button labels exactly and put them in **bold**.
- Use backticks for filenames and commands. Put commands readers can copy
  in fenced code blocks and say where to run them.
- Give links descriptive names. Check relative links in GitHub's preview
  and in the exported package.
- Explain meaningful screenshots in the text and give them useful alt text.
- Verify the steps on a development site. Label planned features clearly.

## References

- [GitHub's guide to READMEs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes)
- [Drupal's README template](https://www.drupal.org/docs/develop/managing-a-drupalorg-theme-module-or-distribution-project/documenting-your-project/readmemd-template)
- [Google's guidance on voice and tone](https://developers.google.com/style/tone)
- [W3C's tips for accessible writing](https://www.w3.org/WAI/tips/writing/)
