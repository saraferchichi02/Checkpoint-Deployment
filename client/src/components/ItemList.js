import React, { useState } from 'react';
import './ItemList.css';

function ItemList({ items, onUpdateItem, onDeleteItem }) {
  const [editingId, setEditingId] = useState(null);
  const [editName, setEditName] = useState('');
  const [editDescription, setEditDescription] = useState('');

  const handleEdit = (item) => {
    setEditingId(item._id);
    setEditName(item.name);
    setEditDescription(item.description || '');
  };

  const handleSave = async (id) => {
    await onUpdateItem(id, editName, editDescription);
    setEditingId(null);
  };

  const handleCancel = () => {
    setEditingId(null);
  };

  const formatDate = (dateString) => {
    return new Date(dateString).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric'
    });
  };

  return (
    <div className="item-list">
      {items.map((item) => (
        <div key={item._id} className="item-card">
          {editingId === item._id ? (
            <div className="item-edit">
              <input
                type="text"
                value={editName}
                onChange={(e) => setEditName(e.target.value)}
                className="edit-input"
              />
              <textarea
                value={editDescription}
                onChange={(e) => setEditDescription(e.target.value)}
                className="edit-textarea"
                rows="3"
              />
              <div className="edit-buttons">
                <button onClick={() => handleSave(item._id)} className="save-btn">
                  Save
                </button>
                <button onClick={handleCancel} className="cancel-btn">
                  Cancel
                </button>
              </div>
            </div>
          ) : (
            <div className="item-content">
              <div className="item-header">
                <h3>{item.name}</h3>
                <span className="item-date">{formatDate(item.createdAt)}</span>
              </div>
              {item.description && <p className="item-description">{item.description}</p>}
              <div className="item-actions">
                <button
                  onClick={() => handleEdit(item)}
                  className="edit-btn"
                >
                  Edit
                </button>
                <button
                  onClick={() => onDeleteItem(item._id)}
                  className="delete-btn"
                >
                  Delete
                </button>
              </div>
            </div>
          )}
        </div>
      ))}
    </div>
  );
}

export default ItemList;
