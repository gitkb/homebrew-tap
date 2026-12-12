# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-darwin-arm64.tar.gz"
      sha256 "39a359bdb5226cd7819981584a152457eb91dfeb4de6aea8e4af282ca90479b1"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "2ec873c49adb5a2702fcb4144a59caef1e27257027581d2e3c01fcbc7ad4258e"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "b7e1d50a94b64ba29dabd2a12a53277c61fbc470d01a11d7132ab43aa5c3ae10"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-darwin-x64.tar.gz"
      sha256 "d2b5bee02207e51d96ed5800497b45e10a8458796623a57a44f74f9e80c51d26"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "232e0a5fb574b86209090a53c00d3ff2c66f3ee7a689936c1d0b10e24aba11a2"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "beea8fc5adf7bd707fe9d186cdf11a6cd5bb89715fec47b616ffd171c53d1d49"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-linux-arm64.tar.gz"
      sha256 "74b1c47433713cdce871932b6e9c6267ff88ca3cb29ceead5478f3e0a458dd2c"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "13895207e5dd2fd996aef86821cc95514393da819453bbdbedd22568944b576f"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "245d7e5a1151ab3a663c43d7827d4ed2d95ec230a9d273adc36db54b1d942a20"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-linux-x64.tar.gz"
      sha256 "b4ec680360c30c20918f4b5d765da4633f2cb8fad7bfcb82c8d2e3039426cd21"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-code-linux-x64.tar.gz"
        sha256 "7a374e78f074d762bb3585a815cb838b12d8c30ca1e35b024527f64b312a242c"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.6.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "fcd0ac703c823e6a984c90e2683e8eecff7d4a046a91b7ffc0f285f7f26ee771"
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
