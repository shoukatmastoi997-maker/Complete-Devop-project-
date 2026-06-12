import React, { useState, useEffect } from 'react';
import './App.css';
import Login from './components/Login';
import Dashboard from './components/Dashboard';
import EmployeeList from './components/EmployeeList';
import EmployeeForm from './components/EmployeeForm';

function App() {
  const [token, setToken] = useState(localStorage.getItem('token') || null);
  const [currentPage, setCurrentPage] = useState('dashboard');

  useEffect(() => {
    if (token) {
      localStorage.setItem('token', token);
    } else {
      localStorage.removeItem('token');
    }
  }, [token]);

  if (!token) {
    return <Login setToken={setToken} />;
  }

  return (
    <div className="app">
      <nav className="navbar">
        <div className="navbar-container">
          <h1 className="logo">👨‍💼 Employee Portal</h1>
          <div className="nav-links">
            <button 
              className={`nav-btn ${currentPage === 'dashboard' ? 'active' : ''}`}
              onClick={() => setCurrentPage('dashboard')}
            >
              Dashboard
            </button>
            <button 
              className={`nav-btn ${currentPage === 'employees' ? 'active' : ''}`}
              onClick={() => setCurrentPage('employees')}
            >
              Employees
            </button>
            <button 
              className={`nav-btn ${currentPage === 'add' ? 'active' : ''}`}
              onClick={() => setCurrentPage('add')}
            >
              Add Employee
            </button>
            <button 
              className="nav-btn logout"
              onClick={() => {
                setToken(null);
                setCurrentPage('dashboard');
              }}
            >
              Logout
            </button>
          </div>
        </div>
      </nav>

      <main className="container">
        {currentPage === 'dashboard' && <Dashboard />}
        {currentPage === 'employees' && <EmployeeList setCurrentPage={setCurrentPage} />}
        {currentPage === 'add' && <EmployeeForm setCurrentPage={setCurrentPage} />}
        {currentPage === 'edit' && <EmployeeForm setCurrentPage={setCurrentPage} />}
      </main>
    </div>
  );
}

export default App;
