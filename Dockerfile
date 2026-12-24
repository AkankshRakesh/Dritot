FROM node:alpine

COPY . .

RUN npm install

COPY . .

CMD ["node", "node.js"]