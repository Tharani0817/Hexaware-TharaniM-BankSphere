
// =====================================================
// HEXAWARE DAY 05
// SET 03: HOSPITAL CLINICAL NOTES
// TASK 5: MONGODB 8.0
// =====================================================

use("HospitalRecordsDB");

// DROP OLD COLLECTION FOR CLEAN RECREATION

db.clinical_notes.drop();

// CREATE COLLECTION WITH VALIDATION

db.createCollection("clinical_notes", {
    validator: {
        $jsonSchema: {
            bsonType: "object",

            required: [
                "patient_id",
                "doctor_name",
                "diagnosis",
                "visit_date"
            ],

            properties: {
                patient_id: {
                    bsonType: "int"
                },

                doctor_name: {
                    bsonType: "string"
                },

                diagnosis: {
                    bsonType: "string"
                },

                visit_date: {
                    bsonType: "date"
                },

                prescription: {
                    bsonType: "string"
                },

                clinical_observations: {
                    bsonType: "object"
                },

                test_results: {
                    bsonType: "array"
                }
            }
        }
    },

    validationLevel: "strict",
    validationAction: "error"
});

// INSERT DOCUMENTS WITH TWO DIFFERENT SHAPES

db.clinical_notes.insertMany([

    // DOCUMENT SHAPE 1: BASIC CLINICAL NOTE

    {
        patient_id: 1,
        doctor_name: "Dr. Rajesh",
        diagnosis: "Hypertension",
        visit_date: ISODate("2026-12-01T09:00:00Z"),
        prescription: "Blood pressure medication",

        clinical_observations: {
            blood_pressure: "140/90",
            temperature: 98.6
        }
    },

    {
        patient_id: 2,
        doctor_name: "Dr. Priya",
        diagnosis: "Migraine",
        visit_date: ISODate("2026-12-02T09:00:00Z"),
        prescription: "Pain relief medication"
    },

    // DOCUMENT SHAPE 2: DETAILED CLINICAL NOTE

    {
        patient_id: 3,
        doctor_name: "Dr. Kumar",
        diagnosis: "Joint Pain",
        visit_date: ISODate("2026-12-03T09:00:00Z"),

        prescription: "Physiotherapy",

        clinical_observations: {
            pain_level: 7,
            affected_area: "Right knee",
            mobility: "Limited"
        },

        test_results: [
            {
                test_name: "X-Ray",
                result: "No fracture"
            },
            {
                test_name: "Blood Test",
                result: "Normal"
            }
        ]
    },

    {
        patient_id: 4,
        doctor_name: "Dr. Divya",
        diagnosis: "Fever",
        visit_date: ISODate("2026-12-04T09:00:00Z"),
        prescription: "Paracetamol",

        clinical_observations: {
            temperature: 101.2,
            symptoms: ["Fever", "Headache"]
        },

        test_results: [
            {
                test_name: "Blood Test",
                result: "Pending"
            }
        ]
    }

]);

// DISPLAY ALL CLINICAL NOTES

db.clinical_notes.find();

// QUERY BY DIAGNOSIS

db.clinical_notes.find({
    diagnosis: "Hypertension"
});

// QUERY ALL PATIENTS WITH FEVER

db.clinical_notes.find({
    diagnosis: "Fever"
});

print("Hospital clinical notes operations completed.");
