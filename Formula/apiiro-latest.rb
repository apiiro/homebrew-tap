class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.19.1"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.1/apiiro-macos-arm64"
      sha256 "1dde7a8d82a841dec6441207b19f630d7e2c283c5e8e38713b24147ada096b87"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.1/apiiro-macos-x64"
      sha256 "23d2729cc4deb7cc5868642ebeaee4d2984ef3b4b57ff64ba3c1656a591cf3bc"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.1/apiiro-linux-x64"
      sha256 "be48859258eb6cd5cd0821d4d85bbd870957b8ef1202612cd6bbf68afe6f1404"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.1/apiiro-linux-arm64"
      sha256 "f05741b335700d79f2d6eb7196485fed978aecb04f387fa86656ad98e56a7572"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
