class Atch < Formula
  desc "Lightweight terminal session manager (macOS-compatible fork of mobydeck/atch)"
  homepage "https://github.com/DonaldoDes/atch"
  license "MIT"

  head "https://github.com/DonaldoDes/atch.git", branch: "main"

  def install
    system "make"
    bin.install "atch"
  end

  test do
    assert_match "atch", shell_output("#{bin}/atch --version 2>&1", 1)
  end
end
