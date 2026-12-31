# typed: false
# frozen_string_literal: true

class MetaCli < Formula
  desc "Multi-repo management CLI with AI integration"
  homepage "https://github.com/gitkb/meta"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-arm64.tar.gz"
      sha256 "4d52b33a55571450dc9a64aff32a15288d107c5133b3d235f2068be2fc2d2a34"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-darwin-x64.tar.gz"
      sha256 "45f59054f6a553f7e4e84f85e8fbd46631133017f3f5449f4a50f36a3eb20112"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-arm64.tar.gz"
      sha256 "59833169393b378d884500dbff31be16462c1dee9363a1528ff488cc0463ac99"
    end
    on_intel do
      url "https://github.com/gitkb/meta/releases/download/v#{version}/meta-linux-x64.tar.gz"
      sha256 "70fd880c6a5a1dedde0302b693ae03301daff996c6f8d638432a4722a7650af2"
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
