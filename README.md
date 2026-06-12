# Employee Management Portal - Comprehensive Documentation

## 📋 Project Overview

A full-stack Employee Management Portal built with:
- **Frontend**: React.js with responsive UI
- **Backend**: Node.js + Express REST APIs
- **Database**: MongoDB with persistent storage
- **Infrastructure**: Kubernetes with automated scaling

## 🏗️ Project Structure

```
.
├── my-app/
│   ├── server.js                 # Express backend with all APIs
│   ├── package.json              # Backend dependencies
│   ├── dockerfile                # Backend Docker image
│   ├── mongo.yaml               # (Legacy) MongoDB config
│   ├── client/                  # React frontend
│   │   ├── src/
│   │   │   ├── App.js           # Main app component
│   │   │   ├── App.css          # Styling
│   │   │   ├── index.js         # Entry point
│   │   │   └── components/
│   │   │       ├── Login.js     # Login page
│   │   │       ├── Dashboard.js # Dashboard with stats
│   │   │       ├── EmployeeList.js  # Employee CRUD
│   │   │       └── EmployeeForm.js  # Add/Edit employee
│   │   ├── public/
│   │   │   └── index.html       # HTML template
│   │   └── package.json         # Frontend dependencies
│   └── index.html               # (Legacy) HTML
│
├── k8s/                         # Kubernetes configurations
│   ├── backend-deployment.yaml   # Backend deployment with service
│   ├── frontend-deployment.yaml  # Frontend deployment with service
│   ├── mongodb-statefulset.yaml  # MongoDB stateful deployment
│   ├── config-secrets.yaml       # ConfigMap and Secrets
│   ├── ingress-network.yaml      # Ingress and network policies
│   ├── hpa.yaml                  # Horizontal Pod Autoscaler
│   └── (legacy files)
│
├── docker-compose.yml           # Local development setup
├── dockerfile                   # (Alternative) Full stack Docker
├── nginx.conf                   # Nginx configuration
├── Makefile                     # Make commands
├── deploy.sh                    # Kubernetes deployment script
└── setup.sh                     # Local setup script
```

## 🚀 Quick Start

### Option 1: Local Development with Docker Compose

```bash
# Clone/navigate to project
cd d:\devop

# Run setup
bash setup.sh

# Or manually:
docker-compose up -d

# Access:
# - Frontend: http://localhost:3001
# - Backend: http://localhost:3000
```

### Option 2: Kubernetes Deployment

```bash
cd d:\devop

# Deploy to Kubernetes
bash deploy.sh

# Or manually:
kubectl apply -f k8s/config-secrets.yaml
kubectl apply -f k8s/mongodb-statefulset.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/ingress-network.yaml
kubectl apply -f k8s/hpa.yaml

# Port forward to access
kubectl port-forward svc/frontend 3001:80 &
kubectl port-forward svc/backend 3000:3000 &

# Access: http://localhost:3001
```

## 📊 Backend APIs

### Authentication
- **POST** `/api/login` - Login user
  ```json
  {
    "email": "user@example.com",
    "password": "password"
  }
  ```
  Response: `{ token, user }`

### Employee Management
- **GET** `/api/employees` - Get all employees
- **GET** `/api/employees/:id` - Get single employee
- **POST** `/api/employees` - Create employee
  ```json
  {
    "name": "Ali Khan",
    "email": "ali@gmail.com",
    "department": "IT",
    "designation": "DevOps Engineer"
  }
  ```
- **PUT** `/api/employees/:id` - Update employee
- **DELETE** `/api/employees/:id` - Delete employee

### Dashboard
- **GET** `/api/dashboard` - Get statistics
  ```json
  {
    "totalEmployees": 10,
    "activeEmployees": 8,
    "departmentCount": 3,
    "departments": ["IT", "HR", "Finance"]
  }
  ```

### Health Check
- **GET** `/health` - Service health status

## 🎨 Frontend Features

### Pages
1. **Login Page**
   - Email and password authentication
   - Auto-create account on first login (for demo)
   - JWT token management

2. **Dashboard**
   - Total employees count
   - Active employees count
   - Department statistics
   - Department list

3. **Employee List**
   - View all employees
   - Edit employee
   - Deactivate/Activate employee
   - Delete employee
   - Responsive table design

4. **Add/Edit Employee**
   - Form for employee details
   - Name, email, department, designation
   - Validation and error handling
   - Success notifications

## 🗄️ Database Schema

### Users Collection
```javascript
{
  _id: ObjectId,
  email: String (unique),
  password: String (hashed),
  createdAt: Date
}
```

### Employees Collection
```javascript
{
  _id: ObjectId,
  name: String,
  email: String (unique),
  department: String,
  designation: String,
  active: Boolean (default: true),
  createdAt: Date,
  updatedAt: Date
}
```

## 🐳 Docker Commands

```bash
# Build images
docker build -t employee-backend:latest -f my-app/dockerfile .
docker build -t employee-frontend:latest -f Dockerfile.frontend my-app/client

# Docker Compose
docker-compose up -d           # Start all services
docker-compose down            # Stop all services
docker-compose logs -f         # View logs
docker-compose ps              # Check status

# View specific service logs
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mongodb
```

## ☸️ Kubernetes Commands

```bash
# Deploy
kubectl apply -f k8s/

# Check status
kubectl get deployments
kubectl get pods
kubectl get svc

# View logs
kubectl logs -f deployment/employee-backend
kubectl logs -f deployment/employee-frontend
kubectl logs -f statefulset/mongodb

# Port forward
kubectl port-forward svc/frontend 3001:80
kubectl port-forward svc/backend 3000:3000

# Scale deployments
kubectl scale deployment employee-backend --replicas=3
kubectl scale deployment employee-frontend --replicas=3

# Delete deployment
kubectl delete -f k8s/

# Watch resources
kubectl get pods -w
kubectl get events -w
```

## 🔐 Security Features

1. **Authentication**
   - JWT token-based authentication
   - bcryptjs password hashing
   - 24-hour token expiration

2. **Middleware**
   - Token verification on protected routes
   - CORS enabled for frontend communication

3. **Kubernetes**
   - Network policies for pod-to-pod communication
   - Resource limits and requests
   - Health checks (liveness and readiness probes)
   - Container security context

4. **Database**
   - MongoDB with authentication
   - Username/password protection
   - Persistent volumes for data

## 📈 Scaling & Monitoring

### Horizontal Pod Autoscaling
- Backend HPA: 2-5 replicas (70% CPU, 80% Memory threshold)
- Frontend HPA: 2-5 replicas (75% CPU, 85% Memory threshold)

### Health Checks
- Liveness probes to detect dead containers
- Readiness probes to detect when app is ready
- Custom `/health` endpoint

### Resource Limits
- Backend: 100m-500m CPU, 128Mi-512Mi Memory
- Frontend: 50m-200m CPU, 64Mi-256Mi Memory
- MongoDB: 100m-500m CPU, 256Mi-1Gi Memory

## 🔧 Environment Variables

### Backend
```
MONGODB_URI=mongodb://mongodb:27017/employee_db
JWT_SECRET=your-secret-key
NODE_ENV=production
PORT=3000
```

### Frontend
```
REACT_APP_API_URL=http://localhost:3000
```

## 📝 Default Credentials

For testing/demo purposes:
```
Email: any@example.com
Password: any password
```

**Note**: First login automatically creates the user account.

## 🚨 Troubleshooting

### Backend won't connect to MongoDB
```bash
# Check MongoDB is running
docker-compose logs mongodb

# Check connection string in environment variables
echo $MONGODB_URI

# Verify network connectivity
kubectl logs -f statefulset/mongodb
```

### Frontend can't reach Backend
```bash
# Check backend service
kubectl get svc backend

# Check proxy configuration in nginx
cat nginx.conf

# Verify CORS is enabled in backend
# Already configured in server.js
```

### Kubernetes deployment issues
```bash
# Describe pod for errors
kubectl describe pod <pod-name>

# Check events
kubectl get events --sort-by='.lastTimestamp'

# Check resource availability
kubectl top nodes
kubectl top pods
```

## 📦 Dependencies

### Backend
- express: Web framework
- mongoose: MongoDB ODM
- bcryptjs: Password hashing
- jsonwebtoken: JWT authentication
- cors: Cross-origin support

### Frontend
- react: UI framework
- react-router-dom: Routing
- axios: HTTP client

## 🎯 Key Features Implemented

✅ User authentication with JWT
✅ Employee CRUD operations
✅ Dashboard with statistics
✅ Responsive UI design
✅ MongoDB integration
✅ Kubernetes deployment ready
✅ Docker Compose for development
✅ Auto-scaling with HPA
✅ Health checks and monitoring
✅ Network policies
✅ Ingress configuration
✅ Persistent storage

## 📞 Support

For issues or questions, check:
1. Application logs: `docker-compose logs` or `kubectl logs`
2. Health endpoint: `curl http://localhost:3000/health`
3. MongoDB connection: Verify connection string and authentication
4. Frontend API calls: Check browser console (F12)
