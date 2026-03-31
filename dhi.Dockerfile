
# Stage 1: Build — install dependencies using the -dev variant (includes build tools)
FROM demonstrationorg/dhi-node:24-alpine3.23-dev AS build

WORKDIR /app

COPY package*.json ./

RUN npm install --production

# Stage 2: Production — copy only what's needed into the slim runtime image
FROM demonstrationorg/dhi-node:24-alpine3.23

WORKDIR /app

COPY --from=build /app/node_modules ./node_modules
COPY . .

EXPOSE 3000

USER node

CMD ["node", "server.js"]