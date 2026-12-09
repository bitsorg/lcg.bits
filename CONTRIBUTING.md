# Contributing to lcg.bits

- Before you start, open an issue at <https://github.com/bitsorg/lcg.bits/issues> that describes the problem you are trying to solve.
- Branch from `dev` and open a pull request against `dev` that references the issue (for example `Fixes #12`).
- Build what you changed before asking for a review: `--set lcg_branch=<your branch>` builds with this repository at your branch (see the README).
- One change per pull request.

## Branches

| Branch | What it is |
|---|---|
| `dev` | Development. Pull requests are made against it. |
| `main` | The latest working version. It is moved forward to `dev` once the nightly builds of `dev` pass; nothing is committed to it directly. |
| `LCG_…` | The releases. They take fixes only: say in the issue which release needs the fix. |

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
