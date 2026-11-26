# Written by scripts/homebrew-formula.sh in canmogol/jharness.dev; edits here are replaced at the next release.
class Jharness < Formula
  desc "Terminal coding agent whose model acts only through sandboxed JavaScript"
  homepage "https://github.com/canmogol/jharness.dev"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/canmogol/jharness.dev/releases/download/v0.0.1/jharness-macos-aarch64.tar.gz"
      sha256 "a22ca38051a8a176a58fcce9549b904ea7785c78a354c2e661d6207229d78ad4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/canmogol/jharness.dev/releases/download/v0.0.1/jharness-linux-amd64.tar.gz"
      sha256 "76934367388cc4cbeb2552aad848596abb41468ad443a072dc205046d3d51c70"
    end
    on_arm do
      url "https://github.com/canmogol/jharness.dev/releases/download/v0.0.1/jharness-linux-aarch64.tar.gz"
      sha256 "9060222a7f1bea0df1a32da6db6928745559e4874fd39f9481d8c4740ef2aa05"
    end
  end

  def install
    bin.install "jharness"
  end

  test do
    assert_match "jharness #{version}", shell_output("#{bin}/jharness --version")
  end
end
