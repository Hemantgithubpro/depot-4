task port_legacy_products: :environment do
  category = Category.first
  abort "No categories found" if category.nil?

  Product.where(category_id: nil).update_all(category_id: category.id)
  Category.reset_counters(category.id, :products)
end
