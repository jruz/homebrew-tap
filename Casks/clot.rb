cask "clot" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "0.3.0"
  sha256 arm:          "91ec9bde09269d10a7ce723f6e463c96c39b887856353f4634135fe10ef57539",
         intel:        "672fcb187ad81f15f181b8d40655e548403fa1e38df561c6ab8647c1e908a350",
         arm64_linux:  "20c36f13bdc0a69565edfb04293135a6a266cd5df5d668657e258c45a517b83f",
         x86_64_linux: "b0c6ec721b443070bea57dfa8460a4729b042c96050bcab77465802a5c0981ba"

  url "https://github.com/jruz/clot/releases/download/v#{version}/clot-#{os}-#{arch}"
  name "Clot"
  desc "Typed shell scripting language and task runner"
  homepage "https://github.com/jruz/clot"

  container type: :naked

  binary "clot-#{os}-#{arch}", target: "clot"
end
