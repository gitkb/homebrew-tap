# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-darwin-arm64.tar.gz"
      sha256 "b2c7d0f587fb9f7d9735e5480f3569fb5650d47d123b1eda72e3b52652713e82"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-code-darwin-arm64.tar.gz"
        sha256 "b175aa791b7cbb3c7f3387581f4ac2a46420dd7c637af2a73952ffe36ee9addd"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "a87bcc88f22d08a608654f456de4997b7d866595089afa25d7d1950dbba957e3"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-darwin-x64.tar.gz"
      sha256 "f3a78a79ffee8bfa1bf9b189f8d50085f90704e6fbcf5a58f9d9e43f651f42aa"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-code-darwin-x64.tar.gz"
        sha256 "451718073486e6e2732a674289417cbfa6b5021fbb4180c3fe388fb844dea1d6"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "bb980ac089744a7336c035553d5d5b90b0aa445c045c5059ce1f9e5a465b397f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-linux-arm64.tar.gz"
      sha256 "a49f8fea523b754f2a8a2eff77cb70be0317c664d9c6c25e4ca3c0db1b2910fa"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-code-linux-arm64.tar.gz"
        sha256 "57d0f9fda4b4a1cfdcd3082376eb26e6ef053e4f987b1d838fd3348f25ba8be4"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "246365c82c94d21ceadfb5b8c10fe39b57490b54c2bd2451e531e323674f3592"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-linux-x64.tar.gz"
      sha256 "2c70b174fd87c357bbec29bd064fcfef3fca79f7adb361ab333161c191c5fad3"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-code-linux-x64.tar.gz"
        sha256 "5967785eedc2fbd056932ebde2f6a140d0489c8024200724e0d62d7a7f84f690"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.1/gitkb-semantic-linux-x64.tar.gz"
        sha256 "f38426c3665dde7a2c7f14d9d91fe3e9036ee10c18ffbce3f5349c5f9dd4e70f"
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
