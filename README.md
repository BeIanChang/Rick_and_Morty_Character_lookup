# Assignment 3 - Rick and Morty Character Search

## Overview
This Rails app searches the Rick and Morty API and displays results in a table.
Click any character to view details.

## Requirements
- Ruby 4.0+ (Homebrew Ruby recommended)
- Bundler
- Rails 8.1+

## Run Locally
```bash
cd assignment3
export PATH="/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"
bundle install
rails s
```
Then open:
- http://localhost:3000
- http://localhost:3000/?name=rick

## Heroku Deployment
```bash
bundle lock --add-platform x86_64-linux
heroku create
heroku buildpacks:set heroku/ruby
git add .
git commit -m "Assignment 3 complete"
git push heroku main
heroku open
```

## Heroku Link
- https://powerful-plateau-53813-1ec339ff3804.herokuapp.com/

## Notes
- Search is required (use the `name` query parameter).
- API: https://rickandmortyapi.com/api/character
