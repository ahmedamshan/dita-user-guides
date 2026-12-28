# End-user guides in DITA

Three end-user guides, written as DITA topics and published as a website and PDFs from one source.

**Website:** https://ahmedamshan.github.io/dita-user-guides/

| Guide | What it covers | PDF |
| --- | --- | --- |
| [Getting started with Steam](https://ahmedamshan.github.io/dita-user-guides/steam/about-steam.html) | Add friends, search for games, use the wishlist, and buy and start a game | [PDF](https://ahmedamshan.github.io/dita-user-guides/steam-guide.pdf) |
| [Getting started with Sketch](https://ahmedamshan.github.io/dita-user-guides/sketch/about-sketch.html) | Download Sketch, start a project, and work with text, shapes, and vectors | [PDF](https://ahmedamshan.github.io/dita-user-guides/sketch-guide.pdf) |
| [Works Cited pages in Word](https://ahmedamshan.github.io/dita-user-guides/word/about-works-cited.html) | Set the MLA style, add sources, and insert and update a Works Cited list | [PDF](https://ahmedamshan.github.io/dita-user-guides/works-cited-guide.pdf) |

## How the guides use DITA

| DITA feature | How it's used | Example |
| --- | --- | --- |
| Topic types | 3 concept, 15 task, and 2 reference topics. Each topic answers one question and makes sense on its own. | [`buy-a-game.dita`](dita/steam/buy-a-game.dita) |
| Maps | One map for each guide builds its PDF. A fourth map combines the three guides into the website. | [`user-guides.ditamap`](dita/user-guides.ditamap) |
| Content reuse | Requirements that several tasks share, such as signing in to Steam, are written once and pulled in with `conref`. | [`reuse.dita`](dita/shared/reuse.dita) |
| Relationship tables | Links between related topics are kept in the maps, not in the topics. | [`steam-guide.ditamap`](dita/steam-guide.ditamap) |
| Semantic markup | Elements such as `uicontrol`, `menucascade`, `wintitle`, and `filepath` say what the text is, not how it looks. | [`add-a-source-while-writing.dita`](dita/word/add-a-source-while-writing.dita) |
| Metadata | Every topic has an audience and index entries. The PDFs use the entries to create an index. | [`draw-a-vector.dita`](dita/sketch/draw-a-vector.dita) |

## What happens when a topic changes

1. A [checker](https://github.com/ahmedamshan/technical-writing-skills/blob/main/skills/verified-feature-docs/scripts/check_dita.py) looks for structure and style problems, such as a missing short description or two actions in one step.
2. DITA Open Toolkit validates the topics and builds the website and the PDFs. The build stops if a topic is invalid, or if an image or reused text is missing.
3. If both pass on the `main` branch, GitHub Pages publishes the new version.

## Build the guides on your computer

You need Java 17 or later, and [DITA Open Toolkit](https://www.dita-ot.org/download) 4.4.2. On Windows, use Git Bash or WSL.

```bash
DITA=/path/to/dita-ot-4.4.2/bin/dita site/build.sh _site
```

Then open `_site/index.html`.

## About the content

These are portfolio samples by [Ahmed Amshan](https://github.com/ahmedamshan/technical-writer-ahmed/wiki). They're based on the Markdown guides in the portfolio wiki. The screenshots show the versions that were current when the guides were first written. For example, the Sketch screenshots show version 65.

Steam, Sketch, and Microsoft Word belong to their owners, who didn't sponsor or review these guides.
