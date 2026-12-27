cask "agent-sessions" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.0.11"
  sha256 arm:          "caa3765a97d77c93572f30ead77360fe6f8b3161010a8f09ce1f3e99ddc8319a",
         intel:        "c8a5008f7e00a67abb0bb924d65d228b61e41331df72fcd32bc768b42d458579",
         arm64_linux:  "88591feea791b0684f13eb9af359c17391ffb00840b6898490077460437e457f",
         x86_64_linux: "71b2dd8594621b41d418128141423093b987adc649c0e0c075d0882207af48e6"

  url "https://github.com/jruz/agent-sessions/releases/download/v#{version}/agent-sessions-#{os}-#{arch}"
  name "agent-sessions"
  desc "Search and read local Pi, Claude Code, and Codex sessions"
  homepage "https://github.com/jruz/agent-sessions"

  container type: :naked

  binary "agent-sessions-#{os}-#{arch}", target: "agent-sessions"
end
