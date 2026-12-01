# typed: false
# frozen_string_literal: true

class MetaCli < Formula
  desc "Multi-repo management CLI with AI integration"
  homepage "https://github.com/gitkb/meta"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-arm64.tar.gz"
      sha256 "ba348120291b26323e02f175618ce856f4f071dd06855b135886319533a31965"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-x64.tar.gz"
      sha256 "987a7b773816b1d9dd6b1f4ff34f3c4765155ecb22d8e9bb44f8b9b1d64bd960"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-arm64.tar.gz"
      sha256 "e0c4ced689ec15b666d8ae15791e4471f6ba9537975b768a62319fc8deb83f8c"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-x64.tar.gz"
      sha256 "cee9c9e9b47456d3537f4f0364ab1218b62a21f6fbe5b70464da2e5ae9e76a8e"
    end
  end

  def install
    bin.install "loop"
    bin.install "meta"
    bin.install "meta-git"
    bin.install "meta-mcp"
    bin.install "meta-cargo"
  end

  test do
    system "#{bin}/meta", "--version"
  end
end
