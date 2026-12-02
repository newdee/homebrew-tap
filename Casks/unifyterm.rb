cask "unifyterm" do
  arch arm: "aarch64", intel: "x86_64"

  # The release's own disk images; scripts/bump-unifyterm.sh keeps the version
  # and the two sha256 in step with the latest release.
  version "0.21.0"
  sha256 arm:   "27fbcb3244371955f3c6972a039f49385ea2da099fa66cd178989dfa5c5e2b18",
         intel: "3511a3b4de8d714baa684d86c9359279ff3513fc2d2c2d4d5ed732d0c7108dff"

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
