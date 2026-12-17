class MoveAddressToUserOwnership < ActiveRecord::Migration[8.1]
  def change
    remove_reference :users, :address, foreign_key: true
    add_reference :addresses, :user, foreign_key: true
  end
end
