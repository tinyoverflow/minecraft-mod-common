[![NAME: watch the tutorial on YouTube](https://raw.githubusercontent.com/tinyoverflow/minecraft-mod-ID/main/gallery/video.jpg)](https://youtu.be/VIDEO)

**Question of the player?** What NAME does about it, in one or two sentences.

> [!NOTE]
> NAME is not released yet.

![What the most important picture shows](https://raw.githubusercontent.com/tinyoverflow/minecraft-mod-ID/main/gallery/PICTURE.png)

It runs entirely on your client. The server needs nothing installed, so it works in singleplayer, on vanilla servers and on large networks alike.

## How it works

1. First step.
2. Second step.

## TOPIC

One section for each thing that needs more than a line.

## Features

- **Feature:** what it does.
- **Languages:** English and German.

| Picture | Picture |
| --- | --- |
| ![Description](https://raw.githubusercontent.com/tinyoverflow/minecraft-mod-ID/main/gallery/A.png) | ![Description](https://raw.githubusercontent.com/tinyoverflow/minecraft-mod-ID/main/gallery/B.png) |

## Good to know

- Limits and what players may wonder about.

## Settings

Where they are and what can be changed.

## Requirements

- Minecraft 26.3 with [Fabric Loader](https://fabricmc.net/use/)
- [Fabric API](https://modrinth.com/mod/fabric-api)

NAME is built with [Bookbinder](https://github.com/tinyoverflow/minecraft-mod-bookbinder), which is already included.

## Your data

Everything stays on your computer. NAME sends nothing to anyone. What is saved, and where.

## License

Copyright © YEAR tinyoverflow. NAME is open source under the [GNU Lesser General Public License, version 3](https://github.com/tinyoverflow/minecraft-mod-ID/blob/main/COPYING.LESSER). You may use it, share it, change it and put it in modpacks. If you pass on a changed version, its source code must be available under the same license.

<!-- modrinth:end -->

## Building

You need JDK 25.

```sh
tools/bookbinder.sh             # once per version of Bookbinder
./gradlew build                 # jar in build/libs
./gradlew runClientGameTest     # tests in a real client, needs a display
```
