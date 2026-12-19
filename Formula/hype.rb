class Hype < Formula
  desc "Render images as high-fidelity terminal text art"
  homepage "https://github.com/ackertyson/hype"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.3.0/hype-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "e49f921729e73631a21b319a19c9dddb98b54cb1231b3c9ebb6bcbb575fe34ea"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.3.0/hype-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "782e998ecdcf5a88234c5ea691bc976c2298cfc80a539eab6893d006c1c7d49d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.3.0/hype-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91f595cf79dddfc03409ec891f94289c9cd22d67cef630a099a3b4e0bd15a529"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.3.0/hype-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dfd4e6b6d686e9fccde513677443551bb314f35613b3b168168c7f091afde943"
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
      assert_match "\e[38;2;", output
    end
  end
end
