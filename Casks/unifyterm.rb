cask "unifyterm" do
  arch arm: "aarch64", intel: "x86_64"

  # The release's own disk images; scripts/bump-unifyterm.sh keeps the version
  # and the two sha256 in step with the latest release.
  version "0.20.2"
  sha256 arm:   "0bc8cd7693c20521557c7804eb0ea10e891f9c021f79e2122e62f647fb684297",
         intel: "d7e1fa9139327fc03cdb32f4a11a48a25ef133b9c9aab9b251274f9bc21f3fea"

  url "https://github.com/newdee/unifyterm/releases/download/v#{version}/unifyterm-#{version}-macos-#{arch}.dmg"
  name "UnifyTerm"
  desc "Terminal with the same Unix commands on every system"
  homepage "https://github.com/newdee/unifyterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  # In /Applications, where an upgrade puts the new one in its place: the Dock
  # keeps it. The terminal and its commands are on the PATH from inside the app.
  app "UnifyTerm.app"
  binary "#{appdir}/UnifyTerm.app/Contents/MacOS/unifyterm"
  binary "#{appdir}/UnifyTerm.app/Contents/MacOS/ut"

  # Only with --zap: the settings, history, mail and secrets kept here.
  zap trash: [
    "~/Library/Application Support/unifyterm",
    "~/Library/Saved Application State/io.github.newdee.unifyterm.savedState",
  ]
end
