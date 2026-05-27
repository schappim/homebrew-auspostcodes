# homebrew-auspostcodes

Homebrew tap for [`australian-postcodes`](https://github.com/schappim/australian-postcodes) — a
CLI + library for looking up Australian postcodes, suburbs, and states.
The 16,511-row dataset is **baked into the binary** so the install has no
network, file-path, or runtime dependencies.

## Install

```sh
brew tap schappim/auspostcodes
brew install australian-postcodes
```

Or one-shot:

```sh
brew install schappim/auspostcodes/australian-postcodes
```

## Usage

```sh
australian-postcodes by-postcode 2000
australian-postcodes by-suburb --state NSW Sydney
australian-postcodes in-state ACT
australian-postcodes postcode-for Melbourne VIC      # -> 3000
```

`postcode-for` prints the bare postcode (exit 1 if no match); the other
subcommands print JSON.

## Supported platforms

- macOS arm64 (Apple Silicon)
- macOS amd64 (Intel)
- Linux amd64
- Linux arm64

## Updating

```sh
brew update && brew upgrade australian-postcodes
```

## Source / dataset

- Binary source + library packages (Ruby / npm / pip / Go): <https://github.com/schappim/australian-postcodes>
- Release tarballs: <https://github.com/schappim/australian-postcodes/releases>

## License

MIT.
