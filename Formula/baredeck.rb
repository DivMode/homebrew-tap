# Written by .github/workflows/baredeck.yml from the v0.7.16 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.16/baredeck-0.7.16-aarch64-apple-darwin.tar.gz"
      sha256 "ef5ffbbf7790702caba23e05e7ee38e7a201fc28457a1b70e91a1ca70871e002"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.16/baredeck-0.7.16-x86_64-apple-darwin.tar.gz"
      sha256 "4389fede2df696a4786f03ccfa69b4e0213b71c55a55183bf924678b7e3dcb6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.16/baredeck-0.7.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a73dc4f75ebd8fc8d47980a6e511cd635565bb207a5d764b12761a97c68b48a7"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.16/baredeck-0.7.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84afbc6de90f38db2c0e0bd358e31eef5e92a7178ff454266ea6c9d5d4907abb"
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
