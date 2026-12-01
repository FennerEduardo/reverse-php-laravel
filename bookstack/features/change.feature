# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Change
Feature: Change
  Operations found in the code: GET /books/{bookSlug}/page/{pageSlug}/revision/{revisionNum}/changes, GET /books/{bookSlug}/page/{pageSlug}/revisions/{revisionId}/changes.

  # evidence: ev-48cdacebeb routes/web.php:118
  @query:ListChanges @confidence:strong
  Scenario: List the changes
    # evidence: ev-c1f195f103 routes/web.php:118
    Given a signed-in user
    # evidence: ev-48cdacebeb routes/web.php:118
    And an existing change
    # evidence: ev-48cdacebeb routes/web.php:118
    When the user lists the changes
    # evidence: ev-aeb8dc70e1 routes/web.php:118
    Then the changes are returned

  # evidence: ev-48cdacebeb routes/web.php:118
  @query:ListChanges @confidence:strong
  Scenario: An unauthenticated user cannot list the changes
    # evidence: ev-c1f195f103 routes/web.php:118
    Given a user who is not signed in
    # evidence: ev-48cdacebeb routes/web.php:118
    When the user lists the changes
    # evidence: ev-c1f195f103 routes/web.php:118
    Then the request is denied as unauthorized

  # evidence: ev-c9cb486e7f routes/web.php:123
  @query:ListRevisionsChanges @confidence:strong
  Scenario: List the revisions changes
    # evidence: ev-87d9516e26 routes/web.php:123
    Given a signed-in user
    # evidence: ev-c9cb486e7f routes/web.php:123
    And an existing revisions change
    # evidence: ev-c9cb486e7f routes/web.php:123
    When the user lists the revisions changes
    # evidence: ev-4c12a9d2cb routes/web.php:123
    Then the revisions changes are returned

  # evidence: ev-c9cb486e7f routes/web.php:123
  @query:ListRevisionsChanges @confidence:strong
  Scenario: An unauthenticated user cannot list the revisions changes
    # evidence: ev-87d9516e26 routes/web.php:123
    Given a user who is not signed in
    # evidence: ev-c9cb486e7f routes/web.php:123
    When the user lists the revisions changes
    # evidence: ev-87d9516e26 routes/web.php:123
    Then the request is denied as unauthorized
