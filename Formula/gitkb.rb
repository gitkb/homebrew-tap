# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-darwin-arm64.tar.gz"
      sha256 "60b2c39cd120b74febbd19463cd17e6129f5b827cf1336afdff06a14e8191824"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "c96f08372c5e755b2a44b076ed57f00ce8bb3f66053201d4b18453b1ce77e085"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "209c9f276d6c5272f7d96e8ad0ecdb3405fa41ff945b704db79accc6849507f4"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-darwin-x64.tar.gz"
      sha256 "c794bc1597b823ea8f7fff6dfc0c3315df3156541678095f5963c5bbda0458a0"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "3bae701f64556c31f0d5c276e07e28d95d9aabc8ec35a3ca02d989e32b44f578"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "dfcc50a68f54acc53e3d6f37c3c1a112ff7ee4ce088304745fcc1841761b5e8d"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-linux-arm64.tar.gz"
      sha256 "275e693d0a6dc6188430416c0ae75f4597446e5fccd2a66b002b49d3347b6e4d"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "975a4630cf935082958cad46cdc51fddddafc07088449b0a799e9f8a2ad0d830"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "ebf2b9e73a62e64299ffd7b93052fbe43de40f992842a6078f0058dbf4b2209b"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-linux-x64.tar.gz"
      sha256 "02ee12fd2e0858ade4301ca53b4fb7dc24911b498a3a17d0ee561fc41efa1fff"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-code-linux-x64.tar.gz"
        sha256 "f217e2f48b989bd73f82b1366a19c4b40d46afbca8b68993abf9ce0ccbad85d1"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.5.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "01381e90abf248eff8813df97079fcc5c129c5b1e62142f29de8dacdecf03557"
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
