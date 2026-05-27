class AustralianPostcodes < Formula
  desc "CLI + library for Australian postcode / suburb / state lookup (data baked in)"
  homepage "https://github.com/schappim/australian-postcodes"
  version "2026.5.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/schappim/australian-postcodes/releases/download/v2026.5.27/australian-postcodes-2026.5.27-darwin-arm64.tar.gz"
      sha256 "8c0e517166fb8f2bafb87c55d34269f4b084a2fabb6d9cf9c5ade0bdf7d1d72c"
    end
    on_intel do
      url "https://github.com/schappim/australian-postcodes/releases/download/v2026.5.27/australian-postcodes-2026.5.27-darwin-amd64.tar.gz"
      sha256 "42cd44a0ad28a918256bb603b053010c77983120e31aee999f4eae7ad1465cc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schappim/australian-postcodes/releases/download/v2026.5.27/australian-postcodes-2026.5.27-linux-arm64.tar.gz"
      sha256 "7ede292a98ec1854d43a0efdf044549e2f0df2683e348ad12c6999b1d241c784"
    end
    on_intel do
      url "https://github.com/schappim/australian-postcodes/releases/download/v2026.5.27/australian-postcodes-2026.5.27-linux-amd64.tar.gz"
      sha256 "1dd54d354d0f9ae3008dbd371deb345cf639cbc8b6e06a60b3d5dba705c02d4b"
    end
  end

  def install
    bin.install "australian-postcodes"
  end

  test do
    assert_equal "3000", shell_output("#{bin}/australian-postcodes postcode-for Melbourne VIC").strip
  end
end
