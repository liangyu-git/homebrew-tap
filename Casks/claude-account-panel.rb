cask "claude-account-panel" do
  version "0.2.1"
  sha256 "65e226af70bc62caeeb2cc7e7e1aba128c243e8b19c462cd5fe6eb556e8f4aa2"

  url "https://github.com/liangyu-git/claude-account-panel/releases/download/v#{version}/claude-account-panel-#{version}-macos-arm64.dmg"
  name "Claude Account Panel"
  desc "Menu bar control for Claude Code subscription profiles, usage and wakeups"
  homepage "https://github.com/liangyu-git/claude-account-panel"

  livecheck do
    skip "Preview releases are updated manually"
  end

  depends_on arch: :arm64
  depends_on formula: "python@3.13"
  depends_on macos: :sonoma

  app "Claude Account Panel.app"
  binary "#{appdir}/Claude Account Panel.app/Contents/Resources/claude-account"

  uninstall quit:   "io.github.liangyu-git.claude-account-panel",
            script: {
              executable: "#{HOMEBREW_PREFIX}/opt/python@3.13/bin/python3.13",
              args:       ["#{appdir}/Claude Account Panel.app/Contents/Resources/panelctl.py", "uninstall"],
              sudo:       false,
            }

  caveats <<~EOS
    This preview is ad hoc signed and is not Apple notarized.
    Use macOS Privacy & Security > Open Anyway if macOS blocks the first launch.
    Official Claude Code must be installed separately.
    Account profiles, conversations and private restoration records are preserved on uninstall.
  EOS
end
