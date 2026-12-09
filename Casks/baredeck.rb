# Written by .github/workflows/baredeck.yml from the v0.7.5 release; edit the workflow, not this file.
cask "baredeck" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.7.5"
  sha256 arm:   "57eba6a0bc18ddacf6819c19a8e891b04cf50829f0b693964d6076b4ef5460e4",
         intel: "04426845aecd405885e0ee607fa5fa98ce137197e24f45078d386340bbb65243"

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
