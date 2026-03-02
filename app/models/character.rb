class Character
  include HTTParty
  base_uri "https://rickandmortyapi.com/api"

  def self.search(name)
    response = get("/character/?name=#{CGI.escape(name)}")
    json = JSON.parse(response.body)
    json["results"] || []
  rescue StandardError
    []
  end

  def self.find(id)
    response = get("/character/#{id}")
    JSON.parse(response.body)
  end
end
