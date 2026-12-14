//Query 1: Which devices have a rating of 2 or less?

db.fitness_trackers.find(
  {
    "Rating (Out of 5)": { $lte: 2 }
  }
)