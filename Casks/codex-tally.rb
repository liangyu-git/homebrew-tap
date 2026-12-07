cask "codex-tally" do
  version "0.2.0"
  sha256 "74c7728546b1e1fca77d6aa94a8ee74c51e45293878360bd33d4a3cc97dfb6dd"

  url "https://github.com/liangyu-git/codex-tally/releases/download/v#{version}/Codex-Tally-macOS-arm64.dmg"
  name "Codex Tally"
  desc "Menu bar app for local Codex usage and API cost estimates"
  homepage "https://github.com/liangyu-git/codex-tally"

  livecheck do
    skip "Preview releases are updated manually"
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Codex Tally.app"

  uninstall quit: "org.codextally.app"

  zap trash: [
    "~/Library/Application Support/CodexTally",
    "~/Library/Preferences/org.codextally.app.plist",
  ]

  caveats <<~EOS
    This preview is not notarized by Apple.
    If macOS blocks opening, click Done, then go to System Settings >
    Privacy & Security and choose Open Anyway for Codex Tally.
    New preview versions may require approval again.
  EOS
end
