//Query 2: Who are the users with a "watch" medical condition and need to be seen urgently?

db.medical.aggregate([
  {
    $match: {
      medical_conditions: "Watch"
    }
  },
  {
    $addFields: {  //converting date strings to date fields for sorting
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