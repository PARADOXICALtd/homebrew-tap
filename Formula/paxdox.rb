class Paxdox < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paxdox-0.0.1.tar.gz"
  sha256 "9820d3ca25ab3be08f9dded94c68bc529a8621f3518336da8436c9a1429cb790"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "a4091c0ea62c5ce8c641cfe4cb3a1579ebd17821067011e5ac9800b009d1e80b"
  end

  depends_on "paradoxicaltd/tap/dox"

  def install
    bin.install "paxdox"
  end

  test do
    assert_match "paxdox #{version}", shell_output("#{bin}/paxdox")
  end
end
