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
      url "https://github.com/newdee/unifyterm/releases/download/v0.26.1/unifyterm-v0.26.1-macos-aarch64.tar.gz"
      sha256 "f0006eb510b1aecd590cf6533b085cf075c38580daf8cc0a2dcf1666dc2f1a73"
    end
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.26.1/unifyterm-v0.26.1-macos-x86_64.tar.gz"
      sha256 "2570389187c66a334c4039b4918e986ed0f9610ea725a79c87a5cd04da6f6a60"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.26.1/unifyterm-v0.26.1-linux-x86_64.tar.gz"
      sha256 "056024a9527ccd0b6be160b8b4e5a4502c2619360d2c871de33d3e107368aa4f"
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
