cask "agent-sessions" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.0.8"
  sha256 arm:          "16618cc868a29e1617a15e0d4ad76740a86f049d7322c3f0ae120e356918712d",
         intel:        "6a8c44553a1d9a2d46fceb7a8fe4e9c7e8b723bb08909be0f1a16b92d5160e6c",
         arm64_linux:  "695e8bb39b3ba9b6c9b47cec8aef44e5762fadb9a20e082685e7f4cbdd780c34",
         x86_64_linux: "e147c558a4cede180184f19970b896dfb00174e24915ff3167581884844b18f6"

  url "https://github.com/jruz/agent-sessions/releases/download/v#{version}/agent-sessions-#{os}-#{arch}"
  name "agent-sessions"
  desc "Search and read local Pi, Claude Code, and Codex sessions"
  homepage "https://github.com/jruz/agent-sessions"

  container type: :naked

  binary "agent-sessions-#{os}-#{arch}", target: "agent-sessions"
end
