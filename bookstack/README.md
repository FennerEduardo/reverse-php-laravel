# bookstack

What `ghk reverse` 3.3.1+d1d2196 proposes for [bookstack/bookstack](https://codeberg.org/bookstack/bookstack/src/commit/0b6b667e0d84ebb3406de6de9fadbf4230c29c0b), an application gherkin-ai did not write. The code is not copied here (license: MIT); everything below is the output of `reverse scan` and `reverse propose` at commit `0b6b667e0d84`.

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

68 proposed feature(s) in [`features/`](features/), 536 scenarios, from 2303 files. Lint score: lowest 78, median 98. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [ac.feature](features/ac.feature) | 1 | 1 | 2 | 95 |
| [api-doc.feature](features/api-doc.feature) | 0 | 2 | 3 | 88 |
| [api-token.feature](features/api-token.feature) | 3 | 3 | 12 | 98 |
| [attachment.feature](features/attachment.feature) | 7 | 4 | 20 | 94 |
| [audit-log.feature](features/audit-log.feature) | 0 | 1 | 2 | 99 |
| [audit-log-api.feature](features/audit-log-api.feature) | 0 | 1 | 1 | 94 |
| [backupcode.feature](features/backupcode.feature) | 2 | 1 | 3 | 94 |
| [book.feature](features/book.feature) | 22 | 39 | 122 | 78 |
| [bookshelf.feature](features/bookshelf.feature) | 0 | 1 | 2 | 94 |
| [change.feature](features/change.feature) | 0 | 2 | 4 | 99 |
| [chapter.feature](features/chapter.feature) | 3 | 7 | 10 | 94 |
| [cleanup-image.feature](features/cleanup-image.feature) | 1 | 0 | 2 | 100 |
| [comment.feature](features/comment.feature) | 8 | 2 | 15 | 99 |
| [confirm-email.feature](features/confirm-email.feature) | 2 | 3 | 5 | 94 |
| [content-permission.feature](features/content-permission.feature) | 1 | 1 | 2 | 95 |
| [copy-permission.feature](features/copy-permission.feature) | 1 | 0 | 2 | 100 |
| [entity-selector-template.feature](features/entity-selector-template.feature) | 0 | 1 | 2 | 99 |
| [favourite.feature](features/favourite.feature) | 2 | 1 | 6 | 99 |
| [forgot-password.feature](features/forgot-password.feature) | 1 | 1 | 2 | 95 |
| [help.feature](features/help.feature) | 0 | 2 | 2 | 94 |
| [home.feature](features/home.feature) | 0 | 2 | 4 | 98 |
| [image.feature](features/image.feature) | 5 | 5 | 20 | 99 |
| [image-gallery-api.feature](features/image-gallery-api.feature) | 3 | 4 | 7 | 94 |
| [import.feature](features/import.feature) | 6 | 4 | 15 | 99 |
| [layout.feature](features/layout.feature) | 2 | 1 | 6 | 99 |
| [license.feature](features/license.feature) | 0 | 1 | 1 | 94 |
| [login.feature](features/login.feature) | 2 | 1 | 3 | 94 |
| [maintenance.feature](features/maintenance.feature) | 1 | 1 | 4 | 99 |
| [meta.feature](features/meta.feature) | 0 | 2 | 2 | 94 |
| [mfa.feature](features/mfa.feature) | 1 | 2 | 4 | 99 |
| [mfa-totp.feature](features/mfa-totp.feature) | 2 | 1 | 3 | 94 |
| [name.feature](features/name.feature) | 0 | 2 | 3 | 98 |
| [notification.feature](features/notification.feature) | 1 | 1 | 4 | 99 |
| [oidc.feature](features/oidc.feature) | 2 | 1 | 3 | 94 |
| [page.feature](features/page.feature) | 5 | 10 | 20 | 99 |
| [page-user-draft.feature](features/page-user-draft.feature) | 1 | 0 | 2 | 100 |
| [permission.feature](features/permission.feature) | 4 | 5 | 18 | 99 |
| [preference.feature](features/preference.feature) | 5 | 0 | 10 | 99 |
| [rebuild-thumbnail.feature](features/rebuild-thumbnail.feature) | 1 | 0 | 2 | 100 |
| [recycle-bin.feature](features/recycle-bin.feature) | 3 | 3 | 12 | 99 |
| [recycle-bin-api.feature](features/recycle-bin-api.feature) | 2 | 1 | 3 | 94 |
| [reference.feature](features/reference.feature) | 0 | 4 | 8 | 99 |
| [regenerate-reference.feature](features/regenerate-reference.feature) | 1 | 0 | 2 | 100 |
| [register.feature](features/register.feature) | 1 | 1 | 2 | 95 |
| [reset-password.feature](features/reset-password.feature) | 1 | 1 | 2 | 95 |
| [revision.feature](features/revision.feature) | 0 | 2 | 4 | 98 |
| [role.feature](features/role.feature) | 6 | 6 | 19 | 98 |
| [rule.feature](features/rule.feature) | 3 | 2 | 10 | 93 |
| [saml2.feature](features/saml2.feature) | 2 | 1 | 3 | 79 |
| [search.feature](features/search.feature) | 0 | 2 | 4 | 99 |
| [search-api.feature](features/search-api.feature) | 0 | 3 | 6 | 99 |
| [setting.feature](features/setting.feature) | 1 | 2 | 6 | 99 |
| [shelve.feature](features/shelve.feature) | 4 | 5 | 18 | 93 |
| [shortcut.feature](features/shortcut.feature) | 1 | 1 | 4 | 99 |
| [sibling.feature](features/sibling.feature) | 0 | 1 | 2 | 100 |
| [sl.feature](features/sl.feature) | 0 | 1 | 1 | 94 |
| [social.feature](features/social.feature) | 1 | 3 | 5 | 99 |
| [system-api.feature](features/system-api.feature) | 0 | 1 | 1 | 94 |
| [tag.feature](features/tag.feature) | 0 | 2 | 3 | 98 |
| [template.feature](features/template.feature) | 0 | 2 | 5 | 98 |
| [theme.feature](features/theme.feature) | 0 | 1 | 1 | 94 |
| [user.feature](features/user.feature) | 7 | 8 | 25 | 93 |
| [user-account.feature](features/user-account.feature) | 4 | 5 | 18 | 94 |
| [user-invite.feature](features/user-invite.feature) | 1 | 1 | 2 | 95 |
| [user-profile.feature](features/user-profile.feature) | 0 | 1 | 2 | 99 |
| [value.feature](features/value.feature) | 0 | 1 | 2 | 99 |
| [watch.feature](features/watch.feature) | 1 | 0 | 2 | 100 |
| [webhook.feature](features/webhook.feature) | 3 | 4 | 14 | 93 |

The code answered every question reverse asks.

## Reproduce

```bash
git clone https://codeberg.org/bookstack/bookstack
git -C bookstack checkout 0b6b667e0d84ebb3406de6de9fadbf4230c29c0b
cd bookstack
# the analyzer is the official plugin plugins/reverse-laravel: load it with plugins.load in gherkin-ai.config.json
ghk reverse scan
ghk reverse propose        # writes .ghe/reverse/proposals/
```
