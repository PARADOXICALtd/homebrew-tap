class Paxbinaria < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/paxbinaria-0.0.1.tar.gz"
  sha256 "e8b2cfe3fccefabccbc6affa0213c76e89a8b7d1629e9ce93072c9494eb2f46e"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "a24e24b8462602cf8c835acf30222d025daf1101806791e259365d316785dc1f"
  end

  def install
    bin.install "paxbinaria"
  end

  test do
    assert_match "paxbinaria #{version}", shell_output("#{bin}/paxbinaria")
  end
end
