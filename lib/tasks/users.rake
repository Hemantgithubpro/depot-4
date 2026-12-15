namespace :users do
  desc "Promote a user to admin"
  task :make_admin, [ :email ] => :environment do |t, args|
    # bin/rails "users:make_admin[bob@bob.com]"
    email = args[:email].presence
    user = User.find_by!(email_address: email)
    user.update!(role: "admin")
    puts "Admin made: #{user.email_address}"
  end
end
