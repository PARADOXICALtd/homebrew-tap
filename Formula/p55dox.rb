class P55dox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/p55dox-0.0.1.tar.gz"
  sha256 "052e57be010153d283c75aa5248026b1345f8442de9e72bbbed266c5f1284fda"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "9a475d59885166f3f6fedb38f46b7ec7749a183490e41bcb4fc40961937b1ede"
  end

  depends_on "paradoxicaltd/tap/dox"

  def install
    bin.install "p55dox"
  end

  test do
    assert_match "p55dox #{version}", shell_output("#{bin}/p55dox")
  end
end
