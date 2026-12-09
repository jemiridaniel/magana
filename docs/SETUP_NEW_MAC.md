# Setting up a new Mac for Magana

How to move Magana development to a new Apple-silicon Mac (written 9 Dec 2026 for a move to an M4).
Versions are the ones in use on the old Mac on that date. CI's pins in `.github/workflows/ci.yml`
win if they differ.

This file names files and folders only. **Never paste a secret's contents into the repo, an
issue, a chat or a log.** Move secrets by AirDrop, an encrypted USB drive, or Migration Assistant,
never through email, GitHub or a cloud drive.

## 1. Tools

| Tool | Version on the old Mac | Install |
|---|---|---|
| macOS | 26.5.1 | — |
| Xcode | 26.4.1 (iOS 26.4 simulator runtime) | App Store, then `sudo xcodebuild -license accept` and `xcodebuild -runFirstLaunch` |
| Homebrew | 7.0.13 | https://brew.sh (on Apple silicon it lives in `/opt/homebrew`) |
| Flutter | 3.47.7 stable (Dart 3.13.5), same as CI | `git clone https://github.com/flutter/flutter.git -b 3.47.7 ~/development/flutter`. Scripts expect `~/development/flutter/bin` |
| CocoaPods | 1.16.2 | `brew install cocoapods` |
| Android Studio | current stable | `/Applications/Android Studio.app`. In its SDK Manager install platforms android-35, android-36 and android-36.1, build-tools 35.0.0, 36.0.0 and 36.1.0, NDK 27.1.12297006 and 28.2.13676358, cmdline-tools, platform-tools and CMake. SDK path: `~/Library/Android/sdk`. Then run `flutter doctor --android-licenses` |
| Java | Android Studio's bundled JDK for Gradle (optional: `brew install --cask temurin@17`) | — |
| Node | 22 (22.13.1), same major as CI | `brew install node@22` |
| Python | 3.11 for `backend/.venv` (CI uses 3.12, and both work). Don't use the system `python3` | `brew install python@3.11` |
| Tesseract | 5.5.3 (languages: eng, osd) | `brew install tesseract` |
| Poppler (PDF tools) | 26.07.0 | `brew install poppler` |
| gitleaks | 8.30.1, same as CI | `brew install gitleaks` |
| GitHub CLI | 2.86.0 | `brew install gh` |
| age (backup encryption) | 1.3.2 | `brew install age` |
| Tailscale | 1.104.7 | Mac App Store or https://tailscale.com/download |
| Google Chrome | current | Needed because Playwright runs the site tests with `channel: "chrome"` |
| Docker Desktop | 29.9.2 (optional, for building the server image locally) | `brew install --cask docker-desktop` |
| Others used now and then | jq, ocrmypdf, imagemagick, pandoc, watchman, yamllint, git-lfs | `brew install jq ocrmypdf imagemagick pandoc watchman yamllint git-lfs` |

Don't install the Homebrew `android-platform-tools` cask as well as the SDK's platform-tools.
Two `adb` copies confuse `flutter doctor` and device detection.

**Don't use the AWS CLI for Magana.** The AWS account is suspended. The old Mac's default AWS profile
belongs to another project.

## 2. Clone, set up and test

```bash
gh auth login                       # account jemiridaniel (owns the repo), via the browser
gh auth setup-git
mkdir -p ~/Desktop/"Personal Project" && cd ~/Desktop/"Personal Project"
gh repo clone jemiridaniel/magana && cd magana
git config user.name "Jemiri Daniel Taiwo"   # and your usual commit email
scripts/install-hooks.sh            # pre-commit secret scan with gitleaks

# Backend
cd backend
/opt/homebrew/bin/python3.11 -m venv .venv
.venv/bin/pip install -r requirements.txt
PATH=/opt/homebrew/bin:$PATH .venv/bin/python -m pytest -q
cd ..

# App
export PATH=~/development/flutter/bin:$PATH
cd app && flutter pub get && flutter analyze && flutter test
cd ios && pod install && cd ../..

# Website and portal
(cd website && npm ci && npm run build && npx playwright test)
(cd portal && npm ci && npm run build && npx playwright test)

# Or everything CI runs, in one go:
scripts/test-all.sh
```

These are optional, and only needed for the measurements that use them:
- `backend/.venv-paddle` (PaddleOCR, about 1.3 GB): build it from `requirements-paddle.txt`.
- `requirements-asr.txt`, `requirements-second-ocr.txt` and `requirements-trocr.txt`, each in its own venv.

## 3. Moving files and settings by hand

Copy each item to the **same path** on the new Mac. Scripts and docs expect these locations.
Keep permissions tight: `chmod 700 ~/.magana ~/.ssh`, and `chmod 600` on every file in them.

### Secrets in `~/.magana/`
- [ ] `~/.magana/server.env`: the server's settings (docs/INFRA.md)
- [ ] `~/.magana/local.env`: local development settings
- [ ] `~/.magana/app.env`: the server address and public app key baked into the APK, IPA and PWA
- [ ] `~/.magana/backup-age-key.txt`: the key that decrypts the daily backups. **Without it, the backups in magana-backups can't be restored.** Keep a second offline copy as well (docs/RESTORE.md).
- [ ] `~/.magana/portal-login.txt`: the portal login. `scripts/check_bundle_secrets.py` also reads it to make sure it never ships.
- [ ] `~/.magana/clinical_reviewers.md`
- [ ] `~/.magana/aws.env`: suspended AWS account. Move it only if you want to keep it.

### Android release signing
- [ ] **Upload keystore:** `~/.magana/magana-upload.jks`. **If you lose it, updates can't be signed with the same key.** Keep an offline backup too.
- [ ] **`~/.magana/key.properties`:** the store and key passwords, the alias, and `storeFile`, which points at the keystore above.
- [ ] **Repo link:** in the repo, `app/android/key.properties` is a symlink to that file and is git-ignored. Recreate it after cloning:
  `ln -s ~/.magana/key.properties app/android/key.properties`
  A release build without it stops with a message. Debug builds don't need it.

### SSH and the server
- [ ] `~/.ssh/magana_oracle.key` and `~/.ssh/magana_oracle.key.pub`: SSH key for the Oracle server
- [ ] The `Host magana-api` block in `~/.ssh/config` (HostName, User, IdentityFile, IdentitiesOnly). Copy that block only, not the whole file.
- [ ] The `magana-api` line from `~/.ssh/known_hosts`. Alternatively, accept the host key again on first connect, after checking its fingerprint matches.
- [ ] `~/.ssh/magana-london.pem`: old AWS Lightsail key. It's only needed if that server ever comes back.
- [ ] **Tailscale:** install it and sign in with the same account on the new Mac. The server is reached over the tailnet as `magana-api` (docs/INFRA.md, "SSH").
- [ ] **Check SSH:** run `ssh magana-api 'sudo magana-deploy --status'` (or just `ssh magana-api true`). Do this **before wiping the old Mac**. If port 22 is Tailscale-only (`scripts/server-ssh.sh --tailscale-only`), the new Mac can only reach the server through Tailscale. Recovery if locked out: Oracle's console connection (docs/RESTORE.md).
- [ ] Remove the old Mac from the tailnet once the new one works.

### Apple signing (iOS Ad Hoc and TestFlight)
- [ ] **Xcode account:** sign in to Xcode → Settings → Accounts with the Apple ID on team `7MB7UQXJB4`. `scripts/build_ios_adhoc.sh` fails with "No Accounts" without it.
- [ ] **Ad Hoc profile:** "iOS Team Ad Hoc Provisioning Profile: ng.magana.app" (expires 4 Apr 2027; it holds the registered tester iPhones). Signing is automatic (`app/ios/ExportOptions.plist`), so Xcode downloads it after sign-in. You can also copy the `.mobileprovision` files from `~/Library/Developer/Xcode/UserData/Provisioning Profiles/`.
- [ ] **Certificates:** the old Mac holds only "Apple Development" identities, and Xcode makes a new one for the new Mac. Distribution signing for the Ad Hoc export is cloud-managed through the account. Optional: export the Development identity as a `.p12` from Keychain Access.
- [ ] **Test it:** build once with `scripts/build_ios_adhoc.sh` and check that an .ipa is exported. You don't have to upload it.
- [ ] The new Mac doesn't need to be registered as a device. Tester iPhones stay on the profile.

### GitHub
- [ ] `gh auth login` for **jemiridaniel**, which owns `jemiridaniel/magana` and pushes. Optionally also log in **danieljemiri**, but keep jemiridaniel as the account that pushes. A push as danieljemiri is refused with 403.
- [ ] SSH keys for GitHub, if you use SSH remotes: `~/.ssh/id_ed25519_jemiridaniel` and `~/.ssh/id_ed25519_danieljemiri` (both with `.pub`), and their `Host github-…` blocks in `~/.ssh/config`. The magana repo itself uses HTTPS through `gh`.

### Private working folders (never in the repo)
Private photos, notes and the bank PDF are never committed, uploaded or sent. Move them by encrypted drive or AirDrop only.
- [ ] `~/magana-private-pages/` (about 24 MB): real test pages, the bank statement PDF, the handwriting and lesson-note test sets, `ocr_compare.jsonl`, quiz drafts
- [ ] `~/magana-recordings/` (about 218 MB): voice recordings, including the clinical prompts
- [ ] `~/magana-review-brydl/` (about 11 MB): Hausa review packs and returned reviews
- [ ] Optional: `~/magana-builds/` (old APK and IPA builds, 91 MB), `~/magana-tts-samples/`, `~/magana-email-samples/`, `~/magana-website-screens/`

### Local-only files inside the clone (git-ignored)
- [ ] `backend/.env`: local backend settings (no tests need it). Copy it, or rebuild it from `~/.magana/local.env`.
- [ ] `backend/data/`: the local dev database and WhatsApp test data. Throwaway: tests make their own data folders.
- Everything else that is ignored is rebuilt by the commands in section 2: `.venv`, `node_modules`, `.next`, `out`, `Pods`, `build`, `.dart_tool`, `local.properties` and the Gradle wrapper files.

### Optional comforts
- [ ] Claude Code memory for this project: `~/.claude/projects/-Users-danieljemiri-Desktop-Personal-Project-magana/memory/`. The folder name depends on the clone path, so keep the same path.
- [ ] Android emulator: create a fresh AVD (API 36.1, at least 4 cores and 4 GB) and install TalkBack on it.

## 4. Before wiping the old Mac
- [ ] `git status` is clean on the old Mac, and `git log --branches --not --remotes` and `git stash list` print nothing.
- [ ] On the new Mac:
  - all tests pass (section 2);
  - a push works;
  - `ssh magana-api` works over Tailscale;
  - an Ad Hoc .ipa builds;
  - a release APK builds with `scripts/build-apk.sh`.
- [ ] Decrypt one backup with `~/.magana/backup-age-key.txt` on the new Mac (docs/RESTORE.md) to prove the key came across intact.
- [ ] Second copies of the keystore and the backup age key exist somewhere offline.
