# Written by .github/workflows/baredeck.yml from the v0.5.1 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.1/baredeck-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "01c8270adebb3a9799525f175fb8293592086bb426016fced494ab75c0dea577"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.1/baredeck-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "b368e75036590cc3ba5ef9259bcafd2994d861168406ace7d3b794bafeb7b0a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.1/baredeck-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d6d907549e45e6895201afaec670857fe3c92a16dd597eb790d071a97d94d74"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.1/baredeck-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a366d03a96093512de0baa53ce802acf8122019b987cb753434c029eb2220d73"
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
