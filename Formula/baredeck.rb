# Written by .github/workflows/baredeck.yml from the v0.4.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.0/baredeck-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "b04d21ad6e8deaa6d9322140813ee38f8844d18333aa6a658100f8eafe2495f1"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.0/baredeck-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "71ef80dcc8db85eafdb1bf0e3dde8fe4b9bea2c4e6c76daa5173975dd68cf2cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.0/baredeck-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "517996692e8368aef6b35b3e1e9dd34c845a4f80c5bbc449ced411f1c9d3b0b7"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.4.0/baredeck-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d84d00671e633b3dd1f26dc1a01d70960df1c91f8ded79d20322d85a173da751"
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
