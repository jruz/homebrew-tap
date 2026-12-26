cask "agent-sessions" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.0.10"
  sha256 arm:          "d618ee0861d23046fddbeb38045ff6981d34c6acbd9263bf3514e5bc49f49669",
         intel:        "3653b7a934152b5198602475fa1f3e05f8e2c71fd953216c9893a26321a61eab",
         arm64_linux:  "1d3814a031c3726f9ac985eb5dfd16304bec908d7da105cb0b084e997990e316",
         x86_64_linux: "4f79e8aea7ca0bd306202660a4945c30bbe374f65a8789b43bbbea5196001042"

  url "https://github.com/jruz/agent-sessions/releases/download/v#{version}/agent-sessions-#{os}-#{arch}"
  name "agent-sessions"
  desc "Search and read local Pi, Claude Code, and Codex sessions"
  homepage "https://github.com/jruz/agent-sessions"

  container type: :naked

  binary "agent-sessions-#{os}-#{arch}", target: "agent-sessions"
end
