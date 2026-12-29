# frozen_string_literal: true

begin
  require "lens_core"
rescue LoadError => e
  raise Eikogram::CgmConform::Error,
        "Eikogram::CgmConform.validate requires lens_core: #{e.message}"
end

require "eikogram/cgm_conform/lens_citations"

module Eikogram
  module CgmConform
    # Adapts the internal WebCGM profile findings to LensCore diagnostics v1.
    module LensReport
      PROFILE_ID = "webcgm-2.1"

      class << self
        def call(validation_report, timestamp: nil)
          citations = LensCitations.profile
          LensCore::Report.new(
            producer: LensCore::Producer.new(
              name: "eikogram-cgm-conform", version: VERSION,
            ),
            profile: LensCore::Profile.new(id: PROFILE_ID,
                                           citations: citations),
            valid: validation_report.valid?, timestamp: timestamp,
            diagnostics: validation_report.diagnostics.map do |diagnostic|
              convert(diagnostic, citations)
            end
          )
        end

        private

        def convert(diagnostic, profile_citations)
          code = diagnostic.code.to_s
          LensCore::Diagnostic.new(
            severity: diagnostic.severity.to_s,
            kind: code,
            requirement_id: "webcgm.#{code}",
            message: utf8(diagnostic.message),
            citations: profile_citations,
            context: { "code" => code, "offset" => diagnostic.offset },
            location: LensCore::Location.binary(
              byte_offset: diagnostic.offset,
            ),
          )
        end

        # Elements may carry binary strings; LensCore requires UTF-8 text.
        def utf8(value)
          value.dup.force_encoding(Encoding::UTF_8).scrub
        end
      end
    end
  end
end
