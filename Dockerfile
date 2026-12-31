
# Stage 1: Build static assets with Parcel
FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npx parcel build src/index.html --dist-dir dist --public-url /

# Stage 2: Serve static bundle with Nginx
FROM nginx:alpine

COPY --from=builder /app/dist /usr/share/nginx/html
