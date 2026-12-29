Gem::Specification.new do |s|
  s.name = "paradoxica-cli"
  s.version = "0.0.1"
  s.summary = "Find the Homebrew install command for a PARADOXICA Ltd. tool"
  s.authors = ["PARADOXICA Ltd"]
  s.homepage = "https://paradoxica.co.uk"
  s.license = "Nonstandard"
  s.required_ruby_version = ">= 3.0"
  s.metadata = { "source_code_uri" => "https://github.com/PARADOXICALtd/homebrew-tap" }
  s.files = ["exe/paradoxica-cli", "README.md", "LICENSE", "tools.txt"]
  s.bindir = "exe"
  s.executables = ["paradoxica-cli"]
end
