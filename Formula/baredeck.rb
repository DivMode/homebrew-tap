# Written by .github/workflows/baredeck.yml from the v0.5.2 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.2/baredeck-0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "b5b6d8fcdcdaac1db2b39a7a269e9042d77653562b1a519d59d85deb99a41315"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.2/baredeck-0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "91cc464ff1dd58d65c971582565e0091ccb9325d2c24f3e095143056beca66d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.2/baredeck-0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9aa0e3909ad1b98f7b76d7ca52b5d7fb26e8cc0ff2a6de1d0117cd5cebe36144"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.5.2/baredeck-0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a8fc8570b3844b8309828df27add249a30196f76ff5032d64270782bca1adcb"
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
