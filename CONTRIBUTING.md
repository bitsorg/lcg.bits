# Contributing to lcg.bits

- Before you start, open an issue at <https://github.com/bitsorg/lcg.bits/issues> that describes the problem you are trying to solve.
- Branch from `dev` and open a pull request against `dev` that references the issue (for example `Fixes #12`).
- Build what you changed before asking for a review: `--set lcg_branch=<your branch>` builds with this repository at your branch (see the README).
- One change per pull request.

## Branches

| Branch | What it is |
|---|---|
| `dev` | Development. Pull requests are made against it. |
| `main` | What the default builds follow. It is moved forward to `dev` at release time; nothing is committed to it directly. |
| `LCG_…` | The releases. They take fixes only: say in the issue which release needs the fix. |

## Releases

1. At release time `main` is moved forward to `dev` with `git merge --ff-only dev`, and the release branch `LCG_110` is cut from `main`.
2. Release-only fixes land on the branch. What is built and published from it is tagged `LCG_110a`, the next round `LCG_110b`, and so on. A tag goes on the release branch, never on `main`, which picks up unrelated work.
3. Release fixes are merged back into `main`, and `main` into `dev`; they are never cherry-picked. The merge keeps the ancestry honest, and without it the next `dev` to `main` stops being a fast-forward.

`LCG_NNN` names only a branch and `LCG_NNNx` only a tag. A name that is both is resolved to the branch in some places and the tag in others, so a build can take the tagged commit while hashing the branch tip. A release branch is cut from `main`, never from another release branch. `LCG_108c`, `LCG_110b` and `LCG_110c` predate this, and `LCG_110b` is both a branch and a tag.

## Feature branches

- Name: `<issue number>-<short-description>`, lower case with hyphens and no slash, for example `12-yoda-hdf5-link`. Not `main`, `dev` or a name starting with `LCG_`.
- A branch is deleted when its pull request is merged.
- A pull request is squashed into one commit on `dev`, whose message says why and names the issue. Commits that are deliberate steps, each working on its own, are kept instead (rebase and merge). There are no merge commits on `dev`.

## Who may push

- Contributors change `dev` by pull request; a maintainer reviews and merges it.
- The maintainers may push to `dev` directly; the commit message then names the issue (`#12`). The nightly builds of `dev` are the check before `main`.
- Only maintainers move `main` forward to `dev`, cut release branches and make tags. A tag is never moved.
- Nobody force-pushes or deletes `dev`, `main`, a release branch or a tag.

The maintainers of this repository are the LCG maintainers: a change here reaches every group. What is on `dev` or a release branch is built by the nightlies on the shared build hosts, so a branch from a fork is built there only after a maintainer has looked at it.

The same rules hold for bits itself: see its [CONTRIBUTING](https://github.com/bitsorg/bits/blob/main/CONTRIBUTING.md).
