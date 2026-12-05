# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-darwin-arm64.tar.gz"
      sha256 "f8f4dfb3ba7aa37c66de68a736e4d015c1fa1d02b1e850f687c5d1bd7f0c5bcd"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-code-darwin-arm64.tar.gz"
        sha256 "16e91b8bcd9cb300b9b9ed75a4652ba5f8cc1d32412f1a74bac8db2c31d9f86f"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "27a15b3036e46d363213be082a434b2174a1c6af9d9cdda6397ddce2225f69d2"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-darwin-x64.tar.gz"
      sha256 "b0a71bff3f4368840baf5f53aa9057ef16d4a63df1a445cb01c0dde04ae7590e"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-code-darwin-x64.tar.gz"
        sha256 "d8acabe8ef090167ceab62e5988fe2f0b22ce0319a65d17c6156bc747b013e93"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "51dd8d47308170fcebf436c2336a494da4f563e3e7c211b4c3701cd15e06df7c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-linux-arm64.tar.gz"
      sha256 "6bdf0a3c4b28e2e9de872838802c65bf94f84c0e292d58c29e877bb8eadfdd60"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-code-linux-arm64.tar.gz"
        sha256 "c0b1258f705cba2ec325ed43d8bd07ac4462b895538ef7e3c1bbafb164d47977"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "0b3e680212bf7ce6b9928700f2b2d9693c17ca021f24427b4dd5a96452d92bd2"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-linux-x64.tar.gz"
      sha256 "c3c106a46f944c0430a301e732af132b4c3d84cc5bef158a4c50384717da4229"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-code-linux-x64.tar.gz"
        sha256 "b60d26a68b7e43b3f8a3d99baf4e843f801f05f001ba74953abc6b963bae2cf5"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.1/gitkb-semantic-linux-x64.tar.gz"
        sha256 "0a2132c54f8d5e1ce4cc33d8aaf94b5f732bbb573a0bc24396b4366c7e183e8d"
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
