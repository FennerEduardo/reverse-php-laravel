# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Tag
Feature: Tag
  Operations found in the code: GET /api/tags/values-for-name, GET /tags.

  # evidence: ev-9cb3b6dbc0 routes/api.php:116
  @query:ListValues @confidence:inferred
  Scenario: List the values
    # evidence: ev-9cb3b6dbc0 routes/api.php:116
    When the user lists the values
    # evidence: ev-5d0bf019d8 routes/api.php:116
    Then the values are returned

  # evidence: ev-de6c0e5f96 routes/web.php:181
  @query:ListTags @confidence:strong
  Scenario: List the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Given a signed-in user
    # evidence: ev-de6c0e5f96 routes/web.php:181
    When the user lists the tags
    # evidence: ev-d972bfa6b7 routes/web.php:181
    Then the tags are returned

  # evidence: ev-de6c0e5f96 routes/web.php:181
  @query:ListTags @confidence:strong
  Scenario: An unauthenticated user cannot list the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Given a user who is not signed in
    # evidence: ev-de6c0e5f96 routes/web.php:181
    When the user lists the tags
    # evidence: ev-8f4702d7e7 routes/web.php:181
    Then the request is denied as unauthorized
