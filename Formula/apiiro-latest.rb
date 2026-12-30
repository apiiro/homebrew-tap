class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.25.2"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.2/apiiro-macos-arm64"
      sha256 "080be860fa13af8a4c86eace6a28a9293f1fc8537f55d2904be24d29123eb209"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.2/apiiro-macos-x64"
      sha256 "49459930045634c5e00f25c709fcc158bc6c974758f78409b5b730fb30597137"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.2/apiiro-linux-x64"
      sha256 "91b091ff5e34e8cecec3b78b99df01caa648c3151d1e8871725b37bcfb718ad9"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.2/apiiro-linux-arm64"
      sha256 "c956b385a0cc5729582a6d74b636848b35660729f7efb192b8f9c3ad0d81a5f5"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
