class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.23.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.23.0/apiiro-macos-arm64"
      sha256 "6807df20e79ca990abc99c702cc6ea549724c6350062a496e617ac7620e2170c"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.23.0/apiiro-macos-x64"
      sha256 "916040e3560e9f5d4add175cfaa778e141e106741a5d73e4b5da5fc8b623e4a7"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.23.0/apiiro-linux-x64"
      sha256 "2281775fbc3078d2b9eed7002993294454c76b5236d3c273e3d2dff2246a111e"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.23.0/apiiro-linux-arm64"
      sha256 "d7494a64245bceb67509e6c7e716db98f54e295bebe587ddfc342ae2ffe09dc3"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
