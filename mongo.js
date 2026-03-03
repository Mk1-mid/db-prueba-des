// 1. Create the Audit Logs collection with basic validation
db.createCollection("audit_logs", {
   validator: {
      $jsonSchema: {
         bsonType: "object",
         required: ["action", "entity", "entity_id", "deleted_at", "details"],
         properties: {
            action: {
               bsonType: "string",
               description: "Must be a string and is required (e.g., DELETE)"
            },
            entity: {
               bsonType: "string",
               description: "The name of the table (e.g., Products)"
            },
            entity_id: {
               bsonType: "int",
               description: "The original ID from SQL"
            },
            deleted_at: {
               bsonType: "date",
               description: "Timestamp of the deletion"
            },
            details: {
               bsonType: "object",
               description: "JSON object with the data that was deleted"
            }
         }
      }
   }
});

// 2. Create an index for faster searching in Business Intelligence
db.audit_logs.createIndex({ "deleted_at": -1 });