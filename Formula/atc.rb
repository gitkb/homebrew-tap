class Atc < Formula
  desc "Air Traffic Control — agent orchestrator for AI coding agents"
  homepage "https://github.com/gitkb/atc-releases"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.4/atc-darwin-arm64.tar.gz"
      sha256 "389a56284bbf87390e8d26d8bd6461f2c15da7108cb3136d0c8b358db08f9eae"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.4/atc-darwin-x64.tar.gz"
      sha256 "7c8a121f05b63006c9c86bec15137984fc5e40f174441ed3efffd2d5331fb301"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.4/atc-linux-arm64.tar.gz"
      sha256 "e1d5b1fd717b97fb478d25561f7989ba4180832b1f128f1bf4f83853ace3db9a"
    end
    on_intel do
      url "https://github.com/gitkb/atc-releases/releases/download/v0.3.4/atc-linux-x64.tar.gz"
      sha256 "a9820f9911debcbc61f12852599f0064393ab6621d012acb6cdc6a25362ac8b7"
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
