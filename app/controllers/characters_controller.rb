class CharactersController < ApplicationController
  def index
    @query = params[:name]
    @characters = @query.present? ? Character.search(@query) : []
    @error = "Please enter a search term." if @query.blank?
    @error = "No results found." if @query.present? && @characters.empty?
  end

  def details
    @character = Character.find(params[:id])
  end
end
