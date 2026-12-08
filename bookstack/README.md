# bookstack

What `ghk reverse` 3.7.0+bf7e654 proposes for [bookstack/bookstack](https://codeberg.org/bookstack/bookstack/src/commit/0b6b667e0d84ebb3406de6de9fadbf4230c29c0b), an application gherkin-ai did not write. The code is not copied here (license: MIT); everything below is the output of `reverse scan` and `reverse propose` at commit `0b6b667e0d84`.

| | |
|---|---|
| Analyzer | `laravel/routes` (plugin `plugins/reverse-laravel`) |
| Corpus | Applications that are not RealWorld |
| What it exercises | A real Laravel application: about 300 routes in routes/web.php and routes/api.php (the api prefix from RouteServiceProvider), middleware groups, [Controller::class, 'method'] actions, Route::view, ->where() constraints |
| Expected endpoints | Every Route::get/post/put/patch/delete/view line of routes/web.php and routes/api.php at the pinned commit, listed by a line scan independent of the plugin and reviewed by hand (Route::view is GET, Route::fallback is not a route); infrastructure endpoints are optional |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 317 |
| Found by `laravel/routes` | 317 |
| Matched | 317 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

58 proposed feature(s) in [`features/`](features/), 664 scenarios, from 2303 files. Lint score: lowest 83, median 99. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [api-docs.feature](features/api-docs.feature) | 0 | 2 | 3 | 88 |
| [api-token.feature](features/api-token.feature) | 4 | 2 | 12 | 98 |
| [attachment.feature](features/attachment.feature) | 7 | 4 | 32 | 99 |
| [audit-log.feature](features/audit-log.feature) | 0 | 1 | 3 | 99 |
| [audit-log-api.feature](features/audit-log-api.feature) | 0 | 1 | 2 | 99 |
| [book.feature](features/book.feature) | 16 | 34 | 132 | 83 |
| [bookshelf.feature](features/bookshelf.feature) | 0 | 3 | 9 | 98 |
| [bookshelf-api.feature](features/bookshelf-api.feature) | 3 | 2 | 16 | 99 |
| [chapter.feature](features/chapter.feature) | 6 | 9 | 29 | 93 |
| [cleanup-image.feature](features/cleanup-image.feature) | 1 | 0 | 2 | 100 |
| [comment.feature](features/comment.feature) | 8 | 2 | 23 | 89 |
| [confirm-email.feature](features/confirm-email.feature) | 2 | 3 | 6 | 99 |
| [content-permission-api.feature](features/content-permission-api.feature) | 1 | 1 | 2 | 95 |
| [favourite.feature](features/favourite.feature) | 2 | 1 | 6 | 99 |
| [forgot-password.feature](features/forgot-password.feature) | 1 | 1 | 3 | 99 |
| [help.feature](features/help.feature) | 0 | 2 | 2 | 94 |
| [home.feature](features/home.feature) | 0 | 1 | 2 | 99 |
| [image.feature](features/image.feature) | 6 | 5 | 32 | 99 |
| [image-gallery-api.feature](features/image-gallery-api.feature) | 3 | 4 | 10 | 99 |
| [import.feature](features/import.feature) | 6 | 4 | 17 | 99 |
| [layout.feature](features/layout.feature) | 2 | 1 | 6 | 99 |
| [login.feature](features/login.feature) | 2 | 1 | 3 | 94 |
| [maintenance.feature](features/maintenance.feature) | 1 | 1 | 4 | 99 |
| [meta.feature](features/meta.feature) | 0 | 3 | 3 | 94 |
| [mfa.feature](features/mfa.feature) | 1 | 2 | 4 | 99 |
| [mfa-backup-codes.feature](features/mfa-backup-codes.feature) | 2 | 1 | 4 | 99 |
| [mfa-totp.feature](features/mfa-totp.feature) | 2 | 1 | 5 | 99 |
| [name.feature](features/name.feature) | 0 | 1 | 1 | 94 |
| [oidc.feature](features/oidc.feature) | 2 | 1 | 3 | 94 |
| [page.feature](features/page.feature) | 8 | 12 | 40 | 98 |
| [page-revision.feature](features/page-revision.feature) | 0 | 4 | 12 | 99 |
| [page-template.feature](features/page-template.feature) | 0 | 2 | 5 | 98 |
| [page-update-draft.feature](features/page-update-draft.feature) | 1 | 0 | 2 | 95 |
| [permission.feature](features/permission.feature) | 3 | 3 | 12 | 99 |
| [permissions.feature](features/permissions.feature) | 2 | 2 | 8 | 99 |
| [recycle-bin.feature](features/recycle-bin.feature) | 3 | 3 | 12 | 99 |
| [recycle-bin-api.feature](features/recycle-bin-api.feature) | 2 | 1 | 3 | 94 |
| [reference.feature](features/reference.feature) | 0 | 4 | 8 | 99 |
| [regenerate-reference.feature](features/regenerate-reference.feature) | 1 | 0 | 2 | 100 |
| [register.feature](features/register.feature) | 1 | 1 | 2 | 95 |
| [reset-password.feature](features/reset-password.feature) | 1 | 1 | 3 | 99 |
| [role.feature](features/role.feature) | 6 | 6 | 28 | 98 |
| [saml2.feature](features/saml2.feature) | 3 | 3 | 6 | 89 |
| [search.feature](features/search.feature) | 0 | 4 | 8 | 99 |
| [search-api.feature](features/search-api.feature) | 0 | 3 | 6 | 99 |
| [setting.feature](features/setting.feature) | 1 | 2 | 6 | 99 |
| [social.feature](features/social.feature) | 1 | 3 | 5 | 99 |
| [sort-rule.feature](features/sort-rule.feature) | 3 | 2 | 10 | 93 |
| [system-api.feature](features/system-api.feature) | 0 | 1 | 1 | 94 |
| [tag.feature](features/tag.feature) | 0 | 4 | 7 | 98 |
| [theme.feature](features/theme.feature) | 0 | 1 | 1 | 94 |
| [user.feature](features/user.feature) | 8 | 7 | 34 | 98 |
| [user-account.feature](features/user-account.feature) | 7 | 6 | 32 | 99 |
| [user-invite.feature](features/user-invite.feature) | 1 | 1 | 3 | 99 |
| [user-preferences.feature](features/user-preferences.feature) | 5 | 0 | 11 | 99 |
| [user-profile.feature](features/user-profile.feature) | 0 | 1 | 2 | 99 |
| [watch.feature](features/watch.feature) | 1 | 0 | 3 | 99 |
| [webhook.feature](features/webhook.feature) | 4 | 3 | 16 | 93 |

[open-questions.md](open-questions.md) lists 9 question(s) the code could not answer.

## Reproduce

```bash
git clone https://codeberg.org/bookstack/bookstack
git -C bookstack checkout 0b6b667e0d84ebb3406de6de9fadbf4230c29c0b
cd bookstack
# the analyzer is the official plugin plugins/reverse-laravel: load it with plugins.load in gherkin-ai.config.json
ghk reverse scan
ghk reverse propose        # writes .ghe/reverse/proposals/
```
