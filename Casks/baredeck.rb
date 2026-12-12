# Written by .github/workflows/baredeck.yml from the v0.7.14 release; edit the workflow, not this file.
cask "baredeck" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.7.14"
  sha256 arm:   "082b587c653bf2706a4ff333ac2c10fd555eeb0fb0fdd650cc0e9d3f10eebf48",
         intel: "140c291fc6da179d8394fd319217078069f23a33cba9099c699d34421f6a4bde"

  url "https://github.com/DivMode/baredeck/releases/download/v#{version}/baredeck-#{version}-#{arch}-apple-darwin.tar.gz"
  name "BareDeck"
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"

  depends_on :macos

  # The archive holds one folder, baredeck-<version>-<target>, with the app in it.
  app "baredeck-#{version}-#{arch}-apple-darwin/BareDeck.app"
  binary "#{appdir}/BareDeck.app/Contents/MacOS/baredeck"

  # An upgrade quits the running BareDeck and opens the new one.
  uninstall quit: "io.github.divmode.baredeck"

  # The login item BareDeck writes when "Start when I log in" is on.
  # Only zap removes it: the uninstall that runs during an upgrade
  # must leave it, and BareDeck rewrites it for the app it runs as.
  zap launchctl: "io.github.divmode.baredeck"
end
