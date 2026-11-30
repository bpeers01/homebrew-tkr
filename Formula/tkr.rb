class Tkr < Formula
  desc "Token-efficient CLI proxy that filters and compresses LLM command output"
  homepage "https://github.com/bpeers01/tkr"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bpeers01/tkr-releases/releases/download/v5.38.0/tkr-darwin-arm64"
      sha256 "b02855235a9b5338ca9ab62d342d1995d8ca4aeb7619c12a648c010042ee4c36"
    end
    on_intel do
      url "https://github.com/bpeers01/tkr-releases/releases/download/v5.38.0/tkr-darwin-amd64"
      sha256 "8c8c1857576f12c9b06a04f5cffdc99a17d7ea82d80cd888f222e7f4b6eccb0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bpeers01/tkr-releases/releases/download/v5.38.0/tkr-linux-amd64"
      sha256 "0220b9e972ad3cfc542578315b61df68d91e0f6f184f50dba125ea7ef2d69e87"
    end
  end

  def install
    binary = Dir["tkr-*"].first
    bin.install binary => "tkr"
  end

  test do
    assert_match "tkr v#{version}", shell_output("#{bin}/tkr version")
  end
end
