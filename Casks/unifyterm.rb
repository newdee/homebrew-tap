cask "unifyterm" do
  arch arm: "aarch64", intel: "x86_64"

  # The release's own disk images; scripts/bump-unifyterm.sh keeps the version
  # and the two sha256 in step with the latest release.
  version "0.35.0"
  sha256 arm:   "6567f85c7f7da7f4dbc3b2a306d793a2dbf91c47813388b60aef8b4713372550",
         intel: "8a6b59fd88af3708930cd62051ad6f2028ec8e52a4e14adeec419854ed43de07"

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
