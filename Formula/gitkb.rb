# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-darwin-arm64.tar.gz"
      sha256 "f9643e16572c8ccae50e8cf3d8d57752d5503bd9cbbcc010a956f43b2339eefd"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-code-darwin-arm64.tar.gz"
        sha256 "abfd38bad0643f9bbea5fdbdb66c90670ca1741f8c50d912c3aeac85f4271e2a"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "e6b1c408e26170fa281ea4349fef2264a5990b5592b4d6361b980c4b162ab937"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-darwin-x64.tar.gz"
      sha256 "0cb2faf7a878deaaf524f719979bb4487b74fe9031b58f00ebd201af113ba103"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-code-darwin-x64.tar.gz"
        sha256 "77c049415c15c196a444085ecd4d3f4b65f1aef42033969e4829e28213b1c0e5"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "d39623f7df577cadafaabea0d9a518c8e7837deda57874b8cef0495cf060207a"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-linux-arm64.tar.gz"
      sha256 "dc7d2c90a078a499a6ec3d95fdf93e6efe5661e46db7d7566a415251ed0d71ae"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-code-linux-arm64.tar.gz"
        sha256 "e1db3aea4d5cfedc284ef945f55e93eb884c3d7a02fdd11ab913cf0e25ff33f7"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "16c8f49b043d83d39dba503bb6f93820dc9cb560bfe97f7cc3873854fc7ec707"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-linux-x64.tar.gz"
      sha256 "58f7bcb962c0af18e292fec167f95d253ab2f2aff738dd4e269cd1133a6170f5"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-code-linux-x64.tar.gz"
        sha256 "a8563436ba537c88d4f84fd9e11c9473a5b09d98c91c91d9a42e052a53b49473"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.1/gitkb-semantic-linux-x64.tar.gz"
        sha256 "a61525552c5ce284f20f8a2df44e72b6ece7af16c89776963b7f034fc532aaa7"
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
