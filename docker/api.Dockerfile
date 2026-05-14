FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npx prisma generate --schema=libs/prisma/prisma/schema.prisma

RUN npx nx build api

CMD ["node", "dist/apps/api/main.js"]