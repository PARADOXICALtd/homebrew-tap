class Paradoxica < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paradoxica-0.0.1.tar.gz"
  sha256 "3c6dc44d8a976dffb8d7ea19ff4650463c8dbb4897033b10d98a023c8df06898"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "cde6d337ab92964da59739fa3c2a706ccc26c4dacb69fe3f7e2fbbe2a71c864c"
  end

  def install
    bin.install "paradoxica"
  end

  test do
    assert_match "paradoxica #{version}", shell_output("#{bin}/paradoxica")
  end
end
