class AddDefaultToDoneInTasks < ActiveRecord::Migration[8.1]
  def change
    change_column_default :tasks, :done, false
    change_column_null :tasks, :done, false
  end
end
