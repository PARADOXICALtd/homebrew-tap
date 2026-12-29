class Doxpax < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/doxpax-0.0.1.tar.gz"
  sha256 "1143873257fba09bb53d9d1c25efe09f14beacf2ea5a48c27149a6bd0a019d0b"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "ab6bf5045d8822ffb224f732902cb0c5caf9bdc24c73dceb82072f53bac0ac4a"
  end

  def install
    bin.install "doxpax"
  end

  test do
    assert_match "doxpax #{version}", shell_output("#{bin}/doxpax")
  end
end
