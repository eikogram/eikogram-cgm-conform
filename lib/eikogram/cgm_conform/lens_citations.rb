# frozen_string_literal: true

require "lens_core"
require "eikogram/cgm_conform/lens_citations"

module Eikogram
  module CgmConform
    # Citations for the WebCGM 2.1 profile.
    module LensCitations
      WEBCGM_URI = "https://www.w3.org/TR/WebCGM21/"

      class << self
        def profile
          [LensCore::Citation.new(
            uri: WEBCGM_URI,
            label: "WebCGM 2.1 (W3C Recommendation 17 December 2008)",
          )].freeze
        end
      end
    end
  end
end
