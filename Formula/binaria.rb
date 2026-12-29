class Binaria < Formula
  desc "Identify build output formats with a utility from Pax Binaria"
  homepage "https://paradoxica.co.uk/pax/"
  url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads/binaria-0.0.2.tar.gz"
  sha256 "1c25663d66256b4f2fd3952bfc2e9c021f0ad809b947dd59ff811b639900dfe2"
  license :cannot_represent

  bottle do
    root_url "https://github.com/PARADOXICALtd/homebrew-tap/releases/download/downloads"
    sha256 cellar: :any_skip_relocation, all: "692341105e6fe0eda20b94f83c394888c8bb84e02d5c7bc96a94416074109de1"
  end

  def install
    bin.install "binaria"
  end

  test do
    assert_match "binaria #{version}", shell_output("#{bin}/binaria --version")
  end
end
