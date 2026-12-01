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
      url "https://github.com/newdee/unifyterm/releases/download/v0.18.0/unifyterm-v0.18.0-macos-aarch64.tar.gz"
      sha256 "84461ed8716a88d041a06b9db5c2049deb5edda6c05f3eca50474b115085c85d"
    end
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.18.0/unifyterm-v0.18.0-macos-x86_64.tar.gz"
      sha256 "94db1798e74b6f3387cb285d05b6df21778c1f0a9f6d82dd788319e3a059742e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/newdee/unifyterm/releases/download/v0.18.0/unifyterm-v0.18.0-linux-x86_64.tar.gz"
      sha256 "9afe55345e468580194b41a784efd994bb9f7288d2590f2d96f07c7a37c18933"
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
