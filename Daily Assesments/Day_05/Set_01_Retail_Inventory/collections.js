
// =====================================================
// HEXAWARE DAY 05
// SET 01: RETAIL INVENTORY AND PRODUCT REVIEWS
// TASK 5: MONGODB OPERATIONS
// MONGODB 8.0
// =====================================================

// Select database
use("RetailInventoryDB");

// Create collection with JSON Schema validation

db.createCollection("reviews", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "sku",
                "customer_name",
                "rating",
                "review_text",
                "review_date"
            ],
            properties: {
                sku: {
                    bsonType: "string"
                },
                customer_name: {
                    bsonType: "string"
                },
                rating: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5
                },
                review_text: {
                    bsonType: "string"
                },
                review_date: {
                    bsonType: "date"
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});

// INSERT MANY

db.reviews.insertMany([
    {
        sku: "P101",
        customer_name: "Arun",
        rating: 5,
        review_text: "Excellent laptop performance",
        review_date: new Date("2026-10-01")
    },
    {
        sku: "P102",
        customer_name: "Priya",
        rating: 4,
        review_text: "Good mouse quality",
        review_date: new Date("2026-10-02")
    },
    {
        sku: "P103",
        customer_name: "Kavin",
        rating: 5,
        review_text: "Comfortable keyboard",
        review_date: new Date("2026-10-03")
    },
    {
        sku: "P104",
        customer_name: "Divya",
        rating: 3,
        review_text: "Average monitor quality",
        review_date: new Date("2026-10-04")
    },
    {
        sku: "P105",
        customer_name: "Rahul",
        rating: 4,
        review_text: "Good router speed",
        review_date: new Date("2026-10-05")
    }
]);

// FIND ALL REVIEWS

db.reviews.find();

// FIND REVIEWS WITH RATING 5

db.reviews.find({
    rating: 5
});

// UPDATE ONE REVIEW

db.reviews.updateOne(
    { sku: "P101" },
    {
        $set: {
            review_text: "Excellent laptop with great battery life",
            rating: 5
        }
    }
);

// DELETE ONE REVIEW

db.reviews.deleteOne({
    sku: "P104"
});

// DISPLAY FINAL REVIEWS

db.reviews.find();
