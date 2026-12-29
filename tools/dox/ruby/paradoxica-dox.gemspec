Gem::Specification.new do |s|
  s.name = "paradoxica-dox"
  s.version = "0.0.1"
  s.summary = "Command-line tool from PARADOXICA Ltd: dox"
  s.authors = ["PARADOXICA Ltd"]
  s.homepage = "https://paradoxica.co.uk"
  s.license = "Nonstandard"
  s.required_ruby_version = ">= 3.0"
  s.metadata = { "source_code_uri" => "https://github.com/PARADOXICALtd/homebrew-tap" }
  s.files = ["exe/dox", "README.md", "LICENSE"]
  s.bindir = "exe"
  s.executables = ["dox"]
end
