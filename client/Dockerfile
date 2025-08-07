FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

# Expose the port that Vite uses
EXPOSE 5173

# Update this to allow connections from other containers
ENV VITE_NODE_ENV="development"
ENV VITE_SERVER_HOST="http://localhost"
ENV VITE_SERVER_PORT="8001"

# Add host flag to make it accessible outside container
CMD [ "npm","run", "dev", "--", "--host", "0.0.0.0" ]