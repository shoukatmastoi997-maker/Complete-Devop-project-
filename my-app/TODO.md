# TODO - Employee Management Portal

## Step 1: Align backend REST endpoints with requirements
- Update `server.js` so routes are exactly:
  - `POST /login`
  - `GET /employees`, `GET /employees/:id`
  - `POST /employees`, `PUT /employees/:id`
  - `DELETE /employees/:id`
- Keep auth enforcement for employee CRUD.

## Step 2: Implement/replace frontend with React
- Create React app inside `my-app/` (or `src/` + `public/`).
- Add pages/components:
  - Login (Email, Password)
  - Dashboard: Total Employees, Active Employees, Department Count, Employee CRUD UI
- CRUD UI must call backend REST APIs.

## Step 3: Build + serve React from Express
- Update `server.js` to serve React static files in production.
- Update `dockerfile` + `package.json` scripts to build React during image build.

## Step 4: Kubernetes/Helm compatibility check
- Ensure Node service port and ingress match.
- Ensure Mongo connection env vars match k8s service name/credentials.

## Step 5: Smoke tests
- `POST /login` returns token
- CRUD operations succeed
- Dashboard metrics match data

