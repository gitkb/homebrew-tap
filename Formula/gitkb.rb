# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-darwin-arm64.tar.gz"
      sha256 "8c10a671aaa294aa7b81d58670d85ed9a18724f64f3eedc7ca4d46b2c62a3b1e"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "a11d948abc96b66eb6d0718e45a549241f5f93814cb5897fffe96988ec252444"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "6380aed52cae5876861836c2c6d906bb3c5aeec22bf0712c396250264413fdcd"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-darwin-x64.tar.gz"
      sha256 "54be3303b1d77ea083941df612faf78f07e07385f91604b259cc8922a1d21878"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "a84332e3373efbbf3be6e2559ca04873e0f6a80d8256c46480d50235174e17e4"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "5815e12786f1c36af5921c9edd9e0c267362fb6f9282d47fcccc2ba2e618312e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-linux-arm64.tar.gz"
      sha256 "1e1e70ce1f568f8686aa59032c8b3e4b5c9b64b8f7545568adc14e77bac13021"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "fe59afd43d00a6b2331124332a7ff9c1a521cd7c0058804787996163dffe27f9"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "4172bca2cc1bc24e0e7114180796529606ad656728478ce2b9adcb8649fe57c7"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-linux-x64.tar.gz"
      sha256 "9cad6fae89ffcfb3826f4278afc471b1f78afebb77815644125fb3d38dc4a5bc"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-code-linux-x64.tar.gz"
        sha256 "d0be2baa8d068362e5f20663f5ab2523cc9a26bab9bb3aa9d1488e333fb6b77d"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.9.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "8be62d0dd470a9f579d8b4f9701f61c17051d540183ecdf1f18c6b68a112ef03"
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
