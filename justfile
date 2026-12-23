mod git '.just/git.just'
mod just '.just/just.just'
mod nix '.just/nix.just'
mod ruby '.just/ruby.just'

default:
    just --list

setup:
    direnv allow
    just git::hooks-setup

check:
    just just::fmt-check
    just nix::check
    just nushell-lint
    just ruby::check

nushell-lint:
    nu --commands 'source scripts/cask-publish.nu'

[positional-arguments]
cask-publish CASK REPO VERSION:
    nu scripts/cask-publish.nu "$@"

fix:
    just just::fmt-fix
    just nix::fix
    just ruby::fix
