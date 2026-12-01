# syntax=docker/dockerfile:1

# ---- Build stage: produce a static production bundle ----
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# ---- Runtime stage: serve the static bundle with non-root nginx ----
# nginx-unprivileged runs as uid 101 and listens on 8080 (no root, no dev server).
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
