# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-darwin-arm64.tar.gz"
      sha256 "c3557d0317a38356108255cd65a1ce2b090004073adf8edbaeb906b6f166fe20"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "92a9b32da8daccb737aaa8b18ae60b3702d8b6e40f739c1c3df1c362eb5627a0"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "c5ee9f7c585863e7fcfcbcd79396c8330f57e065be74d2b97c1fea85d24f848d"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-darwin-x64.tar.gz"
      sha256 "d60e78b29f907b2f3b73532aad9dad80cde0abc8499f1415a496c330c7d6ea6a"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "e34cbba4ba6e54a2b6ac5f3c81063af80a4423886c2f49a911dec2430aea31cc"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "1dae91b1a70b1599a6aafdc4f16bfbdd51338823a3a8c069ec2be9dfcf02e9e6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-linux-arm64.tar.gz"
      sha256 "c218a4d8e03c37ad46293e0d2c21a1f1bd94074fc41e2d7a856c27ba7d26ee5b"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "7de3876ba827e371ed1cf69d81b3fd62ccdc2eaea4cf1dd555c3963ee4d20403"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "acae103ca3a85b4d12ef4b90a9042e7d4f8f54c51b50a8b84cae864a1e9e4038"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-linux-x64.tar.gz"
      sha256 "8e0f156462446060cc76bb7de6722316e5378b5b56651aa38e9f695874128e13"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-code-linux-x64.tar.gz"
        sha256 "faa9436a8ff5c824f82c6260597ecab5394b4758fb5baa531c4c3320790321d9"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.11.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "b45f7066b3f3321d6874e411f2cc489cda83a692f0666f95e0f69c07db984e2f"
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
