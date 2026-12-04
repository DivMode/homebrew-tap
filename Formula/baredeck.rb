# Written by .github/workflows/baredeck.yml from the v0.2.1 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.1/baredeck-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "56a7807415b6526ab2ea6e18294b4b9c86961cf5ba5aa94efc46edac0ac9808f"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.1/baredeck-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "a3ff39459adf295be211b040b2ce9d1a0d7ed9d5afd266e77866aba83dc1a6be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.1/baredeck-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a994ae886b2d457398c0471340f01c556c7dba4e2c7d83aba1b4fd189b1ae8fe"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.1/baredeck-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dc590c016dc21c36bfa74ae3ad4b9bcb0b72c347e68ad93aeaf1244bd5b5c8d"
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
