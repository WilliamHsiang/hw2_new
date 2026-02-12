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
# TODO!

Role.destroy_all
Actor.destroy_all
Movie.destroy_all
Studio.destroy_all
Agent.destroy_all

# Generate models and tables, according to the domain model.
# TODO!

# rails generate model Studio 
# rails generate model Movie
# rails generate model Actor
# rails generate model Role
# rails generate model Agent 

# rails db:migrate

# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.
# TODO!

# Studio
warner_bros = Studio.new
warner_bros["name"] = "Warner Bros."
warner_bros.save

# Movies
batman_begins = Movie.new
batman_begins["title"] = "Batman Begins"
batman_begins["year_released"] = 2005
batman_begins["rated"] = "PG-13"
batman_begins.studio = warner_bros
batman_begins.save

the_dark_knight = Movie.new
the_dark_knight["title"] = "The Dark Knight"
the_dark_knight["year_released"] = 2008
the_dark_knight["rated"] = "PG-13"
the_dark_knight.studio = warner_bros
the_dark_knight.save

the_dark_knight_rises = Movie.new
the_dark_knight_rises["title"] = "The Dark Knight Rises"
the_dark_knight_rises["year_released"] = 2012
the_dark_knight_rises["rated"] = "PG-13"
the_dark_knight_rises.studio = warner_bros
the_dark_knight_rises.save

# Agent
christian_bale_agent = Agent.new
christian_bale_agent["name"] = "William Morris Endeavor"
christian_bale_agent.save

# Actors
christian_bale = Actor.new
christian_bale["name"] = "Christian Bale"
christian_bale.agent = christian_bale_agent
christian_bale.save

michael_caine = Actor.new
michael_caine["name"] = "Michael Caine"
michael_caine.save

liam_neeson = Actor.new
liam_neeson["name"] = "Liam Neeson"
liam_neeson.save

katie_holmes = Actor.new
katie_holmes["name"] = "Katie Holmes"
katie_holmes.save

gary_oldman = Actor.new
gary_oldman["name"] = "Gary Oldman"
gary_oldman.save

heath_ledger = Actor.new
heath_ledger["name"] = "Heath Ledger"
heath_ledger.save

aaron_eckhart = Actor.new
aaron_eckhart["name"] = "Aaron Eckhart"
aaron_eckhart.save

maggie_gyllenhaal = Actor.new
maggie_gyllenhaal["name"] = "Maggie Gyllenhaal"
maggie_gyllenhaal.save

tom_hardy = Actor.new
tom_hardy["name"] = "Tom Hardy"
tom_hardy.save

joseph_gordon_levitt = Actor.new
joseph_gordon_levitt["name"] = "Joseph Gordon-Levitt"
joseph_gordon_levitt.save

anne_hathaway = Actor.new
anne_hathaway["name"] = "Anne Hathaway"
anne_hathaway.save

# Roles

# Batman Begins
role1 = Role.new
role1.movie = batman_begins
role1.actor = christian_bale
role1["character_name"] = "Bruce Wayne"
role1.save

role2 = Role.new
role2.movie = batman_begins
role2.actor = michael_caine
role2["character_name"] = "Alfred"
role2.save

role3 = Role.new
role3.movie = batman_begins
role3.actor = liam_neeson
role3["character_name"] = "Ra's Al Ghul"
role3.save

role4 = Role.new
role4.movie = batman_begins
role4.actor = katie_holmes
role4["character_name"] = "Rachel Dawes"
role4.save

role5 = Role.new
role5.movie = batman_begins
role5.actor = gary_oldman
role5["character_name"] = "Commissioner Gordon"
role5.save

# The Dark Knight
role6 = Role.new
role6.movie = the_dark_knight
role6.actor = christian_bale
role6["character_name"] = "Bruce Wayne"
role6.save

role7 = Role.new
role7.movie = the_dark_knight
role7.actor = heath_ledger
role7["character_name"] = "Joker"
role7.save

role8 = Role.new
role8.movie = the_dark_knight
role8.actor = aaron_eckhart
role8["character_name"] = "Harvey Dent"
role8.save

role9 = Role.new
role9.movie = the_dark_knight
role9.actor = michael_caine
role9["character_name"] = "Alfred"
role9.save

role10 = Role.new
role10.movie = the_dark_knight
role10.actor = maggie_gyllenhaal
role10["character_name"] = "Rachel Dawes"
role10.save

# The Dark Knight Rises
role11 = Role.new
role11.movie = the_dark_knight_rises
role11.actor = christian_bale
role11["character_name"] = "Bruce Wayne"
role11.save

role12 = Role.new
role12.movie = the_dark_knight_rises
role12.actor = gary_oldman
role12["character_name"] = "Commissioner Gordon"
role12.save

role13 = Role.new
role13.movie = the_dark_knight_rises
role13.actor = tom_hardy
role13["character_name"] = "Bane"
role13.save

role14 = Role.new
role14.movie = the_dark_knight_rises
role14.actor = joseph_gordon_levitt
role14["character_name"] = "John Blake"
role14.save

role15 = Role.new
role15.movie = the_dark_knight_rises
role15.actor = anne_hathaway
role15["character_name"] = "Selina Kyle"
role15.save

# Agents
ari_emanuel = Agent.new
ari_emanuel["name"] = "Ari Emanuel"
ari_emanuel.save

# UPDATE actors SET agent_id = 1 WHERE id = 1; -- Christian Bale
christian_bale.agent = ari_emanuel
christian_bale.save


# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

# Query the movies data and loop through the results to display the movies output.
# TODO!

movies = Movie.includes(:studio).order(:year_released)

for movie in movies
  title = movie["title"].ljust(22)
  year  = movie["year_released"].to_s.ljust(14)
  rated = movie["rated"].ljust(6)
  studio_name = movie.studio["name"]

  puts "#{title}#{year}#{rated}#{studio_name}"
end

# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

# Query the cast data and loop through the results to display the cast output for each movie.
# TODO!

roles = Role.joins(:movie, :actor).order("movies.year_released ASC, roles.id ASC")

for role in roles
  movie_title = role.movie["title"].ljust(22)
  actor_name  = role.actor["name"].ljust(20)
  character   = role["character_name"]

  puts "#{movie_title}#{actor_name}#{character}"
end

# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""

# Query the actor data and loop through the results to display the agent's list of represented actors output.
# TODO!

represented_actors = Actor.joins(:agent).where(agents: { name: "Ari Emanuel" }).order(:id)

for actor in represented_actors
  puts actor["name"]
end