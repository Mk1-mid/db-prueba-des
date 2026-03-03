const mongoose = require('mongoose');

const auditLogSchema = new mongoose.Schema({
    action:     { type: String, required: true },
    entity:     { type: String, required: true },
    entity_id:  { type: Number, required: true },
    deleted_at: { type: Date,   default: Date.now },
    details:    { type: Object, required: true }
});

module.exports = mongoose.model('AuditLog', auditLogSchema);
