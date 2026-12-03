# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-darwin-arm64.tar.gz"
      sha256 "aec578ba495b15fbf9664499a907cdd76abb2ec0a3315db45325a87f5c731249"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "9957087d5950ea0ef95e1ba52ef92930791c3a099bec09e9c772439154a9bfe5"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "bc7543e8deb44032a2bded99fdb61f233e0ec2fdd816ecb4e79954dd4408aa22"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-darwin-x64.tar.gz"
      sha256 "6849d290e1db0213bd51e26c7243528ff3cc0ec1e57351412211df36656e4a72"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "33e8e7b18bef557d715b6688447bc3ceb6729201fd19b2df185e8f1ad15431cc"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "d89b967e094a037f1ee3acb9060d636803841d3b3618692353974bb3546c4c02"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-linux-arm64.tar.gz"
      sha256 "e7b32a6dbd5d807de5c20a82b89e357402ce5f09873b636f81c5a3d1cbfadc9c"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "6c57b47eea6d9e1597e79f14dcdec074c1c242127bcfe6db284127bb68939f80"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "46f3cfd658f3cd890318d932788a9e27d27cc2e114111013882698d012947772"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-linux-x64.tar.gz"
      sha256 "54c7166e290909f448bba87f4865a5b82c6d3c53c8ecc996d65aefb36f29f5b2"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-code-linux-x64.tar.gz"
        sha256 "9d9d6e02688d35fa64a344dbec2edc54740313cda3429597007797b5316402fb"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.2.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "c403856c9f20b5e475b1f53afc73891c2b05071068461274040cad2b53551ec1"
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
