class HappyEval < Formula
  desc "Fast, dependency-free pure-Rust replacement for hap.py and rtg vcfeval"
  homepage "https://thomasvangurp.github.io/happy-eval-rs/"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-aarch64.tar.gz"
      sha256 "daec85037044114cc726c582762b150cec9bb6848375c0c3192fd1f31c885771"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-macos-x86_64.tar.gz"
      sha256 "bb578bb0514abbf01664c65763f5b5d34cfc4635c917be52429f15cebcee50bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-aarch64.tar.gz"
      sha256 "a1d5dc23e775a20cd27a3be5375a002e45a76a537cece9c8a37dfcb09eea7dea"
    end
    on_intel do
      url "https://github.com/thomasvangurp/happy-eval-rs/releases/download/v#{version}/happy-eval-linux-x86_64.tar.gz"
      sha256 "4eda3328d13fb23cddde02cee949ef9ac9f78d86ab0c82cb794cd38f5d31b9bc"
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
