class Pdox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/pdox-0.0.1.tar.gz"
  sha256 "c9c2a14e6d41814eefa3db6ecdbca3e2950308e61091cc8651830e4ee175dfa0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "c6c8c9ecb393b25838f3b9866a88cd5fd0412dcdebe65cecc4eb647e901108f4"
  end

  depends_on "paradoxicaltd/tap/dox"

  def install
    bin.install "pdox"
  end

  test do
    assert_match "pdox #{version}", shell_output("#{bin}/pdox")
  end
end
