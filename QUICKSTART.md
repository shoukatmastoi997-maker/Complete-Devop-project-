# Quick Start Guide - Employee Management Portal

## 📌 Prerequisites

- Docker & Docker Compose installed
- Node.js 18+ (for local development)
- Kubernetes cluster (for K8s deployment)
- kubectl configured (for K8s deployment)

---

## 🚀 Option 1: Run Locally with Docker Compose (Recommended for Quick Testing)

### Step 1: Navigate to project
```bash
cd d:\devop
```

### Step 2: Start all services
```bash
docker-compose up -d
```

This will start:
- MongoDB (port 27017)
- Backend API (port 3000)
- Frontend (port 3001)

### Step 3: Access the application
```
🌐 Frontend: http://localhost:3001
🔌 Backend: http://localhost:3000
```

### Step 4: Test login
```
Email: any@email.com
Password: anything
```

### Step 5: Common Docker commands
```bash
# View logs
docker-compose logs -f

# Stop services
docker-compose down

# View status
docker-compose ps

# Restart
docker-compose restart
```

---

## ⚙️ Option 2: Deploy to Kubernetes

### Step 1: Prepare images
```bash
# Option A: Build locally
docker build -t employee-backend:latest -f my-app/dockerfile .
docker build -t employee-frontend:latest Dockerfile.frontend .

# Option B: Or use pre-built images from Docker Hub
# (Update image names in k8s yaml files)
```

### Step 2: Deploy to Kubernetes
```bash
# Deploy all resources
bash deploy.sh

# Or manually deploy step by step:
kubectl apply -f k8s/config-secrets.yaml
kubectl apply -f k8s/mongodb-statefulset.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/ingress-network.yaml
kubectl apply -f k8s/hpa.yaml
```

### Step 3: Port forward to access
```bash
# Terminal 1: Frontend
kubectl port-forward svc/frontend 3001:80

# Terminal 2: Backend
kubectl port-forward svc/backend 3000:3000
```

### Step 4: Access application
```
🌐 Frontend: http://localhost:3001
🔌 Backend: http://localhost:3000
```

---

## 📚 Key Features

✅ **Authentication**: JWT-based login system
✅ **Employee CRUD**: Create, Read, Update, Delete operations
✅ **Dashboard**: View statistics and analytics
✅ **Responsive UI**: Works on desktop and mobile
✅ **Cloud-Native**: Kubernetes ready with auto-scaling
✅ **Monitoring**: Health checks and readiness probes
✅ **Production Ready**: Environment-based configuration

---

## 🔍 Troubleshooting

### Issue: Can't access frontend
```bash
# Check container is running
docker-compose ps

# Check logs
docker-compose logs frontend

# Try rebuilding
docker-compose down -v
docker-compose up -d
```

### Issue: Backend API not responding
```bash
# Check backend container
docker-compose logs backend

# Verify MongoDB connection
docker-compose logs mongodb

# Check health endpoint
curl http://localhost:3000/health
```

### Issue: MongoDB connection failed
```bash
# Check if MongoDB is starting
docker-compose logs mongodb

# Wait a bit longer (MongoDB takes time to start)
sleep 10

# Try restarting
docker-compose restart mongodb
```

### Issue: Kubernetes pods not starting
```bash
# Check pod status
kubectl get pods

# Describe problematic pod
kubectl describe pod <pod-name>

# Check events
kubectl get events

# View logs
kubectl logs deployment/employee-backend
```

---

## 📁 Project Structure Quick Reference

```
d:\devop/
├── my-app/                    # Backend + Frontend
│   ├── server.js             # Express backend
│   ├── package.json          # Backend dependencies
│   ├── dockerfile            # Backend Docker image
│   └── client/               # React frontend
│       ├── src/              # React source
│       └── package.json      # Frontend dependencies
├── k8s/                       # Kubernetes configs
├── docker-compose.yml         # Local development setup
├── README.md                  # Full documentation
├── API.md                     # API documentation
├── QUICKSTART.md              # This file
└── Makefile                   # Make commands
```

---

## 🎯 Common Tasks

### Add a new employee
1. Go to "Add Employee" page
2. Fill in: Name, Email, Department, Designation
3. Click "Add Employee"
4. You'll see it in the Employee List

### Edit an employee
1. Go to "Employees" page
2. Find the employee and click "Edit"
3. Update details and click "Update Employee"

### Delete an employee
1. Go to "Employees" page
2. Find the employee and click "Delete"
3. Confirm deletion

### View statistics
1. Click "Dashboard" in navigation
2. See total employees, active employees, departments

### Deactivate an employee (instead of deleting)
1. Go to "Employees" page
2. Click "Deactivate" button
3. Employee will show as inactive but data is preserved

---

## 📊 API Endpoints Quick Reference

```
Authentication
  POST   /api/login                    - Login user

Employees
  GET    /api/employees               - Get all
  GET    /api/employees/:id           - Get one
  POST   /api/employees               - Create
  PUT    /api/employees/:id           - Update
  DELETE /api/employees/:id           - Delete

Dashboard
  GET    /api/dashboard               - Get stats

Health
  GET    /health                      - Health check
```

See [API.md](API.md) for full API documentation.

---

## 🔐 Security Notes

- Passwords are hashed using bcryptjs
- JWT tokens expire after 24 hours
- All API endpoints (except login) require authentication
- MongoDB has authentication enabled
- Kubernetes has network policies

**For Production:**
- Change JWT_SECRET in k8s/config-secrets.yaml
- Change MongoDB password
- Use HTTPS/TLS certificates
- Update Ingress hostname
- Use strong passwords

---

## 📞 Need Help?

1. **Check logs**: `docker-compose logs` or `kubectl logs`
2. **Read documentation**: See README.md and API.md
3. **Test endpoint**: `curl http://localhost:3000/health`
4. **Review code**: Check server.js and component files
5. **Check browser console**: F12 → Console tab for frontend errors

---

## 🎓 Learning Resources

### Backend Development
- Express.js: https://expressjs.com
- Mongoose: https://mongoosejs.com
- JWT: https://jwt.io

### Frontend Development
- React: https://react.dev
- React Router: https://reactrouter.com
- Axios: https://axios-http.com

### DevOps
- Docker: https://docker.com
- Kubernetes: https://kubernetes.io
- Docker Compose: https://docs.docker.com/compose

---

## 🚀 Next Steps

1. ✅ Get the application running locally
2. ✅ Add some sample employees
3. ✅ Test all CRUD operations
4. ✅ Deploy to Kubernetes
5. ✅ Configure your own domain
6. ✅ Set up monitoring and logging
7. ✅ Connect to external database (optional)

---

## 📝 Notes

- Default demo login: Email: anything, Password: anything
- First login creates user account automatically
- All timestamps are in UTC
- Data persists in volumes (survives container restart)
- MongoDB uses local storage (K8s uses PersistentVolume)

---

Last Updated: 2024-01-15
Employee Management Portal v1.0
