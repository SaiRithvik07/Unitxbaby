# Multi-stage Dockerfile for Unitxbaby (Vite frontend + Express server)
FROM node:20-alpine AS builder
WORKDIR /app

# Copy root and server package manifests
COPY package*.json ./
COPY server/package*.json ./server/

# Install frontend dev deps and server deps for build
RUN npm ci
RUN cd server && npm ci

# Copy source and build the frontend
COPY . .
RUN npm run build

### Production image
FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production

# Copy server and built frontend
COPY --from=builder /app/server ./server
COPY --from=builder /app/dist ./dist

# Install only production deps for server
RUN cd server && npm ci --production

# Expose the server port (default 3002)
EXPOSE 3002

# Run the server which serves API routes; configure env via docker run -e or secrets
CMD ["node", "server/index.js"]
