# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-darwin-arm64.tar.gz"
      sha256 "7ab83fa6ede09ef26cdccd92f84b377ac7028ec5e193c6c48da2bb114864b6e6"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "d49cd1878001c4a3e114a106b23a473cee9967163bf70ce8cb1de2f8309bb8fc"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "0562dbfa7868f6f9464aee1ebc31f2e8eb8e19fee0d18e7ec8bf290068d058ec"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-darwin-x64.tar.gz"
      sha256 "bb8cda7214b9691c948515fb6cd7b38c692af8b83551ceada739d295f254f213"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "3ddb80477a20e042319dcd40735dce9e13a27443b321a6163b9809f5fb0f4bc6"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "c3d294bafe1ee0675f0e4f3129bbcaa05c87b91dc5b97a3519eb2bb8466d34bb"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-linux-arm64.tar.gz"
      sha256 "1e95480a85c87bf5a32c6f86d3e9ee88da945974cf3c166b45f627c7063961df"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "be1bef0189343c4938d50b79d0f50e521e6da28d90ab02f2b1f23401a0924c11"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "aaf61768cb9ea52e094010db1aa4c99f957e2f637d67b0820657119ced1c584f"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-linux-x64.tar.gz"
      sha256 "ae1a3f335844ac5085d83d1686f1cca09df1df76af1e3adf278e2460cbeb79eb"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-code-linux-x64.tar.gz"
        sha256 "46e6078a85fcc517a31454f9eee5b8acb2a7e1f0301dd85a2cdc9a88c7a77f79"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.0.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "8838c84be759ec77c2f2fef9bff5f3d99977dc5e708cf27d800b546dae60feff"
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
