#Use a lightweight Nod.js base image
FROM node:18-alpine

#Create app directory inside container
WORKDIR /app

#Copy package files first (for better Docker caching)

COPY package*.json ./
#Copy source code

#Run app dependencies
RUN npm install

#Copy rest of the app files
COPY . .

# Expose port (adjust if your app uses a different one)
EXPOSE 3000

#start the app
CMD ["node","app.js"]