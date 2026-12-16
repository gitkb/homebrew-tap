class Atc < Formula
  desc "Air Traffic Control — agent orchestrator for AI coding agents"
  homepage "https://github.com/gitkb/atc-releases"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.5/atc-darwin-arm64.tar.gz"
      sha256 "2269ba22d337e45e3a3c0bab5eaf7e7a71faded0f17ec4980988af931b1a7e94"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.5/atc-darwin-x64.tar.gz"
      sha256 "80c36900b33f36989c169944a2c0b7a58592a2ae536e43d8c3eb6e39702b7024"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.5/atc-linux-arm64.tar.gz"
      sha256 "1a3daba930cd5ff4dbd38ee6ed06a5b0006e53f975383218df2fbbbcb4d0af01"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.5/atc-linux-x64.tar.gz"
      sha256 "689ce76414cfb9ea5f7d74810efad0b737c5a3153ce53301868f39b46562b342"
    end
  end

  def install
    # The base formula must not pull in a macFUSE/libfuse-dependent helper.
    # Session-world filesystem backends are opt-in capabilities, not part of
    # the stock ATC installation.
    bin.install "atc"
    # Workflow sidecars ship beside atc so same-directory worker
    # resolution finds it without configuration.
    bin.install "atc-productionize"
    bin.install "atc-pr-review"
    bin.install "atc-pr-fix"
    # Workspace discovery for meta workspaces; a committed `.atc/config.toml`
    # from `atc init` names it.
    bin.install "atc-meta-workspace"
    # Keep the signed app bundle intact: its main executable is the process
    # macOS attributes Accessibility/Input Monitoring consent to, and its icon
    # brands the native permission surfaces. The CLI discovers it at prefix.
    prefix.install "ATC Hotkey.app" if OS.mac?
  end

  # Homebrew upgrades replace the versioned keg while a user LaunchAgent may
  # still be running the previous ATC executable. Reconcile only ATC-owned
  # state; the command is a no-op for users who have not enabled hotkeyd and
  # refuses foreign or ambiguous LaunchAgents.
  # A failed reconcile prints its error and leaves the install in place.
  # Homebrew 7 replaced `post_install` with `post_install_steps`; Homebrew 4
  # has only `post_install`. Use whichever this Homebrew has.
  if respond_to?(:post_install_steps)
    post_install_steps do
      on_macos do
        if_path_exists "atc", base: :opt_bin do
          run "atc", args: %w[shims overlay setup hotkeyd --reconcile --json], base: :opt_bin, must_succeed: false
        end
      end
    end
  else
    def post_install
      return if !OS.mac? || !(opt_bin/"atc").exist?

      system opt_bin/"atc", "shims", "overlay", "setup", "hotkeyd", "--reconcile", "--json"
    end
  end

  test do
    system bin/"atc", "--help"
  end
end
