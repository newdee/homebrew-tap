cask "unifyterm" do
  arch arm: "aarch64", intel: "x86_64"

  # The release's own disk images; scripts/bump-unifyterm.sh keeps the version
  # and the two sha256 in step with the latest release.
  version "0.27.0"
  sha256 arm:   "17f61fb4a15108d81248f37708153a041af6724a1fb45a788bc543e7f42a632d",
         intel: "2fc1fbdd356c6721a947876d3683dbc9f0f90908c929417255c594f978cfe8b9"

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
