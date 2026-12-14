// Query 3: Which devices have the longest average battery life?

db.fitness_trackers.find(
    {},
)
.sort({ "Average Battery Life (in days)": -1 })