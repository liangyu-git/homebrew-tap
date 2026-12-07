# Codex Tally Homebrew tap

Install the native macOS menu bar app for local Codex usage:

```sh
brew tap liangyu-git/tap
brew trust --cask liangyu-git/tap/codex-tally
brew install --cask liangyu-git/tap/codex-tally
```

Homebrew 7 or newer requires the explicit cask trust step. On older Homebrew versions, omit `brew trust`.

**Apple Silicon · macOS 14 or later.** No Xcode, API key, or account sign-in is required. Open **Codex Tally** from Applications after installation; it lives in the menu bar.

This preview is ad hoc signed and is not notarized by Apple. If macOS says “Apple could not verify Codex Tally”, click **Done**, open **System Settings → Privacy & Security**, scroll to **Security**, and click **Open Anyway** for Codex Tally. Confirm opening. New preview versions may require approval again.

The cask does not disable Gatekeeper or remove quarantine. No paid Apple developer account is required to use or build the app.

```sh
brew upgrade --cask liangyu-git/tap/codex-tally
brew uninstall --cask codex-tally
```

Standard uninstall keeps the app's preferences and usage index. Add `--zap` to also remove those app-owned files. Codex's original logs are never removed.

[Application source, screenshots, and documentation](https://github.com/liangyu-git/codex-tally) · [Releases](https://github.com/liangyu-git/codex-tally/releases) · [Release and cask maintenance](https://github.com/liangyu-git/codex-tally/blob/main/docs/RELEASING.md)

This is the project's own tap, separate from Homebrew's official cask repository. Casks pin the SHA-256 of the corresponding versioned release DMG.
