# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

require 'open-uri'
require 'json'

puts "Cleaning database..."
Bookmark.destroy_all
List.destroy_all
Movie.destroy_all

puts "Fetching movies from TMDB API..."

# Le Wagon proxy for TMDB API
base_url = "https://tmdb.lewagon.com"
image_base_url = "https://image.tmdb.org/t/p/original"

# Fetch multiple pages of top rated movies (each page has 20 movies)
pages_to_fetch = 2  # Change this to get more movies (2 pages = 40 movies)

movies_data = []

pages_to_fetch.times do |i|
  page = i + 1
  url = "#{base_url}/movie/top_rated?page=#{page}"
  response = URI.open(url).read
  json = JSON.parse(response)
  movies_data.concat(json["results"])
  puts "Fetched page #{page}..."
end

puts "Creating movies..."

movies_data.each do |movie_data|
  # Build poster URL (poster_path comes as "/abc123.jpg")
  poster_url = movie_data["poster_path"] ? "#{image_base_url}#{movie_data["poster_path"]}" : nil

  Movie.create!(
    title: movie_data["title"],
    overview: movie_data["overview"],
    poster_url: poster_url,
    rating: movie_data["vote_average"]
  )
end

puts "Created #{Movie.count} movies!"
