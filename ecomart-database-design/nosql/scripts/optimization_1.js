// Query 1 Optimization

// Checking stats before optimization

db.fitness_trackers.explain("executionStats").find(
  {
    "Rating (Out of 5)": { $lte: 2 }
  }
)

// Optimizing with an index

db.fitness_trackers.createIndex(
    { "Rating (Out of 5)": 1 }
)

// Checking stats after optimization

db.fitness_trackers.explain("executionStats").find(
  {
    "Rating (Out of 5)": { $lte: 2 }
  }
)