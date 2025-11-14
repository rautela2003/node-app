# Use official Node 18 slim image (small and stable)
FROM node:18-alpine

# Create app directory
WORKDIR /app

# Copy package files and install dependencies first (cache friendly)
COPY package*.json ./
RUN npm ci --only=production

# Copy app source
COPY . .

# Expose the port your app uses
EXPOSE 3000

# Start command
CMD ["node", "app.js"]
