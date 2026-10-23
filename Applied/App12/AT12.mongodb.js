// File Name: AT12.mongodb.js
// Student ID: 36606936
// Student Name: Haoran Qin
// Tutor:
// Last Modified: 23 October 2026

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// Do not use .pretty() in your code, it is not required
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username
use("hqin0023");

// List all collections
db.getCollectionNames();

// Drop at_dronerental collection
// The AT12 task specifies the collection name at_dronerent.
db.at_dronerent.drop();

// Create at_dronerental collection and add documents
// Run from Applied/App12 so output.json resolves to the supplied data file.
const documents = JSON.parse(require("fs").readFileSync("output.json", "utf8"));
db.at_dronerent.insertMany(documents);

// Show all documents added
db.at_dronerent.find();

//Show all drones manufactured by DJI Da-Jiang Innovations which have
//a carrying capacity less than 4kg. Display the drone id, type model,
//type manufacturer, cost per hour and carrying capacity in your output.

db.at_dronerent.find(
    {
        "type.manufacturer": "DJI Da-Jiang Innovations",
        "carrying_capacity": { "$lt": 4 }
    },
    {
        "_id": 0,
        "drone_id": 1,
        "type.model": 1,
        "type.manufacturer": 1,
        "cost_per_hour": 1,
        "carrying_capacity": 1
    }
);

// End script - DO NOT REMOVE
