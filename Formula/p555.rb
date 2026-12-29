class P555 < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/p555-0.0.1.tar.gz"
  sha256 "d155e7f582a149ff7e01620b45335f3b694236c2d2084c833ad468b13b717d90"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "3eb9a371a7bbde123d1687326d185e7e16068814f54ee63fac114758acea0824"
  end

  def install
    bin.install "p555"
  end

  test do
    assert_match "p555 #{version}", shell_output("#{bin}/p555")
  end
end
