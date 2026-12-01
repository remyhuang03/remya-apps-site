# Site deployment

GitHub Actions builds and smoke-tests the static image before publishing it to
the private GitHub Container Registry package. The workflow deploys the image
by digest to `vps8`. The host keeps the previous digest and restores it if the
new container fails its health check.

The host uses the checked-in `compose.yml` at
`/opt/remya-apps-site/compose.yml`, `on-vps` at
`/usr/local/sbin/deploy-remya-apps-site`, and `Caddyfile` at
`/etc/caddy/conf.d/remya-apps-site.caddy`. Install these files as root. Validate
Caddy's full configuration before reloading it. The site's only published
container port is `127.0.0.1:3050`.

`DEPLOY_SSH_HOST`, `DEPLOY_SSH_USER` and `DEPLOY_SSH_KNOWN_HOSTS` are
repository variables. Create the `production` GitHub environment and select
**Selected branches and tags** under deployment rules. Allow only the branch
`main`, with no tag rules. Store `PRODUCTION_DEPLOY_SSH_KEY` as an environment
secret. Install its public key for the deployment user with this OpenSSH prefix:

```text
restrict,command="/usr/bin/sudo -n /usr/local/sbin/deploy-remya-apps-site"
```

When migrating from the repository secret `DEPLOY_SSH_KEY`, install a fresh
restricted key alongside the previous key. After a successful deployment with
the environment key, revoke the previous public key on the VPS and delete
the repository secret.

The command reads the image digest, GitHub actor and the short-lived registry
token from stdin. It uses a temporary Docker configuration for the registry
login. Authenticate the server's SSH host key before storing the pin.

The public site uses `https://apps.remya.top/`, with the privacy policy at
`/privacy` and terms at `/terms`. Caddy serves HTTPS through the existing
Cloudflare DNS route. The OAuth redirect for the desktop application remains
a local loopback URL.
