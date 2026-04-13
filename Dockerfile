# Use the official Node.js 22 image as the base
FROM node:22-slim

# Set the working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
# We use ci for more reliable builds and only install production dependencies
RUN npm ci --only=production

# Copy the rest of the application code
COPY . .

# Expose the port the app runs on
EXPOSE 9000

# Set environment to production
ENV NODE_ENV=production

# Start the application
CMD ["npm", "start"]
