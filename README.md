# Remy'a Apps website

The public homepage and Google OAuth policy pages are hosted at
[apps.remya.top](https://apps.remya.top). The site is a static Next.js export
served by an unprivileged NGINX container. Google authorization runs on the
desktop in Remy'a Core.

## Develop locally

Use Node.js 24 and the pnpm version from `package.json`.

```sh
pnpm install --frozen-lockfile
pnpm dev
```

The development server serves `/`, `/privacy`, and `/terms` at
`http://localhost:3000`.

```sh
docker build -t remya-apps-site .
docker run --rm -p 127.0.0.1:3000:3000 remya-apps-site
```

## Deploy

GitHub Actions builds and checks the container on pull requests and pushes to
`main`. On `main` it publishes the tested image to GitHub Container Registry
and sends its digest over SSH to the server's deployment command. See the
[server setup](deploy/README.md) for the host files and Actions credentials.

## Artwork and typography

The site uses the supplied Remy'a Apps brand mark and artwork from the
Remy'a app repositories. The monochrome desktop wallpaper was generated with
ImageGen. The [asset notice](public/notices/remya-assets.txt) and the
[Inter font license](public/notices/inter-OFL.txt) are included with the site.
