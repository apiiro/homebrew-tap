class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.25.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.0/apiiro-macos-arm64"
      sha256 "21b77f2c447c1c1d7d9feb634080465188e4e01b63d645b0d43d3a5d55fbe324"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.0/apiiro-macos-x64"
      sha256 "93ecbacee95d00f434af84e0b2711b0d1528958490e6e60d1f27225a1d47c998"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.0/apiiro-linux-x64"
      sha256 "afea416c3620598964deb0e1b9829e2fa5a19c8c3f1a7c02235b77e69207550f"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.0/apiiro-linux-arm64"
      sha256 "69d1c2a30fca41cef99650316f9b0af9058849237da47b7500eb32d39ea1b0db"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
