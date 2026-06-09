FROM node:20-alpine
COPY package.json .
RUN npm install
COPY report.js .
ENTRYPOINT ["node", "report.js"]