# frozen_string_literal: true

# Copies the legacy `new_course` (AT&T) flag into the `attribution` enum.
# `new_course` is left in place until this has run everywhere.
#
# update_all is deliberate: re-validating every record (titles, summaries, etc.)
# could fail on legacy data and is irrelevant to this backfill.
# rubocop:disable Rails/SkipsModelValidations
class BackfillAttributionFromNewCourse < ActiveRecord::Migration[7.1]
  def up
    CourseMaterial.unscoped.where(new_course: true).update_all(attribution: 'att')
    Course.unscoped.where(new_course: true).update_all(attribution: 'att')
  end

  def down
    CourseMaterial.unscoped.where(attribution: 'att').update_all(attribution: nil)
    Course.unscoped.where(attribution: 'att').update_all(attribution: nil)
  end
end
# rubocop:enable Rails/SkipsModelValidations
