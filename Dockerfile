FROM node:latest AS builder

WORKDIR /app

COPY . .

RUN npm install && npm run build

FROM nginx:latest

COPY --from=builder ./app/build /usr/share/nginx/html