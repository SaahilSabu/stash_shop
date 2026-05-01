module Admin
  class ProductsController < ApplicationController
    before_action :require_admin!

    def create
      product = Product.new(product_params)

      if product.save
        render json: product, status: :created
      else
        render json: { errors: product.errors.full_messages }, status: :unprocessable_entity
      end
    end

    def destroy
      product = Product.find(params[:id])
      # we should prefer soft deletion
      product.destroy
      head :no_content
    end

    private

    def product_params
      params.require(:product).permit(:name, :description, :price, :stock, :category_id)
    end
  end
end
