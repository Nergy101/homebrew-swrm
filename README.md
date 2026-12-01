# Nergy101/swrm — Homebrew tap for `swrm`

Tap for [swarmboard](https://github.com/Nergy101/swarmboard): the `swrm`
CLI-first kanban board that any number of agents (and humans) work on at the
same time. One board, the whole swarm. Docs: <https://nergy101.github.io/swarmboard/>.

## How do I install this formula?

```bash
brew tap Nergy101/swrm
brew install swrm
```

Or in a single step:

```bash
brew install Nergy101/swrm/swrm
```

## How do I upgrade?

```bash
brew upgrade swrm
```

(`swrm update` also self-updates a Homebrew install.)

## Formulas

| Formula | Description |
|---|---|
| `swrm` | CLI-first kanban board for agent swarms (`swarmboard`) |

## Maintaining this tap

Releases are cut from the main repo: `release.yml` publishes the sdist to
PyPI on push to `main`. For each release, update `Formula/swrm.rb`:

1. bump `version` / the `url` to the new sdist,
2. set `sha256` to the checksum of the sdist on the
   [PyPI files page](https://pypi.org/project/swarmboard/#files)
   (`curl -sL <sdist-url> | shasum -a 256`),
3. set a real `license` (mirrored in the main repo),
4. verify with `brew audit --strict swrm` and `brew install swrm && brew test swrm`,
5. commit and push — users pick it up with `brew upgrade swrm`.

Until the real `sha256` is filled in, the formula fails `brew install` on
purpose, so an unverified release can never ship silently.
