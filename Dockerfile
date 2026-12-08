# Stage 1: Build
FROM node:22-alpine AS build

RUN apk update && apk add --no-cache build-base gcc autoconf automake zlib-dev vips-dev git bash

WORKDIR /opt/app

COPY package.json package-lock.json ./
RUN npm install --legacy-peer-deps

COPY . .
RUN npm run build

# Stage 2: Run
FROM node:22-alpine

RUN apk add --no-cache vips-dev bash

WORKDIR /opt/app

COPY --from=build /opt/app ./

ENV NODE_ENV=production
ENV PATH=/opt/app/node_modules/.bin:$PATH

EXPOSE 1337

CMD ["npm", "run", "start"]