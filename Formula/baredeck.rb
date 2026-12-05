# Written by .github/workflows/baredeck.yml from the v0.4.1 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.1/baredeck-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "f5fb2bef4f5135d08d780195f59b83af05784d5fb707c22e65a9bd3a530ee87d"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.1/baredeck-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "967b5e67fcce68f00fac405cfaa76497daf0c77c463e42d6c50281bd57df173c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.1/baredeck-0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f5355a167a5f3261d71a400b0b541c1e0eea3ee8520a0bc50ff6b891b3a0990"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.1/baredeck-0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ff62306fff4067af3b8c2b28475ad6430e760bc05d0b3623e1b43d459b43007"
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
