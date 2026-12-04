# Written by .github/workflows/baredeck.yml from the v0.3.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.0/baredeck-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d778066ad7feff265bbdcc103535841a6b244e63f8fbc06475c80c8306139a0d"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.0/baredeck-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "b73efeca270b854a76a5b949c263fb3b78eb4c0a0c001aa3694a52d71c3bf699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.0/baredeck-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d54aa4d44d67eff73571ab423a9d436377c0094bc589395a459317aa1d18c52"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.3.0/baredeck-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ea062593c4c2e21a2b48e1c7fdb62595b0f40add8a2c378a4232722cbe1c976"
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
