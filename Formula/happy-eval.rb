class HappyEval < Formula
  desc "Fast, dependency-free pure-Rust replacement for hap.py and rtg vcfeval"
  homepage "https://thomasvangurp.github.io/happy-eval-rs/"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-aarch64.tar.gz"
      sha256 "7efe07b06c4c2c4f67b2baf6339b66eea109e380019f769b83d6403f48a5ff63"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-x86_64.tar.gz"
      sha256 "2d8a716897d519d4b432025c5f9dabe6e23b67415a26c0c524d53f34fd3b4602"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-aarch64.tar.gz"
      sha256 "4cc7368ed5723b1abd69499021cc5f5051d429bd54622205ad1c98adc457adbd"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-x86_64.tar.gz"
      sha256 "5783cc39e0663625251d0eb56d102b5fc17502b832dad9763ec63f87df133579"
    end
  end

  def install
    bin.install "happy-eval"
    doc.install "README.md", "LICENSE", "LICENSE-RTG.txt", "LICENSE-HAPPY.txt", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/happy-eval --version")
  end
end
