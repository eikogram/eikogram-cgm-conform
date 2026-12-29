# frozen_string_literal: true

require_relative "lib/eikogram/cgm_conform/version"

all_files_in_git = Dir.chdir(File.expand_path(__dir__)) do
  `git ls-files -z`.split("\x0")
end

Gem::Specification.new do |spec|
  spec.name = "eikogram-cgm-conform"
  spec.version = Eikogram::CgmConform::VERSION
  spec.authors = ["Ribose Inc."]
  spec.email = ["open.source@ribose.com"]

  spec.summary = "CGM conformance lens: WebCGM 2.1 profile validation."
  spec.description = <<~HEREDOC
    Eikogram::CgmConform is the standalone conformance lens for CGM
    (ISO/IEC 8632). It validates a metafile against the WebCGM 2.1 profile
    over the typed Eikogram::Cgm model, and renders the findings as
    lens_core diagnostics v1.
  HEREDOC
  spec.homepage = "https://github.com/eikogram/eikogram-cgm-conform"
  spec.license = "BSD-3-Clause"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.adoc"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = all_files_in_git
    .reject { |f| f.match(%r{\A(?:test|features|bin|\.)/}) }

  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "eikogram-cgm", "~> 0.1"
  spec.add_dependency "lens_core", "~> 0.1"
end
