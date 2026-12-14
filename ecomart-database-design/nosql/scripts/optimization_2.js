//Query 2 Optimization

// Checking stats before optimization

db.medical.explain("executionStats").aggregate([
  {
    $match: {
      medical_conditions: "Watch"
    }
  },
  {
    $addFields: {
      appointmentDate: {
        $dateFromString: {
          dateString: "$last_appointment_date",
          format: "%m/%d/%Y"
        }
      }
    }
  },
  {
    $sort: {
      appointmentDate: 1
    }
  }
])

// Optimizing using projection, only display top 20 names and last appointments

db.medical.aggregate([
  {
    $match: {
      medical_conditions: "Watch"
    }
  },
  {
    $addFields: {
      appointmentDate: {
        $dateFromString: {
          dateString: "$last_appointment_date",
          format: "%m/%d/%Y"
        }
      }
    }
  },
  {
    $sort: {
      appointmentDate: 1
    }
  },
  {
    $project: {
      _id: 0,
      name: 1,
      last_appointment_date: 1
    }
  },
  {
    $limit: 20
  }
])

// Checking stats after optimization

db.medical.explain("executionStats").aggregate([
  {
    $match: {
      medical_conditions: "Watch"
    }
  },
  {
    $addFields: {
      appointmentDate: {
        $dateFromString: {
          dateString: "$last_appointment_date",
          format: "%m/%d/%Y"
        }
      }
    }
  },
  {
    $sort: {
      appointmentDate: 1
    }
  },
  {
    $project: {
      _id: 0,
      name: 1,
      last_appointment_date: 1
    }
  },
  {
    $limit: 20
  }
])