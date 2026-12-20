# Written by .github/workflows/baredeck.yml from the v0.7.22 release; edit the workflow, not this file.
cask "baredeck" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.7.22"
  sha256 arm:   "9d992244a7ed20588c6a1929e39937ad2191584ef4a6fa2e09ad181678fa8aed",
         intel: "2f5fd3f5c3e86e8ca1f8f22209b8218739e8bbacb86a6b6ea9faef333f600672"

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
