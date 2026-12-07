class Atc < Formula
  desc "Air Traffic Control — agent orchestrator for AI coding agents"
  homepage "https://github.com/gitkb/atc-releases"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.2/atc-darwin-arm64.tar.gz"
      sha256 "52013da719f7166c80bcc20e3babba7effce5bb78084f9f67b9fe48dcf3874b8"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.2/atc-darwin-x64.tar.gz"
      sha256 "7e4d4cecdf15a906221c4cefffe42278d3d4db616def1cf1289a1a54dbf8f895"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.2/atc-linux-arm64.tar.gz"
      sha256 "fd0f0b12589a904098a0c6bcd5b1e441e76bbc2496567d353232c0501ecdf058"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.2/atc-linux-x64.tar.gz"
      sha256 "ebf68c80f985e1ec9c84b59b730fb7e4602e31bad6aef9ad84c01e50c8160937"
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
