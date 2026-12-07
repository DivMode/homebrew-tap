# Written by .github/workflows/baredeck.yml from the v0.6.2 release; edit the workflow, not this file.
cask "baredeck" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.2"
  sha256 arm:   "7eaeb397ff8410f8c72e3819edeefb018743b8e9565b7eeb83634304ac0f35c2",
         intel: "6c0bb6f5bdb1145049e53f7273d5f2b1cf2c0fb650db487f2d59103ed6e4bc20"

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
