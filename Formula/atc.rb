class Atc < Formula
  desc "Air Traffic Control — agent orchestrator for AI coding agents"
  homepage "https://github.com/gitkb/atc-releases"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.1/atc-darwin-arm64.tar.gz"
      sha256 "bd2f1743d278113d985bc96168f4dd6204e8ebcde392299be050904a934cab31"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.1/atc-darwin-x64.tar.gz"
      sha256 "7c50a8e9af16e36c7d8a990b5cc8395ddbd0a5e9cba5499fb240b8ead8f21c82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.1/atc-linux-arm64.tar.gz"
      sha256 "577abae4bb0bcc1a0cf6dad1e8b22e7c4db82e59e824a08a479e89691a447068"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.1/atc-linux-x64.tar.gz"
      sha256 "b38e151f899e1b241d26a00d82146410613316ae2f1601fcdc264224c6e11249"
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
