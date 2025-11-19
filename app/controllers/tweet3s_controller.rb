class Tweet3sController < ApplicationController
  def index
    @tweet3s = Tweet3.all
  end

  def new
    @tweet3 = Tweet3.new
  end

  def create
    @tweet3 = Tweet3.new(tweet3_params)
    if @tweet3.save
      redirect_to action: "index"
    else
      redirect_to action: "new"
    end
  end

  def edit
    @tweet3 = Tweet3.find(params[:id])
  end

  def update
    @tweet3 = Tweet3.find(params[:id])
    if @tweet3.update(tweet3_params)
      redirect_to action: "index"
    else
      render :edit
    end
  end

  def destroy
    @tweet3 = Tweet3.find(params[:id])
    @tweet3.destroy
    redirect_to action: "index"
  end

  private

  def tweet3_params
    params.require(:tweet3).permit(:name, :explain, :example)
  end
end

