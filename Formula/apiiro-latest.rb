class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.21.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.21.0/apiiro-macos-arm64"
      sha256 "43baa6a776a320ef04163842ed5ed791ebc88791acefc23833792a37187172d8"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.21.0/apiiro-macos-x64"
      sha256 "733354cf9be49caaf3e754b4a03b032d4dae64af64090b248e432878adac1477"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.21.0/apiiro-linux-x64"
      sha256 "e6b8123bb20387ecb60b15b04b48844d2765d9153e9da9a96080dce5df44f3b1"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.21.0/apiiro-linux-arm64"
      sha256 "9bbbe87ffc576d1d14921f4cd0a3758ae40ea1e70f3e73709f8ef7997b67fae1"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
