cask "app-launcher" do
  version "0.1.0"
  sha256 "e867ead0b1ad4370613e95465a86645ced0e0ba6fb483b7aff8999566b239f78"

  url "https://github.com/jruz/mac-app-launcher/releases/download/v#{version}/App-Launcher-#{version}.zip"
  name "App Launcher"
  desc "Search and launch apps from a glass panel"
  homepage "https://github.com/jruz/mac-app-launcher"

  depends_on macos: :tahoe

  app "App Launcher.app"

  uninstall quit: "io.jruz.AppLauncher"

  zap trash: "~/Library/Containers/io.jruz.AppLauncher"
end
