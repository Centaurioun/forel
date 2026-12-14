# Centaurioun Automation — Personal Edition

An independent, locally built macOS file-automation application based on the GPL-3.0-or-later source of [Forel 1.2.2](https://github.com/lab421/forel/tree/2af8a46cdd7245297605fd046f22eeecefe6d211). This is not the official Forel app or an official Forel Pro license. It is not affiliated with or endorsed by lab421.

## Local features

- Unlimited watched folders, rules and monthly file processing.
- Local OCR for images and scanned PDFs.
- Rule matching, background watching, manual runs and previews.
- File operations, custom scripts, Apple Shortcuts and media-library imports where supported by the original source.
- No license key, purchase screen, licensing network service or upstream automatic updates.

The underlying engine's original compatibility paths and safety checks are retained. The local edition always selects the full local feature set, without pretending to possess an upstream license. Platform permissions and consent for filesystem access, Photos, Automation and potentially destructive actions still apply.

## Build on a Mac

Requires macOS 14 or newer and an Apple Swift 6 toolchain (a current Xcode/Command Line Tools installation is recommended). The original UI uses SDK-dependent macOS appearance features.

```bash
git clone --branch personal-edition --single-branch https://github.com/Centaurioun/forel.git centaurioun-automation
cd centaurioun-automation
swift build
swift test
./build.sh package ad-hoc arm64 v1.0.0
open dist/release
```

For an Intel Mac, replace `arm64` with `x86_64`. For local debugging use `./build.sh dev`.

The local package uses ad-hoc signing unless a developer signing identity is explicitly requested. No paid Apple developer account is needed for this local build. Move the generated app to Applications before launching it. The generated application is `CentauriounAutomation.app` with bundle ID `com.centaurioun.automation`; its separate data directory is `~/Library/Application Support/com.centaurioun.automation/`. It does not import or overwrite the official Forel database. The original menu-bar logo assets have been removed.

Before enabling folder watching, use a disposable test folder and the application's preview feature. File automation rules can modify or delete real files. macOS security permission prompts are not license prompts and should not be bypassed.

## Verification status

The source changes have been committed on the separate `personal-edition` branch. Run the macOS build, tests and a local smoke test before relying on the application for important files. Do not treat a successful source edit as a successful macOS build.

## License and attribution

Based on Forel by Lab421. Original copyright and GPL terms are retained in [LICENSE](LICENSE), source headers and project history. This modified edition uses a distinct name, application identity and system-symbol artwork. See the upstream [TRADEMARKS.md](TRADEMARKS.md). GPL-covered source remains available in this repository. The separate Lab421Licensing package is not included in this edition.
