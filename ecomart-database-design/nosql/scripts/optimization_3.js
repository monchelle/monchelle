//Query 3 Optimization

// Checking stats before optimization

db.fitness_trackers.explain("executionStats").find(
    {},
)
.sort({ "Average Battery Life (in days)": -1 })

// Optimizing with an index on Average battery life and some projection

db.fitness_trackers.createIndex({ "Average Battery Life (in days)": -1 })

// Checking stats after optimization

db.fitness_trackers.explain("executionStats").find(
    {},
    {
        _id: 0,
        "Brand Name": 1,
        "Model Name": 1,
        "Average Battery Life (in days)": 1
    }
)
.sort({ "Average Battery Life (in days)": -1 })