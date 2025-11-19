class Tweet2sController < ApplicationController
  def index
    @tweet2s = Tweet2.all
  end

  def new
    @tweet2 = Tweet2.new
  end

  def create
    @tweet2 = Tweet2.new(tweet2_params)
    if @tweet2.save
      redirect_to tweet2s_path, notice: "野手の投稿を作成しました"
    else
      render :new
    end
  end

  def edit
    @tweet2 = Tweet2.find(params[:id])
  end

  def update
    @tweet2 = Tweet2.find(params[:id])
    if @tweet2.update(tweet2_params)
      redirect_to tweet2s_path, notice: "野手の投稿を更新しました"
    else
      render :edit
    end
  end

  def destroy
    @tweet2 = Tweet2.find(params[:id])
    @tweet2.destroy
    redirect_to tweet2s_path, notice: "野手の投稿を削除しました"
  end

  private

  def tweet2_params
    params.require(:tweet2).permit(:name, :explain, :example)
  end
end

