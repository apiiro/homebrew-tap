class ApiiroLatest < Formula
  desc "CLI tool for Apiiro security scanning and code risk analysis (latest channel)"
  homepage "https://github.com/apiiro/marketplace"
  version "1.20.0"
  license :cannot_represent
  conflicts_with "apiiro", because: "both install the `apiiro` binary"

  on_macos do
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.20.0/apiiro-macos-arm64"
      sha256 "6b9a6e89f92b629b88a07d70289ab1dd3df1e7a0628ee88176b07e74dee3a15d"

      def install
        bin.install "apiiro-macos-arm64" => "apiiro"
      end
    end
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.20.0/apiiro-macos-x64"
      sha256 "92e31761d4ce54bfd3514cbd32000ea390391d76bccb7ec4aa457d0270948caa"

      def install
        bin.install "apiiro-macos-x64" => "apiiro"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apiiro/marketplace/releases/download/v1.20.0/apiiro-linux-x64"
      sha256 "482af6ccb1ac36a5c9ae87659f8fe3752e1d028bf7a7784b350eaaaa88486c13"

      def install
        bin.install "apiiro-linux-x64" => "apiiro"
      end
    end
    on_arm do
      url "https://github.com/apiiro/marketplace/releases/download/v1.20.0/apiiro-linux-arm64"
      sha256 "62ff5a9ccf5a731a17758329e97b5874e03f1ad0a957408b184f948f9a9a50a9"

      def install
        bin.install "apiiro-linux-arm64" => "apiiro"
      end
    end
  end
end
