# Marks a record as provided by a partner organization (AT&T, Apple, ...).
# A record can have at most one attribution; nil means none.
module Attributable
  extend ActiveSupport::Concern

  ATTRIBUTIONS = { att: 'att', apple: 'apple' }.freeze

  # Text shown on course cards in the ERB listings. Attributions without an
  # entry show no text.
  ATTRIBUTION_TEXT_KEYS = { 'att' => 'home.att_course_attribution' }.freeze

  ATTRIBUTION_SELECT_OPTIONS = [['None', ''], ['AT&T', 'att'], ['Apple', 'apple']].freeze

  included do
    enum :attribution, ATTRIBUTIONS, prefix: :provided_by, validate: { allow_nil: true }
  end

  def attributed?
    attribution.present?
  end

  def attribution_text
    key = ATTRIBUTION_TEXT_KEYS[attribution]
    key && I18n.t(key)
  end
end
