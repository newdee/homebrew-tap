cask "unifyterm" do
  arch arm: "aarch64", intel: "x86_64"

  # The release's own disk images; scripts/bump-unifyterm.sh keeps the version
  # and the two sha256 in step with the latest release.
  version "0.20.1"
  sha256 arm:   "c47c981fa19db527391a699fd6d33b362f1475054beb91dc9861e7dbf1d7f580",
         intel: "5f3ac01d3833e9fa1995744e37808dea1f6878cc0dad2df7f6e1099532846eb5"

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
