class P5dox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/p5dox-0.0.1.tar.gz"
  sha256 "c07967b9c70ba7cfb02fb2482d401d4b8559d5996768df3c51e640d10525cdfe"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "d5dff7f935e630ea0f8436900a7c7d3f7a37513c346751b194e3d3b0b48a1b03"
  end

  depends_on "paradoxicaltd/tap/dox"

  def install
    bin.install "p5dox"
  end

  test do
    assert_match "p5dox #{version}", shell_output("#{bin}/p5dox")
  end
end
