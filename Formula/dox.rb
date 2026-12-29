class Dox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/dox-0.0.1.tar.gz"
  sha256 "d22be7e826db7db32a02776d5e4cbc68d5049966b8c11596d73a8b7ded9ea2a1"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "f63669b5afc3af70c87693509db970ab1680418256193e81cc6c0860a14b8ce8"
  end

  def install
    bin.install "dox"
  end

  test do
    assert_match "dox #{version}", shell_output("#{bin}/dox")
  end
end
