# typed: false
# frozen_string_literal: true

class Gitkb < Formula
  desc "Git-native knowledge base with AI-powered code intelligence"
  homepage "https://github.com/gitkb/gitkb-releases"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-darwin-arm64.tar.gz"
      sha256 "b4ff217fc21356cc1e80ab1fdff4a2552bff3afd70c0ee642784b4346e360189"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-code-darwin-arm64.tar.gz"
        sha256 "af51e483102c71c7497c00dc57632171aed65cb004320aa7195bea450a5d51d1"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-semantic-darwin-arm64.tar.gz"
        sha256 "78d72f0635f11c3e125eedfbb3d5aa941f13d521e948b50cefb9b8558b20e87f"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-darwin-x64.tar.gz"
      sha256 "d3451638549eace9991773c106c5bdabd037c76127dbc9fda55e91d9de3a62bf"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-code-darwin-x64.tar.gz"
        sha256 "0c6e28d58f906d7c8ba26c13be4d066f90cde0b7ca7fcc594aaf9c996ba7f7c3"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-semantic-darwin-x64.tar.gz"
        sha256 "7acfed2d771a398148b09c2e69c4d4df0163b6e3a6256139a0a6e601451438ee"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-linux-arm64.tar.gz"
      sha256 "9c91c1b8064954c981648daa9d16cf046b71593f729c2c33747394e5e1d71552"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-code-linux-arm64.tar.gz"
        sha256 "1709cfe99340f161139278f5db5823d5522ee2aba59e6c1ca405515f90c8908d"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-semantic-linux-arm64.tar.gz"
        sha256 "fbc2761171b1c0761e91eb01557d021162e263ff77f03f1859291874eff0a5e4"
      end
    end
    on_intel do
      url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-linux-x64.tar.gz"
      sha256 "86f9d3bead0b92e2169a10f0c86151950f0da00b785a3e3fd2051223616725b8"

      resource "git-kb-code" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-code-linux-x64.tar.gz"
        sha256 "5348d42d826c951b4cbf7fb73be7fcc57f2255b18b16a112f34860b207c57944"
      end

      resource "git-kb-semantic" do
        url "https://github.com/gitkb/gitkb-releases/releases/download/v1.3.0/gitkb-semantic-linux-x64.tar.gz"
        sha256 "79336d009073c46db11cfd07240d7eca3370b98d0e27cdf1abbb125e533be5d4"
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
