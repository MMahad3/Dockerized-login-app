# Use lightweight Node.js LTS image
FROM node:lts-alpine

WORKDIR /app

# Set production environment
ENV NODE_ENV=production

# Install bash (needed for wait-for-it.sh)
RUN apk add --no-cache bash

# Copy app files and wait-for-it.sh
COPY . .

# Make sure wait-for-it.sh is executable
RUN chmod +x wait-for-it.sh

# Install dependencies
RUN yarn install --production

# Expose the port
EXPOSE 3000

# Start the app after MySQL is ready
CMD ["./wait-for-it.sh", "login-mysql:3306", "--timeout=30", "--strict", "--", "node", "src/server.js"]

