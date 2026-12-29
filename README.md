# masterdata-group-mailer

> Group mail for association master data: every `<group>@<domain>` reaches
> the active members of that group in Directus, through one Catch-All
> mailbox and authenticated SMTP.

<!-- metadata -->

- **Category**: Utilities
- **Status**: 1, alpha
- **Image**: [`ghcr.io/aileoia/masterdata-group-mailer`](https://github.com/aileoia/masterdata-group-mailer/pkgs/container/masterdata-group-mailer), 4, upstream
- **Healthcheck**: Yes
- **Backups**: No
- **Email**: Yes
- **Tests**: No
- **SSO**: N/A

<!-- endmetadata -->

The service looks into the Catch-All mailbox every `POLL_INTERVAL` seconds,
reads the groups and their posting policies from Directus, and sends each
member one copy from `MAILBOX_USER` (or `SENDER`) with `Reply-To` set to the
original sender. Mail to no group, loops and automatic replies move to the
folder `Ignoriert`, mail the posting policy refuses to `Abgelehnt`, mail
that cannot be read or sent to `Fehlerhaft`, distributed mail to `Verteilt`;
nothing is answered or deleted. Delivery
progress lives on the volume `state`, so a retry or a redeploy never sends
a copy twice. It has no public route.

## Before deploying

- The mail provider delivers every address of `LIST_DOMAIN` to the mailbox
  `MAILBOX_USER` (a Catch-All), whose password is this app's secret
  `mailbox_password`.
- Directus has the user `DIRECTUS_EMAIL` with the password of this app's
  secret `directus_password`, and a policy that may read the master-data
  collections.
- Directus is deployed on the same server, on the `proxy` network.

## Quick start

```sh
abra app new github.com/aileoia/masterdata-group-mailer-recipe
abra app config <domain>     # DIRECTUS_DOMAIN, DIRECTUS_EMAIL, LIST_DOMAIN, MAILBOX_USER
abra app secret insert <domain> mailbox_password v1 <the mailbox's password>
abra app secret generate <domain> directus_password v1
abra app deploy <domain>
abra app cmd <domain> app mail_once -- --dry-run
```

## Commands

- `abra app cmd <domain> app mail_once [-- --dry-run]`: handle the inbox
  once and print what happened; with `--dry-run`, only what would happen.
- `abra app cmd <domain> app mail_health`: print the last cycles of the
  running service.
- `abra app run <domain> app /abra-entrypoint.sh append < mail.eml`: put a
  mail into the Catch-All inbox, as if the provider had delivered it.

Code and tests: [`aileoia/masterdata-group-mailer`](https://github.com/aileoia/masterdata-group-mailer).
