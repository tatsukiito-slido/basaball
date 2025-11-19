class SearchController < ApplicationController
  def all
    keyword = params[:search]

    # それぞれのモデルで検索
    @tweets   = Tweet.where("name LIKE ? OR explain LIKE ? OR example LIKE ?", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%")
    @tweet2s  = Tweet2.where("name LIKE ? OR explain LIKE ? OR example LIKE ?", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%")
    @tweet3s  = Tweet3.where("name LIKE ? OR explain LIKE ? OR example LIKE ?", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%")
    @tweet4s  = Tweet4.where("name LIKE ? OR explain LIKE ? OR example LIKE ?", "%#{keyword}%", "%#{keyword}%", "%#{keyword}%")
  end
end
