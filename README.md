# liangyu-git Homebrew tap

Native macOS menu bar apps, distributed through versioned, SHA256-pinned casks.

| App | Purpose | Source |
| --- | --- | --- |
| **Claude Account Panel** | Claude Code accounts, quota, automatic switching and independent wakeups | [claude-account-panel](https://github.com/liangyu-git/claude-account-panel) |
| **Codex Tally** | Local Codex usage and API cost estimates | [codex-tally](https://github.com/liangyu-git/codex-tally) |

## Claude Account Panel

```sh
brew install --cask liangyu-git/tap/claude-account-panel
```

The fully qualified install adds this public tap and trusts only the named cask. No GitHub login is needed.
For manual inspection commands that report an untrusted cask, run `brew trust --cask liangyu-git/tap/claude-account-panel` and retry.

**Apple Silicon · macOS 14+.** Official Claude Code is required; Homebrew installs Python 3.13 automatically. No Xcode or source compilation is needed. Open **Claude Account Panel** from Applications.

The first-run guide offers existing profiles, routing rules, independent wakeups and optional terminal profile labels while preserving custom status lines. In Rules, enable ranked return, drag accounts into order 1, 2, 3…, then Save & apply. Each recovered higher rank is selected after fresh quota confirmation and the return cooldown.

The preview is ad hoc signed, without Apple notarization. If macOS blocks the first launch, use **System Settings → Privacy & Security → Open Anyway** for this app before using the app or its command line. The cask preserves Gatekeeper and quarantine.

```sh
brew upgrade --cask liangyu-git/tap/claude-account-panel
brew uninstall --cask claude-account-panel
```

Uninstall restores this app's owned Claude connection settings and stops its own background jobs. Login profiles, conversations and private restoration records are preserved. No `zap` stanza removes those records.

[English / 繁體中文 documentation](https://github.com/liangyu-git/claude-account-panel) · [Preview release](https://github.com/liangyu-git/claude-account-panel/releases/tag/v0.3.3)

## Codex Tally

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

This is the projects' own tap, separate from Homebrew's official cask repository. Casks pin the SHA-256 of the corresponding versioned release DMG.
