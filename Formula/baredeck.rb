# Written by .github/workflows/baredeck.yml from the v0.3.1 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.1/baredeck-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "5f8ac9143b564a5a7b24f72436d5c9be50f9a00047224dab31d87216db775d6f"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.1/baredeck-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "95a4c6e2190ac2ffae176dda4888c09a08acf3e55487aed5e7036116da21c15c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.1/baredeck-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ea0b9342a8ae22ef5fcff0d4d8ef6beeb0a7f7b4a14242ec3aeed89ec09faaa"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.1/baredeck-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20b7603f7eea746f24b7ed6639c906506bafcb9bce88e4792b260f024569c62d"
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
