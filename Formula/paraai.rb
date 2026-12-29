class Paraai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paraai-0.0.1.tar.gz"
  sha256 "ed499ee71568d3b9cdb5154720d0947545a52d462120ad06acca4630174c99d6"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "8d494bd5847b5b6a14878e21713d8ab9260d55512bf1920cc6aec9eb31c6f433"
  end

  def install
    bin.install "paraai"
  end

  test do
    assert_match "paraai #{version}", shell_output("#{bin}/paraai")
  end
end
