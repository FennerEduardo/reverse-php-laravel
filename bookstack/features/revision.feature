# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Revision
Feature: Revision
  Operations found in the code: GET /books/{bookSlug}/page/{pageSlug}/revisions, GET /books/{bookSlug}/page/{pageSlug}/revisions/{revisionId}.

  # evidence: ev-6793e0941a routes/web.php:116
  @query:ListRevisions @confidence:strong
  Scenario: List the revisions
    # evidence: ev-c49c677e04 routes/web.php:116
    Given a signed-in user
    # evidence: ev-6793e0941a routes/web.php:116
    And an existing revision
    # evidence: ev-6793e0941a routes/web.php:116
    When the user lists the revisions
    # evidence: ev-0107ee4e89 routes/web.php:116
    Then the revisions are returned

  # evidence: ev-6793e0941a routes/web.php:116
  @query:ListRevisions @confidence:strong
  Scenario: An unauthenticated user cannot list the revisions
    # evidence: ev-c49c677e04 routes/web.php:116
    Given a user who is not signed in
    # evidence: ev-6793e0941a routes/web.php:116
    When the user lists the revisions
    # evidence: ev-c49c677e04 routes/web.php:116
    Then the request is denied as unauthorized

  # evidence: ev-518f427144 routes/web.php:122
  @query:GetId @confidence:strong
  Scenario: Retrieve the id
    # evidence: ev-cbc3a02927 routes/web.php:122
    Given a signed-in user
    # evidence: ev-518f427144 routes/web.php:122
    And an existing id
    # evidence: ev-518f427144 routes/web.php:122
    When the user retrieves the id
    # evidence: ev-a1b2ee9370 routes/web.php:122
    Then the id is returned

  # evidence: ev-518f427144 routes/web.php:122
  @query:GetId @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the id
    # evidence: ev-cbc3a02927 routes/web.php:122
    Given a user who is not signed in
    # evidence: ev-518f427144 routes/web.php:122
    When the user retrieves the id
    # evidence: ev-cbc3a02927 routes/web.php:122
    Then the request is denied as unauthorized
