class Dox5 < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/dox5-0.0.1.tar.gz"
  sha256 "874ba35a1d222e56be70ca8f88e69e3e9ccd2536da146cea37f3dc59114e0f60"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "77797ab7b92626d3baf8a143423a8e7a122b9f21cbc840f05891695ea421ef80"
  end

  def install
    bin.install "dox5"
  end

  test do
    assert_match "dox5 #{version}", shell_output("#{bin}/dox5")
  end
end
