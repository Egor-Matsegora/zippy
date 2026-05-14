FROM node:20-alpine
WORKDIR /app
COPY . .
RUN npm install
RUN npx nx build client-shell
CMD ["node", "dist/apps/client-shell/server/index.mjs"]