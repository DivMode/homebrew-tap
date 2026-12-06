# Written by .github/workflows/baredeck.yml from the v0.5.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.0/baredeck-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "b1b09103aa81f503924c58607c5f15585d82efe0943c8747a0257b66e5f0a74e"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.0/baredeck-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "297d79a255827d5e36e10ae85f4917a6b750b73bf75d50e11f9f2351c5049eb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.0/baredeck-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ee33991c657252590dadd0b488ef7c7206fc6326ad72c2296df310471006ffb"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.0/baredeck-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb3eef48bf675298cd006b79f82b51b68db63d5429c855edafb516622d21ccf3"
    end
  end

  # From v0.2.0 the macOS archives hold the app (BareDeck.app from
  # v0.2.1), and the command is the program inside it; earlier
  # archives and Linux hold the bare program. The app keeps the name
  # it has in the archive.
  def install
    app = Dir["*.app"].first
    if app
      prefix.install app
      bin.install_symlink prefix/app/"Contents/MacOS/baredeck"
    else
      bin.install "baredeck"
    end
  end

  def caveats
    app = opt_prefix.glob("*.app").first
    return unless app

    <<~EOS
      Spotlight and Launchpad do not list a linked app. To find
      BareDeck there, copy it, again after each upgrade:
        ditto "#{app}" ~/Applications/#{File.basename(app)}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baredeck --version")
  end
end
