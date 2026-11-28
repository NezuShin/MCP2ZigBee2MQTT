FROM node:22-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY tsconfig.json ./

# Install dependencies
RUN npm ci

# Copy source code
COPY src ./src

# Build TypeScript
RUN npm run build

# Create data directory
RUN mkdir -p /data

# Expose MCP server (stdio mode, no port needed)
# Health check endpoint could be added later

CMD ["node", "dist/index.js"]
