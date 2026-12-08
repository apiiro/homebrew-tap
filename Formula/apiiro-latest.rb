class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.18.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.18.0/apiiro-macos-arm64"
      sha256 "ea1a9d78145bc9a1063182e1a137e542c5b50418a1485fd02f2a16736fb133c1"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.18.0/apiiro-macos-x64"
      sha256 "57277b3dcc8704a74091f40ceb45110ae6ce5bbe727972f177a0955563bc1a22"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.18.0/apiiro-linux-x64"
      sha256 "add0b65bf23337e12149669ee90d45f3e1d11d22eaa140a6e31f2d939cb07d88"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.18.0/apiiro-linux-arm64"
      sha256 "10d96fe7a5120120173a725e729f71506f4f6aa4cbd9eae988376d15bbb588fe"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
