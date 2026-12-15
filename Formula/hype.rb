class Hype < Formula
  desc "Render images as high-fidelity terminal text art"
  homepage "https://github.com/ackertyson/hype"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.1/hype-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "34399e0240d4f700a9c7fff358f551eb0f0fafc77ef8c99e2985eda4cf63620b"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.1/hype-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "692c061fba4c391db7cd4bfa6925d069e321e56e9b17c5dd8def88e1477f4f7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.1/hype-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7396283e1e7816f3ed87137f0448906a74c1e13ea5750142e373cb45c0638e77"
    end
    on_intel do
      url "https://github.com/ackertyson/hype/releases/download/v0.2.1/hype-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b5f5348de9d99d55e5106cb20c04d219a583bccf132871948bd1d79c6c5eeb9"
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
