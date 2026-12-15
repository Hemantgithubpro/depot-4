# basic task
task :hello do
  puts "Hello world"
end

# task with dependency
task welcome: :hello do
  puts "Welcome"
end
