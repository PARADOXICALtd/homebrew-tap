class Paradoxicai < Formula
  desc "Command-line tool from PARADOXICA Ltd"
  homepage "https://paradoxica.co.uk"
  url "https://github.com/PARADOXICALtd/homebrew-tap/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "688fc820d1e17eb4e4695de360f86c953d5f46b50ae112ca643bceabf49c0b8d"
  license :cannot_represent

  def install
    bin.install "src/paradoxicai"
  end

  test do
    assert_match "paradoxicai 0.0.1", shell_output("#{bin}/paradoxicai")
  end
end
