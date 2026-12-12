# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-darwin-arm64.tar.gz"
      sha256 "729ca196162b4d4c2e9188c5af6e46829fb97ce4d83ed39bccb7c4c395b08c84"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "b8961454091beb1c88b378e86d316e13a47965530f6586a43f5d8a9753f61503"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "f1a02bfc44e74a60f42c03b53100124ba39a5f579362d80d0a114a74bad294fc"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-darwin-x64.tar.gz"
      sha256 "8c1f9bf1476e71a288afa1d5aa428a7792afc9dadcdf87d481e63e8b05df6dc5"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "3fcf0ed6b397082aa308188419d5923e542fb5dc8c35b734d1bcb001c9e55de7"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "928b95e3c7616d56c7e788f664228f753da4134f9c3659bfac99de25afb1b991"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-linux-arm64.tar.gz"
      sha256 "5163a872c7810594439f4fa6278cfd6d4df86ae713137e97257d1ebef3674fae"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "9ff7cacb8cebffe5bd729aa4a4fa5db86099d099f3adeeb0a7ff8a11b5be4589"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "8dace71074ce11d16d8cde847e937095283ecd21cba86e29a75db94ec0cdfd49"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-linux-x64.tar.gz"
      sha256 "ae3ae01d13813bf28de4309b9525f674a08e2aa4dd9749ef7fb42508471b00a2"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-code-linux-x64.tar.gz"
        sha256 "2e248dc01df30af5afe8fc0480e374209d8beb82e4361fcc5fc018ee96576565"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.7.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "9ced4e12e46a3787440b3a677c49c37a865ed1421f5a10f791cf9d15ad0e3f2d"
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
