# frozen_string_literal: true

require "eikogram/cgm"
require "eikogram/cgm_conform/version"

module Eikogram
  # The standalone WebCGM 2.1 conformance lens: profile diagnostics over the
  # typed CGM model, rendered as lens_core diagnostics v1.
  #
  # The lens is a read-only view over the CGM model: it accepts a parsed
  # +Eikogram::Cgm::Document+ or metafile octets (binary or clear text) and
  # reads the elements through the format model; it never modifies the
  # document.
  module CgmConform
    # Raised when the lens cannot produce a report (lens_core missing).
    class Error < StandardError; end

    autoload :Diagnostic, "eikogram/cgm_conform/diagnostic"
    autoload :Validation, "eikogram/cgm_conform/validation"
    autoload :Validator, "eikogram/cgm_conform/validator"
    autoload :LensReport, "eikogram/cgm_conform/lens_report"
    autoload :LensCitations, "eikogram/cgm_conform/lens_citations"

    class << self
      # Validate a CGM metafile against the WebCGM 2.1 profile and return a
      # +LensCore::Report+.
      #
      # +input+ is an +Eikogram::Cgm::Document+ or the metafile octets (binary
      # or clear text). +timestamp+ is caller-supplied and never defaulted.
      def validate(input, timestamp: nil)
        Validator.call(input, timestamp: timestamp)
      end
    end
  end
end
