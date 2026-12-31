# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-darwin-arm64.tar.gz"
      sha256 "0c1e95d5bb6fd3d9464f3e909142f0ee8d833a2aac5f4b672298ee9289a7c881"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "a8e88dfac603e1b6e1152945f36f284e7e063390409580e8459ce61bff24ab00"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "cb5f23687b79e0998575f6ec4d6976f4e5b7af176cb457103314b8ca0f5dbb11"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-darwin-x64.tar.gz"
      sha256 "2c4f83c894cab2d04c54efe552ddc133906dd6bfe9a56bb670420e672847203b"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "9abe55045783c90438a5c75c4bb966308b372a2cf741bd06bc41a412aee43c9b"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "291dab6978f85eae64a572d69f096b74bc91946cf7f34e2f4ba5cf1ab5edf551"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-linux-arm64.tar.gz"
      sha256 "07930d50a86ecf95da1bb7f7596ee451484b977a8cdbe023822b0eb7dbe6f7d3"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "e387da4a984ccc62b08e591cb6f1df5370896a49247541c8af067aa3b2a30351"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "79fe86dd6d2a06771c0f111be238820e2e2b5646266d972de241d2dd77d1c1f5"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-linux-x64.tar.gz"
      sha256 "34ed810dfb74ca4d3c5856ed05a5931bd7c819d9c323029f4c7d58e56b301a9c"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-code-linux-x64.tar.gz"
        sha256 "ac66e2b04180327a5efb74febe5623b41e1d792e1df4aa37ebb46e8ea22d9588"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.10.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "02a6b2174a1ff3b76701ee81a4a96c8859b6b7df08c47e112dea6efbc8021eb4"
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
