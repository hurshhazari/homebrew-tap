# Homebrew tap

[Homebrew](https://brew.sh) formula for [Pawmenade](https://github.com/hurshhazari/Pawmenade), a pixel-art dog or cat that lives on top of your Mac's Dock.

## Install

```bash
brew install hurshhazari/tap/pawmenade
open "$(brew --prefix pawmenade)/Pawmenade.app"
```

Homebrew builds the app on your Mac, so it needs Apple's Command Line Tools. It refuses to build if you have an Xcode that is too old for your macOS. Pawmenade needs macOS 12 or later.

## Update

```bash
brew upgrade pawmenade
```

Then quit Pawmenade from the pet's face in the menu bar and open it again.

## Remove

Turn off **Open at login** in Pawmenade's settings, quit the app and run:

```bash
brew uninstall pawmenade
```

Your settings stay on the Mac. To delete them too, run `defaults delete io.github.hurshhazari.pawmenade`.

## Help

Report problems with the app or the install in [Pawmenade's issues](https://github.com/hurshhazari/Pawmenade/issues).

## Updating the formula

After publishing a Pawmenade release, change `url` and `sha256` in `Formula/pawmenade.rb` to the lines that `bash build.sh release` printed. GitHub then checks the formula, installs it and runs its test.

## License

The files in this repository are under the [MIT license](LICENSE). Pawmenade has its own terms: its code is under the MIT license, and its pet art is [all rights reserved](https://github.com/hurshhazari/Pawmenade/blob/master/LICENSE-ART.md).
