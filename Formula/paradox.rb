class Paradox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paradox-0.0.1.tar.gz"
  sha256 "6903120c37a0613b633687ce231b845d143500c619edc4f1ec51cc41b094b876"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "d3f4e01b94ecb04ff48aa685fde60e8b79668816b012d9f3b3fc13b5ddb9dea2"
  end

  def install
    bin.install "paradox"
  end

  test do
    assert_match "paradox #{version}", shell_output("#{bin}/paradox")
  end
end
