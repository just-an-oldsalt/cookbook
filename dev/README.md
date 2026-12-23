# Dev environment

A second Worker and bucket, for Hallpass and other clients under test. Production stays at https://cookbook.oldsalt.zone.

The list is at https://cookbook-dev.oldsalt.zone/list.txt. There is no cron. Publish by hand, or seed from production.

## Seed from production

```sh
npx wrangler login
npm run deploy:dev
tools/seed-dev-bucket.sh
```

The seed script copies the current production list objects into the `cookbook-dev` bucket, then uploads `dev/fixtures/rules.json` and `rules.json.sha256`.

## Publish a build

```sh
COOKBOOK_URL=https://cookbook-dev.oldsalt.zone COOKBOOK_BUCKET=cookbook-dev node build/cli.ts --publish
```

`COOKBOOK_URL` is where the previous stats are read. `COOKBOOK_BUCKET` is the R2 bucket `--publish` writes. Both default to production.

## Hallpass

Point a test Mac at the dev host:

| Key | URL |
|---|---|
| `ListURL` | `https://cookbook-dev.oldsalt.zone/list.txt` |
| `ListSHA256URL` | `https://cookbook-dev.oldsalt.zone/list.txt.sha256` |
| `RulesURL` | `https://cookbook-dev.oldsalt.zone/rules.json` |
| `RulesSHA256URL` | `https://cookbook-dev.oldsalt.zone/rules.json.sha256` |

```xml
<key>ListURL</key>
<string>https://cookbook-dev.oldsalt.zone/list.txt</string>
<key>ListSHA256URL</key>
<string>https://cookbook-dev.oldsalt.zone/list.txt.sha256</string>
<key>RulesURL</key>
<string>https://cookbook-dev.oldsalt.zone/rules.json</string>
<key>RulesSHA256URL</key>
<string>https://cookbook-dev.oldsalt.zone/rules.json.sha256</string>
```
