# app/controllers/subscribers_controller.rb
class SubscribersController < ApplicationController
  allow_unauthenticated_access
  before_action :set_product

  def create
    if @product.subscribers.where(subscriber_params).first
      redirect_to @product, notice: "You already subscribed to this product"
    else
      @subscriber = @product.subscribers.build(subscriber_params)
      if @subscriber.save
        redirect_to @product, notice: "You are now subscribed."
      else
        render :new, notice: "Something went wrong."
    end
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def subscriber_params
    params.expect(subscriber: [ :email ])
  end
end
