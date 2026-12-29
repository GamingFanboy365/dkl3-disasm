# Donkey Kong Land III wiki

Every subject has two articles:

- a **players' article** in [`casual/`](casual/), a normal game-wiki page without any code, and
- a **technical article** in [`technical/`](technical/), about how the same thing works in the ROM.

Start with [Donkey Kong Land III](casual/Donkey_Kong_Land_III.md) or, for the inner workings, the [ROM map](technical/ROM_Map.md).

## Using the articles in another wiki

[`mediawiki/`](mediawiki/) has every article in MediaWiki markup. Copy the text of a file into a new page with the same title as the article.
The pages use plain tables and categories, no templates, so they work on any MediaWiki site.

The pictures come from the game and are not part of this repository. To get them from your own ROM, under the file names the pages use:

```bash
make assets
```

```bash
python3 tools/build_wiki.py --pictures assets
```

They are then in `wiki/pictures/`, ready to upload.

## Changing an article

Edit the Markdown file in `casual/` or `technical/`, then run `make wiki`. It checks all links and writes `mediawiki/` and this page again.
