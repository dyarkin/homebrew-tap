class Moth < Formula
  desc "CLI tool for managing and composing config files"
  homepage "https://github.com/dyarkin/moth"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/dyarkin/moth/releases/download/v0.1.0/moth-darwin-arm64.tar.gz"
      sha256 "f34190ea60d1b051e581b120133d3de4df13898f739ed2b09d100ba7a4d2b7e2"
    end
    on_intel do
      url "https://github.com/dyarkin/moth/releases/download/v0.1.0/moth-darwin-x64.tar.gz"
      sha256 "ae0d5b2a574713f4609e4721403a5fe9188989c59c59abcd26d8495aee75affa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dyarkin/moth/releases/download/v0.1.0/moth-linux-arm64.tar.gz"
      sha256 "6343897af6c953cd00e418a9ad0208219ab85ea87fd86645bfcf3e65f5f982b7"
    end
    on_intel do
      url "https://github.com/dyarkin/moth/releases/download/v0.1.0/moth-linux-x64.tar.gz"
      sha256 "06e9c79a2dba4aaba342289e77ade42f71a2f62fb98b1263040edc57b60d01c1"
    end
  end

  def install
    bin.install "moth"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moth --version")
  end
end
