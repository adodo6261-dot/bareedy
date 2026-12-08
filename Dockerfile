FROM node:22-alpine
WORKDIR /app
COPY bareedy-server.js-1.txt ./server.js
RUN npm init -y >/dev/null && npm pkg set type=module >/dev/null && npm install express@4 nodemailer --omit=dev --no-audit --no-fund
RUN mkdir -p /app/data
EXPOSE 3000
CMD ["node","server.js"]
