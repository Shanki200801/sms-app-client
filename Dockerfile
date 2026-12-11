FROM node:24-alpine AS build
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm ci --legacy-peer-deps
COPY . .
RUN npm run build && npm prune --omit=dev --legacy-peer-deps

FROM node:24-alpine
EXPOSE 3000
WORKDIR /app
ENV NODE_ENV=production
COPY --from=build /app .
USER node
CMD ["npm", "run", "docker-start"]
