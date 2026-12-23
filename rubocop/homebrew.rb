library = File.join(ENV.fetch("BREW_SOURCE"), "Library/Homebrew")
sorbet = Dir[File.join(library, "vendor/bundle/ruby/*/gems/sorbet-runtime-*/lib")]
$LOAD_PATH.unshift(library, *sorbet)

require "standalone/sorbet"
require "macos_version"
require "rubocops/rubocop-cask"
