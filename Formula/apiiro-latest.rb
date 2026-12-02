class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.16.2"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.2/apiiro-macos-arm64"
      sha256 "c8c4543d21909751b609b3fe199b4963f92ca28c286b3df7a3dea3004395306b"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.2/apiiro-macos-x64"
      sha256 "d2181e734ffa898a9919dee54b29eb35cab4da48e0900471725bde4bc6bcc478"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.2/apiiro-linux-x64"
      sha256 "8b79c03ac8fb4dfb783dd5cfad2fc3e6a4ecd96eb63bc36c284118bdec826adb"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.2/apiiro-linux-arm64"
      sha256 "d7bcede5956b8bb70480ad9e83241afd415342a012a034d0ac69d665764134e4"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
