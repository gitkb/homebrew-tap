# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-darwin-arm64.tar.gz"
      sha256 "98580a2f9964f4006ded245b84f8dcad8c9edcad5de16f90550d1e444f74ec38"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "075aa8ca026469db9c8002dbebeb89012d2b3a79a3382b17f31b4070f9e12c30"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "6b3ac5d94c3104a50f824806b85f39c3b225ca8b763f5f0ef9bc7450ad9be0ad"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-darwin-x64.tar.gz"
      sha256 "8f2dea455612f3548c298467113a8d3ff4bd5a9e3dabb06d6ea65b163b6995bf"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "f5fe3f7c8c96aff1c34add9a839670947919854abd46099da6bb5ba6a5cf049e"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "d8cffd5b7e40480bf900a6e931dd6b2c6bc7ca78abfe0733542c8296b10a8b45"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-linux-arm64.tar.gz"
      sha256 "692daf14f3c0a97a6f6b99717e9aa15ef6e6abdfa4d116b7ebfedc4b34a31a7f"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "5d90caffd2f1b89d039515d90c20a15ee04cc394485788cc8cb56218fa1a57a0"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "0aab4572cd577de9f30e6ee7b19408d84e872b47a2018a7a635b6ea7452ab35a"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-linux-x64.tar.gz"
      sha256 "880785491245c345ddc4501de348f4f5e737fb63471c4c8f4a8f59ee03545b26"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-code-linux-x64.tar.gz"
        sha256 "af3cc45f1912ec4ea286e97fd54cf80e89d76c8d415519df27b101864b4a31b3"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.4.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "9c8da48b5b2ce6e835c75c659bb556bb761736ead08704974d21b158677ad0c5"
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
