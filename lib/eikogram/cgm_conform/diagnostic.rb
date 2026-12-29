# frozen_string_literal: true

module Eikogram
  module CgmConform
    # One typed WebCGM profile diagnostic with the byte offset of the
    # offending element (or 0 for document-level findings).
    Diagnostic = Data.define(:code, :severity, :offset, :message) do
      def to_s
        "#{severity} at byte #{offset}: #{message}"
      end
    end
  end
end
