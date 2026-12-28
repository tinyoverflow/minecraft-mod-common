# Shared parts of the mods

What [Stashbook](https://github.com/tinyoverflow/minecraft-mod-stashbook), [Pulseline](https://github.com/tinyoverflow/minecraft-mod-pulseline), [Buildbook](https://github.com/tinyoverflow/minecraft-mod-buildbook), [Workbook](https://github.com/tinyoverflow/minecraft-mod-workbook) and the library [Bookbinder](https://github.com/tinyoverflow/minecraft-mod-bookbinder) have in common. There is nothing to install here.

| Folder | What it is | How the mods use it |
| --- | --- | --- |
| `.github/workflows` | Build, release, page on Modrinth and updates of Bookbinder | They link to it with `@v1` |
| `gradle` | Version, changelog and the page on Modrinth | They load it with the version in `gradle.properties` |
| `page` | [Standard](page/README.md) for README, title, icons and pictures, and the programs that draw them | By hand |
| `template` | Everything a new mod starts with | `new-mod.sh` copies it once |

The repositories are next to each other in one folder, each named like its mod, and this one is called `common`. Then the mods use the files from here directly.

## Workflows

| File | What it does |
| --- | --- |
| `mod.yml` | Builds a mod with every push. For a tag such as `v0.2.0` it also creates the release on GitHub and, if a project is given, on Modrinth. |
| `page.yml` | Updates the page on Modrinth, without a release, when the README or the pictures change on `main`. |
| `bookbinder-update.yml` | Looks for a newer Bookbinder and opens a pull request if the mod builds with it. |
| `check-mods.yml` | Builds the mods with the current state of Bookbinder, to notice before its release what breaks. A new mod has to be added to the list in it. |

A mod that releases on Modrinth needs the variable `MODRINTH_PROJECT_ID` and the secret `MODRINTH_TOKEN` with "Create versions" and "Write projects". For the updates it has to allow GitHub Actions to create pull requests.

Players are told about new releases on GitHub, see "Settings" in the README of Bookbinder. For that a mod returns an `UpdateSource` in its `BookbinderMod`, with its repository and the id of its project on Modrinth.

## A new mod

```sh
./new-mod.sh Buildbook "One sentence about it."
```

## Changing something

`v1` is a tag that moves along, so a fix reaches all mods at once:

```sh
git tag -s -f v1 -m "v1"
git push origin main && git push --force origin v1
```

If a change needs changes in the mods too, it becomes `v2`, and every mod switches when it is ready.

## License

Copyright © 2026 tinyoverflow. Open source under the [GNU Lesser General Public License, version 3](COPYING.LESSER).
