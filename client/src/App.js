import React, { useState, useEffect } from 'react';
import axios from 'axios';
import './App.css';
import ItemForm from './components/ItemForm';
import ItemList from './components/ItemList';

function App() {
  const [items, setItems] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  const API_URL = process.env.REACT_APP_API_URL || '/api';

  // Fetch items from server
  useEffect(() => {
    fetchItems();
  }, []);

  const fetchItems = async () => {
    setLoading(true);
    setError(null);
    try {
      const response = await axios.get(`${API_URL}/items`);
      setItems(response.data);
    } catch (err) {
      setError('Failed to fetch items');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  // Add new item
  const handleAddItem = async (name, description) => {
    try {
      const response = await axios.post(`${API_URL}/items`, { name, description });
      setItems([response.data, ...items]);
    } catch (err) {
      setError('Failed to add item');
      console.error(err);
    }
  };

  // Update item
  const handleUpdateItem = async (id, name, description) => {
    try {
      const response = await axios.put(`${API_URL}/items/${id}`, { name, description });
      setItems(items.map(item => item._id === id ? response.data : item));
    } catch (err) {
      setError('Failed to update item');
      console.error(err);
    }
  };

  // Delete item
  const handleDeleteItem = async (id) => {
    try {
      await axios.delete(`${API_URL}/items/${id}`);
      setItems(items.filter(item => item._id !== id));
    } catch (err) {
      setError('Failed to delete item');
      console.error(err);
    }
  };

  return (
    <div className="app">
      <header className="header">
        <h1>MERN Stack Application</h1>
        <p>Deployed on Microsoft Azure</p>
      </header>

      <main className="container">
        <div className="content">
          <section className="form-section">
            <h2>Add New Item</h2>
            <ItemForm onAddItem={handleAddItem} />
          </section>

          <section className="items-section">
            <h2>Items List</h2>
            {error && <div className="error-message">{error}</div>}
            {loading && <div className="loading">Loading...</div>}
            {!loading && items.length === 0 && (
              <p className="empty-message">No items yet. Add one to get started!</p>
            )}
            {!loading && items.length > 0 && (
              <ItemList 
                items={items}
                onUpdateItem={handleUpdateItem}
                onDeleteItem={handleDeleteItem}
              />
            )}
          </section>
        </div>
      </main>

      <footer className="footer">
        <p>&copy; 2026 MERN Stack App. Hosted on Azure.</p>
      </footer>
    </div>
  );
}

export default App;
