class Unifyterm < Formula
  desc "Terminal for Windows, macOS and Linux with the same Unix commands everywhere"
  homepage "https://github.com/newdee/unifyterm"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # The release's own builds; scripts/bump-unifyterm.sh keeps these three
  # in step with it (the version in each url and the sha256 after it).
  on_macos do
    on_arm do
      url "https://github.com/newdee/unifyterm/releases/download/v0.13.0/unifyterm-v0.13.0-macos-aarch64.tar.gz"
      sha256 "ff683f64f0a8134b400fcfa7c7ad0187e0b2c761ef49a1cbb0f35b8ad7a597fa"
    end
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.13.0/unifyterm-v0.13.0-macos-x86_64.tar.gz"
      sha256 "deaefff174953f1b5cecb30fa56a66a99e3d3602950611f34f3f1e1826e5e44d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.13.0/unifyterm-v0.13.0-linux-x86_64.tar.gz"
      sha256 "76502ba15abe29be2739556d1189525b88d741821a271de52367a5b52785777c"
    end
  end

  def install
    # The terminal and its commands: unifyterm finds ut beside itself.
    bin.install "unifyterm", "ut"
    doc.install "README.md", "THIRD-PARTY-NOTICES"
    prefix.install "UnifyTerm.app" if OS.mac?
  end

  def caveats
    s = <<~EOS
      Start it with `unifyterm`. ut (cat, grep, jq, ... on every system) is on your PATH too.
    EOS
    if OS.mac?
      s += <<~EOS
        On macOS the app comes as a cask, which puts it in /Applications and
        keeps its place in the Dock across upgrades (this formula's app moves
        to a new folder with each version). To move to it:
          brew uninstall unifyterm
          brew install --cask newdee/tap/unifyterm
      EOS
    end
    if OS.linux?
      s += <<~EOS
        The window needs Vulkan and xkbcommon from your system, for one on Debian or Ubuntu:
          sudo apt install mesa-vulkan-drivers libxkbcommon-x11-0
      EOS
    end
    s
  end

  test do
    assert_match "UnifyTerm #{version}", shell_output("#{bin}/unifyterm --version")
    assert_match "ut #{version}", shell_output("#{bin}/ut --version")
    assert_equal "hi\n", pipe_output("#{bin}/ut cat", "hi\n")
  end
end
