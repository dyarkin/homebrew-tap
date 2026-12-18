class Moth < Formula
  desc "CLI tool for managing and composing config files"
  homepage "https://github.com/dyarkin/moth"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/dyarkin/moth/releases/download/v0.2.0/moth-darwin-arm64.tar.gz"
      sha256 "018c302416fbbf44e7530ee7305386da864a691b1782713c643086cd8f18708d"
    end
    on_intel do
      url "https://github.com/dyarkin/moth/releases/download/v0.2.0/moth-darwin-x64.tar.gz"
      sha256 "edd71057a01df0834d4e31e94db7bba71d98241c5adcff6f491c678cd54ad088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dyarkin/moth/releases/download/v0.2.0/moth-linux-arm64.tar.gz"
      sha256 "6054054eb77c325158dffa90cd07244e457ccfa0c92b3c3f0e85bacae4c64293"
    end
    on_intel do
      url "https://github.com/dyarkin/moth/releases/download/v0.2.0/moth-linux-x64.tar.gz"
      sha256 "d1dc8a66e09e3bbc4257a8c5d6ff8dfd6483ae51f49c3c936a7c744d27721707"
    end
  end

  def install
    bin.install "moth"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moth --version")
  end
end
