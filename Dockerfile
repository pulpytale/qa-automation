# Use an official Node.js runtime as the base image
FROM node:20-alpine

# Set working directory inside the container
WORKDIR /usr/src/app

# Copy dependency files first (for better layer caching)
COPY package.json yarn.lock ./

# Install only production dependencies by default
# (you can change to `--frozen-lockfile` if you want strict lockfile enforcement)
RUN yarn install --production --frozen-lockfile

# Copy the rest of your app’s source code
COPY . .

# Default environment variable (can be overridden at runtime)
ENV ENDPOINT=wss://archive.chain.opentensor.ai

# Command to start your app
CMD ["yarn", "start"]