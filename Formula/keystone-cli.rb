require_relative "../Manifests/keystone-cli"
require_relative "../lib/release_asset"

class KeystoneCli < Formula
  include KeystoneCliManifest
  extend ReleaseAsset

  desc "Command-line interface for Keystone"
  homepage "https://github.com/#{REPO}"
  license "MIT"

  on_macos do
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
    libexec.install "keystone-cli"
    libexec.install "appsettings.json"

    bin.write_exec_script libexec/"keystone-cli"

    man1.install "keystone-cli.1"
    pkgshare.install "LICENSE"

    bash_completion.install "keystone-cli.bash" => "keystone-cli" if File.exist?("keystone-cli.bash")
    zsh_completion.install "_keystone-cli" if File.exist?("_keystone-cli")
  end

  test do
    # The default host builder watches config through FSEvents, which brew's sandbox blocks.
    with_env(DOTNET_hostBuilder__reloadConfigOnChange: "false") do
      system bin/"keystone-cli", "--version"
    end
  end
end
