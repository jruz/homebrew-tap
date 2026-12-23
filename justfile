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
    just ruby::check

fix:
    just just::fmt-fix
    just nix::fix
    just ruby::fix
