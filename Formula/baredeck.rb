# Written by .github/workflows/baredeck.yml from the v0.7.14 release; edit the workflow, not this file.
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
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.14/baredeck-0.7.14-aarch64-apple-darwin.tar.gz"
      sha256 "082b587c653bf2706a4ff333ac2c10fd555eeb0fb0fdd650cc0e9d3f10eebf48"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.14/baredeck-0.7.14-x86_64-apple-darwin.tar.gz"
      sha256 "140c291fc6da179d8394fd319217078069f23a33cba9099c699d34421f6a4bde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.14/baredeck-0.7.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb894cf1f3bb767b688de48619b4606e3bceb0a44772d51a33755a307dc2d355"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.7.14/baredeck-0.7.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad9aec91e5c001d7d733895c368306c8f70ac75f450a345883d5b39c9770ab9f"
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
