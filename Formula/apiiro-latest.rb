class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.22.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.22.0/apiiro-macos-arm64"
      sha256 "42bcb2bdbeba42a36f504ed7a772a5359e6d10b60a64f8d2c186157cf2a98d84"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.22.0/apiiro-macos-x64"
      sha256 "16fdc2860377a8161bb9a1ab6d5e53188dea33c06683684863a70c67513e8acf"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.22.0/apiiro-linux-x64"
      sha256 "dca58f54c2455720fc93619c1b9cbd08bea99762c25a9bf67100112ec85d3c02"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.22.0/apiiro-linux-arm64"
      sha256 "147c43b7036755fe7286da8c4a009259c7c33d75d3cb25ba6841edb4ffc1f903"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
