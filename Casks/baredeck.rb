# Written by .github/workflows/baredeck.yml from the v0.7.18 release; edit the workflow, not this file.
cask "baredeck" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.7.18"
  sha256 arm:   "ae7a9231e7cbb6b711914de901ad37c299b03bdcedb82a403f0f0ec2740184ce",
         intel: "d791c6b82c3fb853018edbb6e0a0e715a7c84ee5fd410f07fa607fc934693123"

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
