# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-darwin-arm64.tar.gz"
      sha256 "e1ccb450cbca2334447e8c769f879cf78e39edf097a54958a3166d79f561f9cd"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-code-darwin-arm64.tar.gz"
        sha256 "ae725643ef5b3a7b9fed0a054d338ebb10945f13884cf00be30e85d9171eb9e1"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "6e7ea30d8f4dcba282c303a35bfc602260383c39262f5d0b142ff81a053e90a7"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-darwin-x64.tar.gz"
      sha256 "4c1f263d8219e920969dbcfc508c743afe69c8c5096f38f5af43a48c01a496a3"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-code-darwin-x64.tar.gz"
        sha256 "97fc8f1926815dad550734792099106e729614d80e3b734a5df2d0a15fd10464"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "2a2e1a4f7ebdca6a1432ba4db669ca43a3f755d581918a4ee2127f0b75a56760"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-linux-arm64.tar.gz"
      sha256 "f40c32d49325f849f4b7790dc3842e80ee4ee48caf31313239e1e4de3e7de30f"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-code-linux-arm64.tar.gz"
        sha256 "6c101722b2c89790775d25ec54404e6f6e5592ce378b32a9b8e3b8d682dfd3c2"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "835e3e9aca453c9d77064feec0f33345877c269e072213326a120f41c5b816a0"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-linux-x64.tar.gz"
      sha256 "246d7e8966fcd7fea95075b7de5205806fdd755b96ab679fec9c31525c2da69e"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-code-linux-x64.tar.gz"
        sha256 "ee33103d9747060ee7d9ddc883827b5d878320cfdfe8b82562f319f6e13f593f"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.1/gitkb-semantic-linux-x64.tar.gz"
        sha256 "2ffaf38d0d8933427101f607a3ead4eb1f3618db9a8706d012fef9b6b1543a38"
      end
    end
  end

  def install
    bin.install "git-kb"
    %w[git-kb-code git-kb-semantic].each do |name|
      resource(name).stage { bin.install name }
    end
  end

  test do
    system "#{bin}/git-kb", "--version"
    system "#{bin}/git-kb-code", "--version"
    system "#{bin}/git-kb-semantic", "--version"
  end
end
