FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npx nx build api

CMD ["node", "apps/api/dist/main.js"]