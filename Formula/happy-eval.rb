class HappyEval < Formula
  desc "Fast, dependency-free pure-Rust replacement for hap.py and rtg vcfeval"
  homepage "https://thomasvangurp.github.io/happy-eval-rs/"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-aarch64.tar.gz"
      sha256 "f5759f21aaf5d949cbf85de9d917b1d2832a3c7c770c1a77cca2e7abdc63498b"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-x86_64.tar.gz"
      sha256 "2f5331cdfb1d122fd5fca0f993768aaa1c857ea6f8b987e80943a9c4cba80839"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-aarch64.tar.gz"
      sha256 "7e0d3736f015c04707e01899528495a6cb4221b3b9dc198eb78187c52403db78"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-x86_64.tar.gz"
      sha256 "2e62790aa90b395e2f7480dda11300e1ce3b50309686a9296e55ff4d7e9d7bf0"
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
