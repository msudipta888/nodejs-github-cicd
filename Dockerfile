FROM node:22-alpine
WORKDIR /app

# Copy package files first to cache dependency installation
COPY package*.json ./
RUN npm install

# Copy the rest of the application code
COPY . .

EXPOSE 5000

CMD ["npm", "start"]