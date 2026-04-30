class ProductsController < ApplicationController
  def index
    @products = Product.page(params[:page]).per(10)
    # we dont need to show all product columns also lets use pagination here
    # render json: @products

    render json: {
      data: @products.map do |p|
        {
          name: p.name,
          price: p.price,
          stock: p.stock,
          description: p.description
        }
      end,
      meta: {
        current_page: @products.current_page,
        next_page: @products.next_page,
        prev_page: @products.prev_page,
        total_pages: @products.total_pages,
        total_count: @products.total_count
      }
    }
  end

  def show
    @product = Product.find(params[:id])
    render json: {
      name: @product.name,
      price: @product.price,
      stock: @product.stock,
      description: @product.description
    }
  end

  def search
    @products = Product.search(params[:q]).page(params[:page]).per(10)
    render json: {
      data: @products.map do |p|
        {
          name: p.name,
          price: p.price,
          stock: p.stock,
          description: p.description
        }
      end,
      meta: {
        current_page: @products.current_page,
        next_page: @products.next_page,
        prev_page: @products.prev_page,
        total_pages: @products.total_pages,
        total_count: @products.total_count
      }
    }
  end
end
