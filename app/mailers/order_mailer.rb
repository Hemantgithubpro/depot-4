class OrderMailer < ApplicationMailer
  default from: "Sam Ruby <depot@example.com>"
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.received.subject
  #
  def received(order)
    @order = order
    @first_image_urls = {}

    order.line_items.includes(product: { images_attachments: :blob }).each do |line_item|
      attach_main_image(line_item)
      attach_extra_images(line_item)
    end

    I18n.with_locale(order.user&.preferred_language || :en) do
      mail to: order.email, subject: default_i18n_subject
    end
  end

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.shipped.subject
  #
  def shipped(order)
    @order = order

    mail to: order.email, subject: "Pragmatic Store Order Shipped"
  end

  def all_orders(user)
    @user = user
    @orders = user.orders.includes(line_items: :product)
    @grand_total = @orders.sum(&:total_price)

    I18n.with_locale(user.preferred_language) do
      mail to: user.email_address, subject: default_i18n_subject
    end
  end

  private

  def attach_main_image(line_item)
    image = line_item.product.images.first
    return unless image

    image_name = image.filename.to_s
    # image_name = "#{image.id}_#{image.filename}"

    attachments.inline[image_name] = {
      mime_type: image.content_type,
      content: image.download
    }

    @first_image_urls[line_item.id] = attachments.inline[image_name].url
  end

  def attach_extra_images(line_item)
    line_item.product.images.drop(1).each do |image|
      attachments[image.filename.to_s] = {
        mime_type: image.content_type,
        content: image.download
      }
    end
  end
end
