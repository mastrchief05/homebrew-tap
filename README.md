# homebrew-tap

Homebrew formulae for FreshFile tools.

```sh
brew tap mastrchief05/tap
brew install freshfile
```

(or in one line: `brew install mastrchief05/tap/freshfile`)

This installs the `freshfile` CLI together with everything it needs
(ExifTool, FFmpeg, ImageMagick, qpdf). Afterwards:

```sh
freshfile doctor            # verify the toolchain
freshfile clean photo.jpg   # writes fresh_photo.jpg next to the original
freshfile finder-install    # adds "Clean with FreshFile" to Finder's right-click menu
```

The formula is bumped automatically by the release workflow in
[mastrchief05/FreshFile](https://github.com/mastrchief05/FreshFile).
