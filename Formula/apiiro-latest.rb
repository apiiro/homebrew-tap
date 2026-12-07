class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.17.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.17.0/apiiro-macos-arm64"
      sha256 "da1f4e608036f1034d060982022785287a283cc4ad1475c5eb9f52d7587018f8"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.17.0/apiiro-macos-x64"
      sha256 "08535b889ce267bd2da4e7167ec02374b8e1e784e1113e400ab90c7fd9e263d4"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.17.0/apiiro-linux-x64"
      sha256 "a5be97454f0036ba66043575665205109d5daaa7444c31edde2b2b3ad8b7db2d"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.17.0/apiiro-linux-arm64"
      sha256 "70c3c05842a27ebe140d4e3704c8085a61bd32702d73b200906ee7b6ff6f18df"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
