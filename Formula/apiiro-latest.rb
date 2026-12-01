class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.16.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.0/apiiro-macos-arm64"
      sha256 "e2a8f895b54918abad81c5ee03366c66964864fb8ad1b47398b8f02df3e91dee"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.0/apiiro-macos-x64"
      sha256 "9d99d53d64b06f1ea90ee959611ebc0b0970a062bef8d2c91c3c15dfd15cea8d"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.0/apiiro-linux-x64"
      sha256 "15c7cf7839613ae9aa35d0f489d9ba9affeb626497ed1eac96f3402ccba03712"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.16.0/apiiro-linux-arm64"
      sha256 "8a09ad8e1f3537d35ed463173e01ba45c8c8027ea6bd77bae29d394c1b001bca"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
