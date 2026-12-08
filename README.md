# reverse-php-laravel

Reverse-engineering evidence for [gherkin-ai](https://github.com/FennerEduardo/gherkin-ai) (`3.7.0`) on **PHP / Laravel**.

- **Analyzers:** `laravel/routes` (plugin)
- **Availability:** Analyzed via `@gherkin-ai/reverse-laravel` (commercial maintained plugin; frozen Apache-2.0 community snapshot in `gherkin-ai/community/reverse-laravel`).
- **Intellectual property notice:** Only generated Gherkin proposals (`features/*.feature`), open questions (`open-questions.md`) and scan metadata (`scan-summary.json`) are stored here. **No source code of the analyzed open-source applications is included.** Each application is pinned by commit and linked to its upstream public repository.

## Applications

| Application | Upstream repository | Pinned commit | Operations |
|---|---|---|---|
| [laravel-realworld-example-app](laravel-realworld-example-app/) | https://github.com/gothinkster/laravel-realworld-example-app | `e45c37c8a5` | 21 |
| [bookstack](bookstack/) | https://codeberg.org/bookstack/bookstack | `0b6b667e0d` | 344 |

## Reproduce

```bash
npm install -g gherkin-ai@3.7.0
git clone <upstream-repository> && cd <repo> && git checkout <pinned-commit>
ghk reverse scan && ghk reverse propose
```
