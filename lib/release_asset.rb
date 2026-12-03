# typed: strict
# frozen_string_literal: true

# Download URL for a manifest-backed formula; `extend` it after including the manifest.
module ReleaseAsset
  def asset_url(platform)
    asset = format(self::ASSET_TEMPLATE, version: self::VERSION, platform:)
    "https://github.com/#{self::REPO}/releases/download/#{self::TAG_PREFIX}#{self::VERSION}/#{asset}"
  end
end
