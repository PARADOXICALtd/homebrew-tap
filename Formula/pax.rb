class Pax < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/pax-0.0.1.tar.gz"
  sha256 "c1bf2d977f5fa9a2a25858963a36dd9da1c4112cdaf750dddd9e76d44026bc0e"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "e421b19b9bba79b574f0c07d97c6b392d878ac750edc59cd20e32941daf78d6f"
  end

  def install
    bin.install "pax-binaria"
  end

  test do
    assert_match "pax #{version}", shell_output("#{bin}/pax-binaria")
  end
end
