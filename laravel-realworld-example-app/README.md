# laravel-realworld-example-app

What `ghk reverse` 3.3.1+d1d2196 proposes for [gothinkster/laravel-realworld-example-app](https://github.com/gothinkster/laravel-realworld-example-app/tree/e45c37c8a5f57131c9d239f1fc104c227e66b6ee), an application gherkin-ai did not write. The code is not copied here (license: MIT); everything below is the output of `reverse scan` and `reverse propose` at commit `e45c37c8a5f5`.

| | |
|---|---|
| Analyzer | `laravel/routes` (plugin `plugins/reverse-laravel`) |
| Corpus | RealWorld (Conduit) implementations |
| What it exercises | The RealWorld API specification |
| Expected endpoints | The 19 endpoints of the RealWorld specification, less the ones this app does not implement, with the real ones it adds as optional (both verified in its code) |

## Scores

| Measure | Value |
|---|---|
| Expected endpoints | 19 |
| Found by `laravel/routes` | 19 |
| Matched | 19 |
| Precision / recall / F1 | 1.00 / 1.00 / **1.00** |

## Proposals

6 proposed feature(s) in [`features/`](features/), 22 scenarios, from 115 files. Lint score: lowest 94, median 94. They are characterization drafts (`@characterization @needs-review`): each step is preceded by the evidence it comes from, and a person reviews them before `ghk reverse accept`.

| Feature | Commands | Queries | Scenarios | Lint |
|---|---|---|---|---|
| [api.feature](features/api.feature) | 0 | 1 | 1 | 94 |
| [article.feature](features/article.feature) | 6 | 3 | 9 | 94 |
| [comment.feature](features/comment.feature) | 2 | 1 | 3 | 94 |
| [profile.feature](features/profile.feature) | 2 | 1 | 3 | 94 |
| [tag.feature](features/tag.feature) | 0 | 1 | 1 | 94 |
| [user.feature](features/user.feature) | 4 | 1 | 5 | 94 |

The code answered every question reverse asks.

## Reproduce

```bash
git clone https://github.com/gothinkster/laravel-realworld-example-app
git -C laravel-realworld-example-app checkout e45c37c8a5f57131c9d239f1fc104c227e66b6ee
cd laravel-realworld-example-app
# the analyzer is the official plugin plugins/reverse-laravel: load it with plugins.load in gherkin-ai.config.json
ghk reverse scan
ghk reverse propose        # writes .ghe/reverse/proposals/
```
