class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.25.1"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.1/apiiro-macos-arm64"
      sha256 "9f7bf126dcfbb6c77bad8852dd16bf82a6158b3319c77f92ddae4d8da84e0898"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.1/apiiro-macos-x64"
      sha256 "ce2364e340d9c86a685cf64de0a339e16b426b742bbd5d54be1772ab41761c94"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.1/apiiro-linux-x64"
      sha256 "584153095f0a3c4a81669939b1c4b11ba57eb3f10a5c7d59e1ba211a234c0159"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.25.1/apiiro-linux-arm64"
      sha256 "5a7dddeae1c5a44dddc4591ef71bc18e9dbbbec09a5d542be7c40b16b1acc112"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
