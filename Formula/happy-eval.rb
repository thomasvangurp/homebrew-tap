class HappyEval < Formula
  desc "Fast, dependency-free pure-Rust replacement for hap.py and rtg vcfeval"
  homepage "https://thomasvangurp.github.io/happy-eval-rs/"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-aarch64.tar.gz"
      sha256 "a06a17fe9964764f5e530ec69b771baf874d0e5cc9ce4a4a287b77f8069cae14"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-x86_64.tar.gz"
      sha256 "63a3ab02b822b837d7ec6647a87c24f1d2284125d1672de42e876c81a269ff0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-aarch64.tar.gz"
      sha256 "a581bbc23f7c8fd826e6fdbdc37ddbca268f14dbb869a2297af1fdae0acfe728"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-x86_64.tar.gz"
      sha256 "f8b081ff4bdade1d6c91d3467777fa0d7682f0d789c0c59d9c8787a02b6f4119"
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
