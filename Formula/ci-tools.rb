require_relative "../Manifests/ci-tools"
require_relative "../lib/release_asset"

class CiTools < Formula
  include CiToolsManifest
  extend ReleaseAsset

  desc "CI/CD tools for GitHub Actions workflows"
  homepage "https://github.com/#{REPO}"
  license "MIT"

  depends_on "curl"
  depends_on "jq"

  on_macos do
    depends_on "bash" # validate-action-pins needs 4+; macOS ships 3.2

    on_arm do
      url asset_url("osx-arm64")
      sha256 SHA256["osx-arm64"]
    end
    on_intel do
      url asset_url("osx-x64")
      sha256 SHA256["osx-x64"]
    end
  end

  on_linux do
    on_arm do
      url asset_url("linux-arm64")
      sha256 SHA256["linux-arm64"]
    end
    on_intel do
      url asset_url("linux-x64")
      sha256 SHA256["linux-x64"]
    end
  end

  def install
    bin.install "validate-action-pins"
    man1.install "validate-action-pins.1"
    pkgshare.install "LICENSE"
  end

  test do
    system bin/"validate-action-pins", "--version"
  end
end
