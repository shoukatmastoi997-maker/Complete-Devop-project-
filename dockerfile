# Stage 1: Build Frontend
FROM node:18-alpine AS frontend-builder
WORKDIR /app/client
COPY my-app/client/package*.json ./
RUN npm install
COPY my-app/client ./
RUN npm run build

# Stage 2: Build Backend
FROM node:18-alpine
WORKDIR /app

# Copy backend dependencies and files
COPY my-app/package*.json ./
RUN npm install --production

# Copy built frontend to backend public folder
COPY --from=frontend-builder /app/client/build ./public

# Copy backend source
COPY my-app/server.js ./

# Expose port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000/health', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# Start application
CMD ["node", "server.js"]
