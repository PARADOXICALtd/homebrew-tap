class Paradoxicai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paradoxicai-0.0.1.tar.gz"
  sha256 "394a327d75dd96f9e6d96798295a7b618c4fa718ffc207f5ca1d801c81821190"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "63f6eef7ce96ce5ec172e491ab0978244b43afe249974693631cd27a59068ab5"
  end

  def install
    bin.install "paradoxicai"
  end

  test do
    assert_match "paradoxicai #{version}", shell_output("#{bin}/paradoxicai")
  end
end
