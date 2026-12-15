namespace :users do
  desc "Send all of the users a consolidated email of all of his orders and items"
  task send_orders: :environment do
    User.find_each do |user|
      next if user.orders.empty?

      OrderMailer.all_orders(user).deliver_later
      puts "Email queued for #{user.email_address}"
    end
  end
end
