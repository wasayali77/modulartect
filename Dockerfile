# 1. Base image for dependencies
FROM node:18-alpine AS deps

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json yarn.lock .npmrc ./

# Install dependencies
RUN yarn install --frozen-lockfile

# 2. Build step
FROM node:18-alpine AS builder

WORKDIR /app

# Copy everything
COPY . .

# Copy installed node_modules from deps stage
COPY --from=deps /app/node_modules ./node_modules

# Build the app
RUN yarn build

# 3. Production image
FROM node:18-alpine AS runner

WORKDIR /app

ENV NODE_ENV production

# Copy only the necessary output
COPY --from=builder /app/public ./public
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/package.json ./package.json
COPY --from=builder /app/.npmrc ./.npmrc
COPY --from=builder /app/next.config.ts ./next.config.ts

# If your app uses custom server (e.g. server.js), copy it too
# COPY --from=builder /app/server.js ./server.js

# Expose port
EXPOSE 3000

# Start the app
CMD ["yarn", "start"]
