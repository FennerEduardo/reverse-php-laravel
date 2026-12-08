# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Feed
Feature: Feed
  Operations found in the code: GET /api/articles/feed.

  # evidence: ev-c540ba71d7 routes/api.php:26
  @query:ListFeeds @confidence:strong
  Scenario: List the feeds
    # evidence: ev-a39a0cc90c app/Http/Controllers/Api/FeedController.php:19
    Given a signed-in user
    # evidence: ev-c540ba71d7 routes/api.php:26
    When the user lists the feeds
    # evidence: ev-0ae71b13a6 routes/api.php:26
    Then the feeds are returned

  # evidence: ev-c540ba71d7 routes/api.php:26
  @query:ListFeeds @confidence:strong
  Scenario: An unauthenticated user cannot list the feeds
    # evidence: ev-a39a0cc90c app/Http/Controllers/Api/FeedController.php:19
    Given a user who is not signed in
    # evidence: ev-c540ba71d7 routes/api.php:26
    When the user lists the feeds
    # evidence: ev-a39a0cc90c app/Http/Controllers/Api/FeedController.php:19
    Then the request is denied as unauthorized
