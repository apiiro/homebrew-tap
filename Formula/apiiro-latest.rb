class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.15.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.15.0/apiiro-macos-arm64"
      sha256 "cc2a80df6af3dbc488b98af11b8db7dab305b09cb4948068bc5799e5b0471f79"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.15.0/apiiro-macos-x64"
      sha256 "97b33d25f2e88d99d5fc4191d1659ba3ca43742ace3c1da03b09249d712eeef2"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.15.0/apiiro-linux-x64"
      sha256 "915eedb28cd6110a2ef2f6a6d1fa50a09c50bbd319d0fe639921e951a7d8a192"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.15.0/apiiro-linux-arm64"
      sha256 "a472aad98be57d883c5358fcb1e341d97cd685a3da2647882b5e83c7840cd96e"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
