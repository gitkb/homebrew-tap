# typed: false
# frozen_string_literal: true

class MetaCli < Formula
  desc "Multi-repo management CLI with AI integration"
  homepage "https://github.com/gitkb/meta"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-arm64.tar.gz"
      sha256 "7568d2691bf2aeb18ff4bd43b1a033ddb24f81967e5a5e11ef41adac724559b3"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-x64.tar.gz"
      sha256 "21d1e1c121e82b93b84784d2aa38b7ad595d302de93ada060ccbfba232266952"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-arm64.tar.gz"
      sha256 "3be644fa5482885c413f67213b43800b9df01353a9a8af788ccbaf9b93bd56c2"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-x64.tar.gz"
      sha256 "f107f85c57f1850dc5bbb770af6adec0806f9fea7fb9eacc5c3de22393134a36"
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
