# Written by .github/workflows/baredeck.yml from the v0.1.0 release; edit the workflow, not this file.
class Baredeck < Formula
  desc "Live T3 Code state on a Stream Deck MK.2"
  homepage "https://github.com/DivMode/baredeck"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.1.0/baredeck-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "70efcf4a1cf411235dbb14a1cf38cc919704afb60851dfa0afe48767e61b6be5"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.1.0/baredeck-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b10edb1d0f24cc8c394008fbb5c30bb3f1f7a514074a23295a90ee1a25b7bf86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DivMode/baredeck/releases/download/v0.1.0/baredeck-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d83a4f06f31693d1b644b8e1674292df77869e97a4f3c248812dc185aa00179"
    end
    on_intel do
      url "https://github.com/DivMode/baredeck/releases/download/v0.1.0/baredeck-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6341f23a5986ff541fe83e8e1fec8fe87d3e66c50c54799052d4a98a3c43cf6"
    end
  end

  # From v0.2.0 the macOS archives hold baredeck.app, and the command
  # is the program inside it; earlier archives and Linux hold the
  # bare program.
  def install
    if File.directory?("baredeck.app")
      prefix.install "baredeck.app"
      bin.install_symlink prefix/"baredeck.app/Contents/MacOS/baredeck"
    else
      bin.install "baredeck"
    end
  end

  def caveats
    return unless (opt_prefix/"baredeck.app").exist?

    <<~EOS
      Spotlight and Launchpad do not list a linked app. To find
      baredeck there, copy it, again after each upgrade:
        ditto "#{opt_prefix}/baredeck.app" ~/Applications/baredeck.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baredeck --version")
  end
end
