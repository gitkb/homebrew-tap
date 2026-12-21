# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-darwin-arm64.tar.gz"
      sha256 "5420738c9417d7b37d9af51fb40cbafe4734d0d2a8e01e014a45e314f3593d46"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "7b1ce58a756c126d378c0e723a97c2355957754eb526caa91b61150b4d3d59c3"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "014910dca7bc4715dd9c79ce0c4fd7c038cee42940f2b8ea2024b8f51e02fecf"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-darwin-x64.tar.gz"
      sha256 "325f6969fe377189e8a4cff143f1af151cb7ba29cdc0d8103846e6cd8544d948"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "f308d20e54c35cf858ff802fc7ada0b33a00b59292982bcd0cdbb35788cfeb92"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "75e31a998b515cfe6e3e35805761df08b484c623946e8b0a6e487e95409117aa"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-linux-arm64.tar.gz"
      sha256 "f5a6bb92f4038ed09796f5ae6b1c85e9956a4ad37a2dc1fe91fe0abf662fa2bd"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "785452bda50cb0a5762e8c98e7ec6eecd06cce476f883f8e1ce7790db7075843"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "fe579054edbfcdb8a9df192ccb718a66f4abf94a7b64d6439907b77f2854eff3"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-linux-x64.tar.gz"
      sha256 "84a0897e7376321fbf888c14b0c958b6eb0a9f427d2f0234986e34d80bf1ad4a"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-code-linux-x64.tar.gz"
        sha256 "50b654c76d51973261289622a8149aa582fa1d246e82092f8cdcd1fc22533ebd"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.8.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "ea4deee741d2e022ac801f390846036651b9ad6798e1616328f4e570cd32bab2"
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
