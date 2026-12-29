class P555dox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/p555dox-0.0.1.tar.gz"
  sha256 "4e49d996944427dacb74bc0aeec6b6c3a67bd2185421aff2bf13db6425170f32"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "c08073a9956424624424538b4568e6dbb5ea9927a65512e8fdc2180c505f5f53"
  end

  depends_on "paradoxicaltd/tap/dox"

  def install
    bin.install "p555dox"
  end

  test do
    assert_match "p555dox #{version}", shell_output("#{bin}/p555dox")
  end
end
