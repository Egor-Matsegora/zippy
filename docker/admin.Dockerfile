FROM node:20-alpine
WORKDIR /app
COPY . .
RUN npm install
RUN npx nx build admin-shell
CMD ["npx", "serve", "dist/apps/admin-shell/browser", "-s", "-l", "80"]