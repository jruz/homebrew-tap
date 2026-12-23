cask "agent-sessions" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.0.6"
  sha256 arm:          "f21b01817f8a27b2b1bfef0563c5dfd8f29940ad861a004e614a52840df67f4a",
         intel:        "d3302383c753e0cbd20c966723c1f85262974a3ab6489bc48b031fa2b37a7495",
         arm64_linux:  "c161206f236467e19f4ad231ddf73b60b19ad4fa0f730f46960fd2d56e682d1b",
         x86_64_linux: "b10cc08cf28fbebfb8b5ffc27275029677e0aec09509fc10177005eb3c48683b"

  url "https://github.com/jruz/agent-sessions/releases/download/v#{version}/agent-sessions-#{os}-#{arch}"
  name "agent-sessions"
  desc "Search and read local Pi, Claude Code, and Codex sessions"
  homepage "https://github.com/jruz/agent-sessions"

  container type: :naked

  binary "agent-sessions-#{os}-#{arch}", target: "agent-sessions"
end
