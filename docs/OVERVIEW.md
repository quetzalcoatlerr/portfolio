## You're after the details i see

**Let me be to the point, here is what's done:**
- Reproducible website builds
- Version-compatible wrangler cli both locally\
and in CI/CD
- Encrypted secrets for local testing (age cli)
- Isolated local dev. environment, composing\
wrangler and the secrets it needs to interact\
with my Cloudflare account

**If you're willing to read through a more detailed\
overview, here you go!**

- A nix flake responsive on multiple syste architectures,\
based on the flake-parts `perSystem` attribute
  - inside of it: the main `site` package\
  which is responsible for the reproducible builds\
  of the website you're coming from
  - the `deploy` flake app, for the CI/CD pipeline to\
  always have access to the same version of wrangler cli\
  for eployment
  - a devShell containing the same wrangler version,\
  for local testing of the deployment
  - secrets module (todo), which makes my Cloudflare\
  account ID and an API token accessible inside the devShell\
  while not committing them plainly into the repository
  - the `site`'s metadata (todo), such as a license