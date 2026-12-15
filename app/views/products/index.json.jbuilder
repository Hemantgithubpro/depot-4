json.array! @products do |product|
  json.name product.title
  json.category_name product.category ? product.category.name : ""
  # json.category_name product.category.name if product.category.present?
end
