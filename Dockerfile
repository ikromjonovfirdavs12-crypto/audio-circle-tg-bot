FROM node:20-alpine

RUN apk add --no-cache ffmpeg

WORKDIR /app
COPY package.json bot.mjs bot_avatar.jpg ./

RUN node --check bot.mjs && ffmpeg -version | head -n 1

ENV PORT=10000
EXPOSE 10000

CMD ["node", "bot.mjs"]
