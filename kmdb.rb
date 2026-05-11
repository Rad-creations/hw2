# In this assignment, you'll be using the domain model from hw1 (found in the hw1-solution.sql file)
# to create the database structure for "KMDB" (the Kellogg Movie Database).
# The end product will be a report that prints the movies and the top-billed
# cast for each movie in the database.

# To run this file, run the following command at your terminal prompt:
# `rails runner kmdb.rb`

# Requirements/assumptions
#
# - There will only be three movies in the database – the three films
#   that make up Christopher Nolan's Batman trilogy.
# - Movie data includes the movie title, year released, MPAA rating,
#   and studio.
# - There are many studios, and each studio produces many movies, but
#   a movie belongs to a single studio.
# - An actor can be in multiple movies.
# - Everything you need to do in this assignment is marked with TODO!
# - Note rubric explanation for appropriate use of external resources.

# Rubric
#
# There are three deliverables for this assignment, all delivered within
# this repository and submitted via GitHub and Canvas:
# - Generate the models and migration files to match the domain model from hw1.
#   Table and columns should match the domain model. Execute the migration
#   files to create the tables in the database. (5 points)
# - Insert the "Batman" sample data using ruby code. Do not use hard-coded ids.
#   Delete any existing data beforehand so that each run of this script does not
#   create duplicate data. (5 points)
# - Query the data and loop through the results to display output similar to the
#   sample "report" below. (10 points)
# - You are welcome to use external resources for help with the assignment (including
#   colleagues, AI, internet search, etc). However, the solution you submit must
#   utilize the skills and strategies covered in class. Alternate solutions which
#   do not demonstrate an understanding of the approaches used in class will receive
#   significant deductions. Any concern should be raised with faculty prior to the due date.

# Submission
#
# - "Use this template" to create a brand-new "hw2" repository in your
#   personal GitHub account, e.g. https://github.com/<USERNAME>/hw2
# - Do the assignment, committing and syncing often
# - When done, commit and sync a final time before submitting the GitHub
#   URL for the finished "hw2" repository as the "Website URL" for the
#   Homework 2 assignment in Canvas

# Successful sample output is as shown:

# Movies
# ======
# Batman Begins          2005           PG-13  Warner Bros.
# The Dark Knight        2008           PG-13  Warner Bros.
# The Dark Knight Rises  2012           PG-13  Warner Bros.

# Top Cast
# ========
# Batman Begins          Christian Bale        Bruce Wayne
# Batman Begins          Michael Caine         Alfred
# Batman Begins          Liam Neeson           Ra's Al Ghul
# Batman Begins          Katie Holmes          Rachel Dawes
# Batman Begins          Gary Oldman           Commissioner Gordon
# The Dark Knight        Christian Bale        Bruce Wayne
# The Dark Knight        Heath Ledger          Joker
# The Dark Knight        Aaron Eckhart         Harvey Dent
# The Dark Knight        Michael Caine         Alfred
# The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
# The Dark Knight Rises  Christian Bale        Bruce Wayne
# The Dark Knight Rises  Gary Oldman           Commissioner Gordon
# The Dark Knight Rises  Tom Hardy             Bane
# The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
# The Dark Knight Rises  Anne Hathaway         Selina Kyle

# Represented by agent
# ====================
# Christian Bale

# Delete existing data, so you'll start fresh each time this script is run.
# Use `Model.destroy_all` code.
Role.destroy_all
Movie.destroy_all
Actor.destroy_all
Agent.destroy_all
Studio.destroy_all

# Generate models and tables, according to the domain model.
# (Done via `rails generate model` commands and `rails db:migrate` — see migrations in db/migrate/)

# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.

# Studios
warner_bros = Studio.create!(name: "Warner Bros.")

# Agents
ari_emanuel = Agent.create!(name: "Ari Emanuel")

# Movies
batman_begins = Movie.create!(
  title: "Batman Begins",
  year_released: 2005,
  rated: "PG-13",
  studio: warner_bros
)
dark_knight = Movie.create!(
  title: "The Dark Knight",
  year_released: 2008,
  rated: "PG-13",
  studio: warner_bros
)
dark_knight_rises = Movie.create!(
  title: "The Dark Knight Rises",
  year_released: 2012,
  rated: "PG-13",
  studio: warner_bros
)

# Actors (Christian Bale is the only one with an agent)
christian_bale       = Actor.create!(name: "Christian Bale", agent: ari_emanuel)
michael_caine        = Actor.create!(name: "Michael Caine")
liam_neeson          = Actor.create!(name: "Liam Neeson")
katie_holmes         = Actor.create!(name: "Katie Holmes")
gary_oldman          = Actor.create!(name: "Gary Oldman")
heath_ledger         = Actor.create!(name: "Heath Ledger")
aaron_eckhart        = Actor.create!(name: "Aaron Eckhart")
maggie_gyllenhaal    = Actor.create!(name: "Maggie Gyllenhaal")
tom_hardy            = Actor.create!(name: "Tom Hardy")
joseph_gordon_levitt = Actor.create!(name: "Joseph Gordon-Levitt")
anne_hathaway        = Actor.create!(name: "Anne Hathaway")

# Roles — Batman Begins
Role.create!(character_name: "Bruce Wayne",         movie: batman_begins, actor: christian_bale)
Role.create!(character_name: "Alfred",              movie: batman_begins, actor: michael_caine)
Role.create!(character_name: "Ra's Al Ghul",        movie: batman_begins, actor: liam_neeson)
Role.create!(character_name: "Rachel Dawes",        movie: batman_begins, actor: katie_holmes)
Role.create!(character_name: "Commissioner Gordon", movie: batman_begins, actor: gary_oldman)

# Roles — The Dark Knight
Role.create!(character_name: "Bruce Wayne",  movie: dark_knight, actor: christian_bale)
Role.create!(character_name: "Joker",        movie: dark_knight, actor: heath_ledger)
Role.create!(character_name: "Harvey Dent",  movie: dark_knight, actor: aaron_eckhart)
Role.create!(character_name: "Alfred",       movie: dark_knight, actor: michael_caine)
Role.create!(character_name: "Rachel Dawes", movie: dark_knight, actor: maggie_gyllenhaal)

# Roles — The Dark Knight Rises
Role.create!(character_name: "Bruce Wayne",         movie: dark_knight_rises, actor: christian_bale)
Role.create!(character_name: "Commissioner Gordon", movie: dark_knight_rises, actor: gary_oldman)
Role.create!(character_name: "Bane",                movie: dark_knight_rises, actor: tom_hardy)
Role.create!(character_name: "John Blake",          movie: dark_knight_rises, actor: joseph_gordon_levitt)
Role.create!(character_name: "Selina Kyle",         movie: dark_knight_rises, actor: anne_hathaway)

# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

# Query the movies data and loop through the results to display the movies output.
# joins(:studio) generates an explicit INNER JOIN — matches the hw1 SQL pattern
Movie.joins(:studio).each do |movie|
  puts "#{movie.title.ljust(23)}#{movie.year_released.to_s.ljust(15)}#{movie.rated.ljust(7)}#{movie.studio.name}"
end

# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

# Query the cast data and loop through the results to display the cast output for each movie.
# Query FROM roles with explicit INNER JOINs to movies and actors — matches the hw1 SQL pattern
Role.joins(:movie, :actor).each do |role|
  puts "#{role.movie.title.ljust(23)}#{role.actor.name.ljust(22)}#{role.character_name}"
end

# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""

# Query the actor data and loop through the results to display the agent's list of represented actors output.
# joins(:agent) generates an explicit INNER JOIN — only returns actors that have an agent
Actor.joins(:agent).each do |actor|
  puts actor.name
end