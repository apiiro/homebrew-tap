class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.24.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.24.0/apiiro-macos-arm64"
      sha256 "7011dc90f57a69d427da919e0c621584d72687b6fd8c31f9291c246ffcfa061e"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.24.0/apiiro-macos-x64"
      sha256 "de54d28edc176427d7425d66dcceb49d21296c2f31de9ec59cfdcefae8c46213"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.24.0/apiiro-linux-x64"
      sha256 "6e12af01e397641c8a6100a914cd61bcdb896c9ec0e80f3ca84029921b89fffe"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.24.0/apiiro-linux-arm64"
      sha256 "a3dcbfbc682649ef7c1bb9754ccb3e6ae5e206c870757b068e2730d20431bafe"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
