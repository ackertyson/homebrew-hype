class Hype < Formula
  desc "Render images as high-fidelity terminal text art"
  homepage "https://github.com/ackertyson/hype"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.0/hype-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcb29824109b0679f76d8f102a4d3d6cb24a81f7af2c635a058b85b5da42f9bf"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.0/hype-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5e70ccdc0f2b75ecf49c29cf3c44617d959609053b04a40fdc26c485e14a4d6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.0/hype-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1f03c05093cadc01d1296f35e5a82a5c74545295fb72fa5d28f6b26286490b75"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.0/hype-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cebb886cdbe91b237f48fb68df542a8804fbcc8166c31ceaa26cbd5c2a99a8d8"
    end
  end

  def install
    bin.install "hype"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hype --version")

    %w[test.png test.jpg].each do |image|
      output = shell_output("#{bin}/hype #{test_fixtures(image)} -w 8 -H 4 -c true")
      assert_equal 4, output.lines.count
      assert_match "\e[48;2;", output
    end
  end
end
