import React, { useState, useEffect } from 'react';
import axios from 'axios';

function EmployeeList({ setCurrentPage }) {
  const [employees, setEmployees] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [editingId, setEditingId] = useState(null);

  useEffect(() => {
    fetchEmployees();
  }, []);

  const fetchEmployees = async () => {
    try {
      const token = localStorage.getItem('token');
      const response = await axios.get('/api/employees', {
        headers: { Authorization: `Bearer ${token}` }
      });
      setEmployees(response.data);
      setError('');
    } catch (err) {
      setError('Failed to load employees');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = async (id) => {
    if (window.confirm('Are you sure you want to delete this employee?')) {
      try {
        const token = localStorage.getItem('token');
        await axios.delete(`/api/employees/${id}`, {
          headers: { Authorization: `Bearer ${token}` }
        });
        setEmployees(employees.filter(emp => emp._id !== id));
        setError('');
      } catch (err) {
        setError('Failed to delete employee');
        console.error(err);
      }
    }
  };

  const handleToggleStatus = async (id, currentStatus) => {
    try {
      const token = localStorage.getItem('token');
      const employee = employees.find(emp => emp._id === id);
      const response = await axios.put(
        `/api/employees/${id}`,
        { ...employee, active: !currentStatus },
        { headers: { Authorization: `Bearer ${token}` } }
      );
      setEmployees(employees.map(emp => emp._id === id ? response.data.employee : emp));
    } catch (err) {
      setError('Failed to update employee status');
      console.error(err);
    }
  };

  if (loading) return <div className="loading">Loading...</div>;

  return (
    <div className="employees-section">
      <h2>👥 Employee List</h2>
      
      {error && <div className="error-message">{error}</div>}

      {employees.length === 0 ? (
        <p className="no-data">No employees found. Add one to get started!</p>
      ) : (
        <div className="table-responsive">
          <table className="employees-table">
            <thead>
              <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Department</th>
                <th>Designation</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              {employees.map(emp => (
                <tr key={emp._id} className={!emp.active ? 'inactive' : ''}>
                  <td>{emp.name}</td>
                  <td>{emp.email}</td>
                  <td>{emp.department}</td>
                  <td>{emp.designation}</td>
                  <td>
                    <span className={`status-badge ${emp.active ? 'active' : 'inactive'}`}>
                      {emp.active ? '✅ Active' : '❌ Inactive'}
                    </span>
                  </td>
                  <td>
                    <button 
                      className="btn-small btn-edit"
                      onClick={() => {
                        localStorage.setItem('editingEmployeeId', emp._id);
                        setEditingId(emp._id);
                      }}
                    >
                      Edit
                    </button>
                    <button 
                      className="btn-small btn-toggle"
                      onClick={() => handleToggleStatus(emp._id, emp.active)}
                      title={emp.active ? 'Deactivate' : 'Activate'}
                    >
                      {emp.active ? 'Deactivate' : 'Activate'}
                    </button>
                    <button 
                      className="btn-small btn-delete"
                      onClick={() => handleDelete(emp._id)}
                    >
                      Delete
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}

export default EmployeeList;
