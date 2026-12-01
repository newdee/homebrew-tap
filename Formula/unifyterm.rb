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
      url "https://github.com/newdee/unifyterm/releases/download/v0.14.1/unifyterm-v0.14.1-macos-aarch64.tar.gz"
      sha256 "209bddd0ab5795e2a36fc016180531cadee79d9376ab4c7388e81a820e76d220"
    end
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.14.1/unifyterm-v0.14.1-macos-x86_64.tar.gz"
      sha256 "e55953b070b6c683005ea1a7394a7ee7e1ecff6e0745ff35a9875568109e4601"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.14.1/unifyterm-v0.14.1-linux-x86_64.tar.gz"
      sha256 "9b1896e586444613a3fc1876f309753f5e5631a146fb15d29c3c6626e5d0c6d6"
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
