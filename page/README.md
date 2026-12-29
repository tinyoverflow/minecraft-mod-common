# The page of a mod

Every mod in this family has the same kind of page: the same title, icons, order and wording. This is the standard for the existing mods and for new ones.

## Pictures

Everything is in the folder `gallery` of the mod.

| File | What it is | How it is made |
| --- | --- | --- |
| `title.png` | A scene from the game that fades out at the bottom, the icon and the name in letters of the mod's color | `GenerateTitle.java` in this folder |
| `video.jpg` | The thumbnail of the tutorial on YouTube, 1920x1080, with a play button. In the README it links to the video | `play-button.sh` in this folder |
| `icon.png` or `icon.gif` | The icon for Modrinth: the book on paper, 480x480, at most 256 KiB. Animated or not | `GenerateIcon.java` in this folder, and `animate.sh` for the GIF |
| `*.png`, `*.jpg` | Screenshots, 2560x1440 at GUI scale 5, light design, in English. JPG if they mostly show the world, because Modrinth takes 5 MiB at most | a test called `GalleryGameTest` |
| `gallery.json` | Order, titles and descriptions of the screenshots on Modrinth. One of them has `"featured": true` | by hand |

The icon in the jar is `src/main/resources/assets/<id>/icon.png`: a closed book, drawn with 32x32 pixels and saved with 512x512, without a background. The cover has a color of its own, and the picture on it is in the middle.

In the folder of the mod, with this repository next to it:

```sh
java ../common/page/GenerateIcon.java src/main/resources/assets/<id>/icon.png gallery/icon.png
java ../common/page/GenerateTitle.java <Name> src/main/resources/assets/<id>/icon.png <background>.png gallery/title.png <color>
```

The letters have the color of the cover, but brighter, so that they stand out:

| Mod | Color |
| --- | --- |
| Stashbook | `gold`, like the lock on its cover |
| Bookbinder | `d9693f`, like the thread |
| Pulseline | `d23c4b` |
| Buildbook | `4aa56c` |
| Workbook | `4f7fd0` |

The background of the title is a scene that tells what the mod is about, also 2560x1440. The icon covers its middle and the letters its lower part, so what matters belongs on the left and on the right.

All pictures of the world use the shaders Complementary Reimagined. `GalleryGameTest` only runs if the variable `GALLERY` is set. It turns on the first shader pack in the folder `GALLERY_SHADERS`, for which Iris and Sodium have to be loaded:

```sh
export GALLERY=1 GALLERY_SHADERS=<folder with the shader pack>
export JAVA_TOOL_OPTIONS="-Dfabric.addMods=<iris>.jar:<sodium>.jar"
./gradlew runClientGameTest
```

In Stashbook the variables are still called `STASHBOOK_GALLERY` (the folder for the pictures) and `STASHBOOK_TEST_SHADERS`.

Shader packs and other mods never go into the repository.

## README

[TEMPLATE.md](TEMPLATE.md) has the sections in their order. Leave out what a mod does not need, but do not move or rename sections.

- The first paragraph is a **question in bold** that the player has, and what the mod does about it. Modrinth shows it as the summary, so it has at most 256 characters.
- At the top is `title.png`. Below the first paragraph is the thumbnail of the tutorial with a link to it, or the most important screenshot as long as there is no video.
- Pictures have complete addresses (`https://raw.githubusercontent.com/…/main/gallery/…`), because Modrinth shows the same text. They also have a description for people who do not see them.
- Sections about one topic come after *How it works*, each with its pictures.
- The page on Modrinth follows `main` right away, also without a release. Describe new features only when they are released.
- Modrinth stops at `<!-- modrinth:end -->`. What only developers need comes after it.
- As long as a mod is not released, a note says so. If there is nothing to play yet, the page only promises what is decided.
- Write for players: short sentences, no technical terms, no promises that the mod does not keep.
