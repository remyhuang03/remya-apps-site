FROM ghcr.io/typst/typst:0.15.1 AS typst

FROM node:24-bookworm-slim AS build
COPY --from=typst /bin/typst /usr/local/bin/typst
WORKDIR /site
ENV NEXT_TELEMETRY_DISABLED=1
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
COPY patches/ ./patches/
RUN npm install --global "$(node -p 'require("./package.json").packageManager')" && pnpm install --frozen-lockfile
COPY . .
RUN pnpm lint && pnpm build

FROM ghcr.io/nginx/nginx-unprivileged:stable-alpine-slim
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /site/out/ /usr/share/nginx/html/
EXPOSE 3000
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s CMD wget -q -O /dev/null http://127.0.0.1:3000/ || exit 1
