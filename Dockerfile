FROM node:24-slim

WORKDIR /app
COPY ./package.json ./package-lock.json ./

RUN npm ci

COPY /src /app/src
#Relative path ./src ./src

ARG COMMIT
RUN echo "$COMMIT" > /app/src/commit.txt
#Relative path ./src/commit.txt

ENV PORT=8080
EXPOSE 8080

RUN chown node:node /app
USER node

CMD ["npm", "start"]
