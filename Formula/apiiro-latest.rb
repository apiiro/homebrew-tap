class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.19.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.0/apiiro-macos-arm64"
      sha256 "ca86fd70f664e828c55cfb2ec8e201e3feb03028eb844f3af5b5c0fb4ebb1ddc"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.0/apiiro-macos-x64"
      sha256 "f0cf7cce3e8b06c4141ef4b3527a28900bf86650037a022153af58b731794890"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.0/apiiro-linux-x64"
      sha256 "6d4faf5450011859b8a72076cca8d9de7024120d7ed715370b943ac033bc115f"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.19.0/apiiro-linux-arm64"
      sha256 "d4ffb337861e5ecdd46f2fcb4e60e16f603b7e0ea12ead79c96660163914ef21"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
