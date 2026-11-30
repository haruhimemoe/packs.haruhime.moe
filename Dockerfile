# Production image for Coolify. Bun installs and builds; Node 24 serves `next start`.
FROM node:24-slim AS build
WORKDIR /app
RUN npm install -g bun@1.4.2
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --ignore-scripts
COPY . .
ENV NEXT_TELEMETRY_DISABLED=1 SKIP_ENV_VALIDATION=1
RUN bun run build

FROM node:24-slim
WORKDIR /app
ENV NODE_ENV=production NEXT_TELEMETRY_DISABLED=1 PORT=3000 HOSTNAME=0.0.0.0
COPY --from=build /app ./
EXPOSE 3000
CMD ["node_modules/.bin/next", "start"]
