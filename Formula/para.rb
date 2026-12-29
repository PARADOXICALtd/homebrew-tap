class Para < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/para-0.0.1.tar.gz"
  sha256 "4ee2fc05041da0d88ecbcc21507a5089a98a7e2cb16285ab5fbaae136124e3b2"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "5903a417edd15a5cc1b8ade5657c9b2e485f7880cc5832cd6ac8332cbe80f0c8"
  end

  def install
    bin.install "para"
  end

  test do
    assert_match "para #{version}", shell_output("#{bin}/para")
  end
end
