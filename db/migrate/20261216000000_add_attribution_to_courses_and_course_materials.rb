class AddAttributionToCoursesAndCourseMaterials < ActiveRecord::Migration[7.1]
  def change
    add_column :course_materials, :attribution, :string
    add_column :courses, :attribution, :string
  end
end
