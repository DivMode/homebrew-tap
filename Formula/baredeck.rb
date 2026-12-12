# Written by .github/workflows/baredeck.yml from the v0.7.13 release; edit the workflow, not this file.
# On macOS BareDeck is the cask: brew install --cask divmode/tap/baredeck
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  # On macOS the formula is disabled, so an install from before the cask is
  # told where BareDeck went. It keeps the macOS archives because Homebrew
  # loads a formula for every system and refuses one without a url.
  on_macos do
    disable! date: "2026-12-06", because: "is a cask on macOS", replacement_cask: "divmode/tap/baredeck"

    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.13/baredeck-0.7.13-aarch64-apple-darwin.tar.gz"
      sha256 "bd5bddb1a5d7f2b92eef39487dfaa7bbdcc0676fa356f745b1b42763ba5c355a"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.13/baredeck-0.7.13-x86_64-apple-darwin.tar.gz"
      sha256 "a6f43bc54ce928e9941638d0bc7654f5dffb72f6c90303ef98098daf88e7752d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.13/baredeck-0.7.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0907bbaf57ec61b2d78ac22206d4e008495c584483036924e4cbe7342f1f558f"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.13/baredeck-0.7.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a51067850e3cef763ff81c97391f01f91c488d2e1aa073e40128ea8e28c847b1"
    end
  end

  def install
    bin.install "baredeck"
    # BareDeck's own plugins, which it installs into the plugins folder
    # when it opens. Archives from before BareDeck shipped them have none.
    pkgshare.install "plugins" if File.directory?("plugins")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baredeck --version")
  end
end
