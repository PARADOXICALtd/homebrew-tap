class Binaria < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/binaria-0.0.1.tar.gz"
  sha256 "75a0b9e94023c6141fc651f1449f75864b54e6153a41ce16cca9c36999aa1f9e"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "53b48ca71ac4a2c158344db921594ba70e5a2c696449edb074fbc4fb9c49d735"
  end

  def install
    bin.install "binaria"
  end

  test do
    assert_match "binaria #{version}", shell_output("#{bin}/binaria")
  end
end
