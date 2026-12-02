# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-darwin-arm64.tar.gz"
      sha256 "9503fd41ac9518d94a0b3137b351c76296fd8b5b57d1bb6a7dae23d306a46f77"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "c90b6712c038cfa5a2d4ae467b185196b990495e3b23968f6aaa40f41c2e013c"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "d3639aa7eb35b91bca48f9f3f650ee91d38bd837571288b2c21c09ccee2f2d26"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-darwin-x64.tar.gz"
      sha256 "dc3665a8bd30caa2bb195f2cb9f16bccfecb180ec218429891fdfb64e51724c5"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "70ca4dbf668facb5a106c59049b60ac3444c3842eedac348e38b472fc199556e"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "9f4e87395c9f4709839b9223e5e9f71c2e7707b52bfa6e7e9cd4bac65f560f05"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-linux-arm64.tar.gz"
      sha256 "1402702382dd5711ced0c18f5a5d6c0a7752379c32df4f6c67f3a8ffe5c359e0"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "a32dfd504d0a39ff2777f97aa7dc4f8e2aad5291241fe904697c99140c657baa"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "26964077dcf83b9cf233d068a3759740e8fcff02fa5a78c523112c49d08c384b"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-linux-x64.tar.gz"
      sha256 "eb58a88cfd3b933130ad8d323d9c15265900c7ef60f21ce4aea8e9ee1a791d70"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-code-linux-x64.tar.gz"
        sha256 "b5dab2dc7a7bc99fbfb3b4da5422699101f58829fc1a8e8dedc9cb2b7e47794d"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.1.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "cf45a7380805b32237fd2739d32b4e1e8d15474cd19b1fe475b9196f03ec420b"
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
