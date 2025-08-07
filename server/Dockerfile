FROM node:18-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

# Install PostgreSQL client
RUN apk add --no-cache postgresql-client

# Copy our scripts first and make them executable
COPY setup-db.sh start.sh /app/
RUN chmod +x /app/setup-db.sh /app/start.sh

# Copy the rest of the application
COPY . .

CMD ["/app/start.sh"]