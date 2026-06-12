import React, { useState, useEffect } from 'react';
import axios from 'axios';

function EmployeeForm({ setCurrentPage }) {
  const [formData, setFormData] = useState({
    name: '',
    email: '',
    department: '',
    designation: ''
  });
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [success, setSuccess] = useState('');
  const [isEditing, setIsEditing] = useState(false);
  const [employeeId, setEmployeeId] = useState(null);

  useEffect(() => {
    const editingId = localStorage.getItem('editingEmployeeId');
    if (editingId) {
      fetchEmployee(editingId);
      setEmployeeId(editingId);
      setIsEditing(true);
      localStorage.removeItem('editingEmployeeId');
    }
  }, []);

  const fetchEmployee = async (id) => {
    try {
      const token = localStorage.getItem('token');
      const response = await axios.get(`/api/employees/${id}`, {
        headers: { Authorization: `Bearer ${token}` }
      });
      setFormData({
        name: response.data.name,
        email: response.data.email,
        department: response.data.department,
        designation: response.data.designation
      });
    } catch (err) {
      setError('Failed to load employee data');
    }
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData(prev => ({
      ...prev,
      [name]: value
    }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    setSuccess('');
    setLoading(true);

    try {
      const token = localStorage.getItem('token');
      
      if (isEditing) {
        await axios.put(`/api/employees/${employeeId}`, formData, {
          headers: { Authorization: `Bearer ${token}` }
        });
        setSuccess('Employee updated successfully!');
      } else {
        await axios.post('/api/employees', formData, {
          headers: { Authorization: `Bearer ${token}` }
        });
        setSuccess('Employee added successfully!');
        setFormData({ name: '', email: '', department: '', designation: '' });
      }

      setTimeout(() => {
        setCurrentPage('employees');
      }, 1500);
    } catch (err) {
      setError(err.response?.data?.message || 'Failed to save employee');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="employee-form-section">
      <h2>{isEditing ? '✏️ Edit Employee' : '➕ Add New Employee'}</h2>

      {error && <div className="error-message">{error}</div>}
      {success && <div className="success-message">{success}</div>}

      <form onSubmit={handleSubmit} className="employee-form">
        <div className="form-row">
          <div className="form-group">
            <label htmlFor="name">Employee Name *</label>
            <input
              type="text"
              id="name"
              name="name"
              placeholder="e.g., Ali Khan"
              value={formData.name}
              onChange={handleChange}
              required
            />
          </div>

          <div className="form-group">
            <label htmlFor="email">Email *</label>
            <input
              type="email"
              id="email"
              name="email"
              placeholder="e.g., ali@gmail.com"
              value={formData.email}
              onChange={handleChange}
              required
            />
          </div>
        </div>

        <div className="form-row">
          <div className="form-group">
            <label htmlFor="department">Department *</label>
            <input
              type="text"
              id="department"
              name="department"
              placeholder="e.g., IT, HR, Finance"
              value={formData.department}
              onChange={handleChange}
              required
            />
          </div>

          <div className="form-group">
            <label htmlFor="designation">Designation *</label>
            <input
              type="text"
              id="designation"
              name="designation"
              placeholder="e.g., DevOps Engineer, Manager"
              value={formData.designation}
              onChange={handleChange}
              required
            />
          </div>
        </div>

        <div className="form-actions">
          <button type="submit" className="btn-primary" disabled={loading}>
            {loading ? 'Saving...' : isEditing ? 'Update Employee' : 'Add Employee'}
          </button>
          <button 
            type="button" 
            className="btn-secondary"
            onClick={() => setCurrentPage('employees')}
          >
            Cancel
          </button>
        </div>
      </form>
    </div>
  );
}

export default EmployeeForm;
