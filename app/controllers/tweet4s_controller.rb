class Tweet4sController < ApplicationController
  def index
    @tweet4s = Tweet4.all
  end

  def show
    @tweet4 = Tweet4.find(params[:id])
  end

  def new
    @tweet4 = Tweet4.new
  end

  def create
    @tweet4 = Tweet4.new(tweet4_params)
    if @tweet4.save
      redirect_to tweet4s_path, notice: "投稿を作成しました"
    else
      render :new
    end
  end

  def edit
    @tweet4 = Tweet4.find(params[:id])
  end

  def update
    @tweet4 = Tweet4.find(params[:id])
    if @tweet4.update(tweet4_params)
      redirect_to tweet4_path(@tweet4), notice: "投稿を更新しました"
    else
      render :edit
    end
  end

  def destroy
    @tweet4 = Tweet4.find(params[:id])
    @tweet4.destroy
    redirect_to tweet4s_path, notice: "投稿を削除しました"
  end

  private

  def tweet4_params
    params.require(:tweet4).permit(:name, :explain, :example)
  end
end

