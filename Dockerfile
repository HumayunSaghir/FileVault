# FileVault: Express + EJS file sharing app
FROM node:22-alpine

ENV NODE_ENV=production \
    PORT=8000
WORKDIR /app

# Install production dependencies first, so this layer is cached between code changes
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY . .
# Uploaded files and the request log are written at runtime by the non-root user
RUN mkdir -p uploads && chown -R node:node /app
USER node

EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8000/ >/dev/null || exit 1

CMD ["node", "app.js"]
