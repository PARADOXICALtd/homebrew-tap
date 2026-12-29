class Paxai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paxai-0.0.1.tar.gz"
  sha256 "9f9844c7a67146ecd32c5b07abe73764138353f67b481e985eca22d0b05c76e0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "0efcae473683278113d84d28cc2caaaca46a95ff56f5a5311da3a1428376dc31"
  end

  def install
    bin.install "paxai"
  end

  test do
    assert_match "paxai #{version}", shell_output("#{bin}/paxai")
  end
end
