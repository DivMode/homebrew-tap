# Written by .github/workflows/baredeck.yml from the v0.6.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.0/baredeck-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8623c91b3b611776e1205c8ff5a7edde888dd44e29ac720d0668e742f4a9dac"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.0/baredeck-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d57dc212e33f50babd8f60c8ffc1c42562ae4f82957d46fdc5fe743af025b2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.0/baredeck-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4cdc3f9347a3097eaa95515d59141763c7affdd074361704e15678c6a8f89e8"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.6.0/baredeck-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9571df0c7c7cab36819734587ca35910956260945e086c80903a83954b7cb60a"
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
