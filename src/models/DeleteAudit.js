const mongoose = require('mongoose');

const deleteAuditSchema = new mongoose.Schema({
    action: { type: String, enum: ['DELETE'], default: 'DELETE' },
    entity_type: { type: String, required: true },
    entity_id: { type: Number, required: true },
    entity_data: { type: Object, required: true },
    deleted_by: { type: String, default: 'system' },
    timestamp: { type: Date, default: Date.now, index: true },
    reason: { type: String, default: 'deleted' }
});

module.exports = mongoose.model('DeleteAudit', deleteAuditSchema);
