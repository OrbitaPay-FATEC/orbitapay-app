# syntax=docker/dockerfile:1.7
# Versão web do app (Expo export) servida por nginx. O nginx também faz proxy de /api
# para o gateway, então o cookie de sessão fica no mesmo domínio do app.
#
#   docker build -t orbita-web .
#   docker run -p 8080:80 -e GATEWAY_URL=http://host.docker.internal:9000 orbita-web

FROM node:22-bookworm-slim AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm npm ci
COPY . .
# "/" => o app chama /api/... no próprio domínio (ver src/integration/configuracao.ts)
ARG EXPO_PUBLIC_API_URL=/
ENV EXPO_PUBLIC_API_URL=${EXPO_PUBLIC_API_URL}
RUN npx setup-skia-web && npx expo export --platform web

FROM nginx:1.29-alpine
ENV PORT=80 \
    GATEWAY_URL=http://gateway:9000
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist /usr/share/nginx/html
