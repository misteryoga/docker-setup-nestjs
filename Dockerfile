# Dockerfile
FROM node:24-alpine
WORKDIR /app

COPY project-auth/package*.json ./

RUN npm install

COPY project-auth .

RUN npm run build
EXPOSE 3000

CMD ["npm", "run", "start:dev"]