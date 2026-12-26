cask "agent-sessions" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.0.9"
  sha256 arm:          "8075a00482167915259147b7d1e23c7cb9e1f32a37e2ed320994aa5f81e81d2d",
         intel:        "65aa601fa360834c78500ea91bda8cd59fd4bdde172a56764b788660ea2d6cce",
         arm64_linux:  "122c0f21fe8bb0e57236c50171182e8516f4d2759517838533928f4440787ef5",
         x86_64_linux: "4c72aea9d89d1eecb43a1fd5acf5eaae3662e27a14446b4a7fcb72311e9ac132"

  url "https://github.com/jruz/agent-sessions/releases/download/v#{version}/agent-sessions-#{os}-#{arch}"
  name "agent-sessions"
  desc "Search and read local Pi, Claude Code, and Codex sessions"
  homepage "https://github.com/jruz/agent-sessions"

  container type: :naked

  binary "agent-sessions-#{os}-#{arch}", target: "agent-sessions"
end
