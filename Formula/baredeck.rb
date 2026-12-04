# Written by .github/workflows/baredeck.yml from the v0.2.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.0/baredeck-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "fe0fd1cf8bb0711629de9a07be4dbbd9118dfae03e326e46edd6f429074a64ac"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.0/baredeck-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "469ed173fd0ed5ec59d95fcf2f672e28bbb5add5611146d22dfe47d669bff041"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.0/baredeck-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41a54605c1a783313d137168fb0e9fe3d7ee822830ac6ce03f85d72c750df35e"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.2.0/baredeck-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfc6f73ac745d29bfbc74d6455258e15c19f7461c9ebbf933dc4f6895c018608"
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
