  task list: :environment do
    Product.all.each do |product|
      puts product.title
    end
  end
