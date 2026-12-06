# Publishing Achan GTA to GitHub

The included script creates a **new** repository and pushes this local source tree. It will not overwrite an existing repository or force-push to an existing branch.

## Requirements on Windows

1. Install Git for Windows.
2. Install Rust with rustup. The project pins the toolchain in `rust-toolchain.toml`.
3. Install GitHub CLI (`gh`).
4. Sign in with the GitHub account `Amirfaraji86`:

   ```powershell
   gh auth login
   gh auth status
   ```

5. Set the Git commit author once, if it is not already configured:

   ```powershell
   git config --global user.name "Your Name"
   git config --global user.email "YOUR_GITHUB_NOREPLY_EMAIL"
   ```

## Create the repository

Extract the Achan GTA ZIP, open PowerShell in the extracted `Achan-GTA` folder, then run:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\publish-achan-gta.ps1
```

The default visibility is **private**. To create a public repository, make that choice explicitly:

```powershell
.\scripts\publish-achan-gta.ps1 -Visibility public
```

The script verifies the signed-in account, checks that `Amirfaraji86/Achan-GTA` does not already exist, runs `cargo xtask policy`, initializes a local `main` branch if needed, commits the source, and asks GitHub CLI to create and push the repository.

If the repository already exists, the script stops. Review the existing remote manually; do not run a force-push as a shortcut.

## First CI run

After the push, open the repository's **Actions** tab. The `Windows CI` workflow checks Rust formatting, the repository asset policy, and the workspace test suite. The initial baseline is not considered fully validated until that hosted run is green.

## License and source lineage

Achan GTA is a derivative of Darner and remains under GPL-3.0-or-later. Preserve `LICENSE`, `CREDITS.md`, all third-party notices, and `UPSTREAM_NOTICE.md`. Read the license before distributing binaries. The GitHub mirror and the upstream issue tracker are separate; see `UPSTREAM_NOTICE.md`.
