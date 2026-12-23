use std/assert
use std/log

const RELEASE = '(?m)^  version "(?<version>[0-9]+\.[0-9]+\.[0-9]+)"\n  sha256 .+(?:\n +\w+: .+)*$'


def release-manifest [repo: string, version: string]: nothing -> record {
    let response = (^gh api $"repos/($repo)/contents/release.json?ref=v($version)"
        --header 'Accept: application/vnd.github.raw+json')
    let manifest = ($response | from json)
    assert equal $manifest.version $version
    $manifest
}


def platform-sha256 [platform: record]: nothing -> string {
    ($platform.hash
        | parse --regex '^sha256-(?<hash>[A-Za-z0-9+/]{43}=)$'
        | first
        | get hash
        | decode base64
        | encode hex --lower)
}


def checksums [manifest: record]: nothing -> string {
    if 'digest' in $manifest {
        let digest = ($manifest.digest
            | parse --regex '^sha256:(?<hash>[a-f0-9]{64})$'
            | first
            | get hash)
        return $'"($digest)"'
    }

    let platforms = $manifest.platforms
    [
        $'arm:          "(platform-sha256 $platforms.aarch64-darwin)"'
        $'intel:        "(platform-sha256 $platforms.x86_64-darwin)"'
        $'arm64_linux:  "(platform-sha256 $platforms.aarch64-linux)"'
        $'x86_64_linux: "(platform-sha256 $platforms.x86_64-linux)"'
    ] | str join ",\n         "
}


def main [cask: string, repo: string, version: string]: nothing -> nothing {
    let path = $"Casks/($cask).rb"
    let source = (open --raw $path)
    let current = ($source | parse --regex $RELEASE | first | get version)
    assert ($version =~ '^[0-9]+\.[0-9]+\.[0-9]+$')
    if ([$current $version] | sort --natural | last) == $current {
        log info $"($cask) is already at ($current), skipping ($version)"
        return
    }

    let manifest = (release-manifest $repo $version)
    let release = $'  version "($version)"(char newline)  sha256 (checksums $manifest)'
    ($source
        | str replace --regex $RELEASE $release
        | save --force $path)

    ^just check
    ^git commit --only --message $"[deps] ($cask): Update to ($version)" -- $path
    ^git push origin HEAD:refs/heads/main
}
