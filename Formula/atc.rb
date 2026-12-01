class Atc < Formula
  desc "Air Traffic Control — agent orchestrator for AI coding agents"
  homepage "https://github.com/gitkb/atc-releases"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.0/atc-darwin-arm64.tar.gz"
      sha256 "b508a2f6d58fb96d3fc10a9c2bdbad63e98c3b2d43cc60308de50ca3484bc1ed"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.0/atc-darwin-x64.tar.gz"
      sha256 "d0b2b97ce7037749216775f8a4864c136016a7bd90fc32ddd3e2f30b7a060a98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.0/atc-linux-arm64.tar.gz"
      sha256 "1212da6f7129c465d6f23dce8067d3ebd492024df384dad9c81cdb0faf0a5970"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.0/atc-linux-x64.tar.gz"
      sha256 "2a21f2acbe676c37d0fe69667a9bd6b091e520f7952ae00df9bbaa7da6228359"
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
