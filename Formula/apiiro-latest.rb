class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.16.1"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.1/apiiro-macos-arm64"
      sha256 "f663863dacb82b015396f2d85fdd2f7adda5cb247ee82e6b5e1eb6b46506f6b5"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.1/apiiro-macos-x64"
      sha256 "b03f56457f9fa9c97a69b8f870048453a819237b6af1f8b36a1d06f0d64d6e89"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.1/apiiro-linux-x64"
      sha256 "2bb95e702b87cc9310d6e64b01669e6b350b771335c2605dacbbb2ec9a0e620e"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.1/apiiro-linux-arm64"
      sha256 "46e8462d7aa1120efa785f1046a15a78d705382ebeb39fa6ec41584767210ee7"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
