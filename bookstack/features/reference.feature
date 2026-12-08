# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Reference
Feature: Reference
  Operations found in the code: GET /books/{bookSlug}/chapter/{chapterSlug}/references, GET /books/{bookSlug}/page/{pageSlug}/references, GET /books/{slug}/references, GET /shelves/{slug}/references.
  References: JointPermission.

  # evidence: ev-edb0633d13 routes/web.php:145
  @query:ListBooksChapterReferences @confidence:strong
  Scenario: List the books chapter references
    # evidence: ev-069c7dacdd routes/web.php:145
    Given a signed-in user
    # evidence: ev-edb0633d13 routes/web.php:145
    And an existing books chapter reference
    # evidence: ev-edb0633d13 routes/web.php:145
    When the user lists the books chapter references
    # evidence: ev-e767da0b7d routes/web.php:145
    Then the books chapter references are returned

  # evidence: ev-edb0633d13 routes/web.php:145
  @query:ListBooksChapterReferences @confidence:strong
  Scenario: An unauthenticated user cannot list the books chapter references
    # evidence: ev-069c7dacdd routes/web.php:145
    Given a user who is not signed in
    # evidence: ev-edb0633d13 routes/web.php:145
    When the user lists the books chapter references
    # evidence: ev-069c7dacdd routes/web.php:145
    Then the request is denied as unauthorized

  # evidence: ev-283dc089c2 routes/web.php:109
  @query:ListBooksPageReferences @confidence:strong
  Scenario: List the books page references
    # evidence: ev-88c8ffa14d routes/web.php:109
    Given a signed-in user
    # evidence: ev-283dc089c2 routes/web.php:109
    And an existing books page reference
    # evidence: ev-283dc089c2 routes/web.php:109
    When the user lists the books page references
    # evidence: ev-e73f7cdb68 routes/web.php:109
    Then the books page references are returned

  # evidence: ev-283dc089c2 routes/web.php:109
  @query:ListBooksPageReferences @confidence:strong
  Scenario: An unauthenticated user cannot list the books page references
    # evidence: ev-88c8ffa14d routes/web.php:109
    Given a user who is not signed in
    # evidence: ev-283dc089c2 routes/web.php:109
    When the user lists the books page references
    # evidence: ev-88c8ffa14d routes/web.php:109
    Then the request is denied as unauthorized

  # evidence: ev-edfb61571d routes/web.php:82
  @query:BookReference @confidence:strong
  Scenario: Book the reference
    # evidence: ev-f16d53cdf7 routes/web.php:82
    Given a signed-in user
    # evidence: ev-edfb61571d routes/web.php:82
    And an existing reference
    # evidence: ev-edfb61571d routes/web.php:82
    When the user books the reference
    # evidence: ev-24d8c048c9 routes/web.php:82
    Then the reference is returned

  # evidence: ev-edfb61571d routes/web.php:82
  @query:BookReference @confidence:strong
  Scenario: An unauthenticated user cannot book the reference
    # evidence: ev-f16d53cdf7 routes/web.php:82
    Given a user who is not signed in
    # evidence: ev-edfb61571d routes/web.php:82
    When the user books the reference
    # evidence: ev-f16d53cdf7 routes/web.php:82
    Then the request is denied as unauthorized

  # evidence: ev-3d89280dbc routes/web.php:59
  @query:ListReferences @confidence:strong
  Scenario: List the references
    # evidence: ev-84ff8150f7 routes/web.php:59
    Given a signed-in user
    # evidence: ev-3d89280dbc routes/web.php:59
    And an existing reference
    # evidence: ev-3d89280dbc routes/web.php:59
    When the user lists the references
    # evidence: ev-9822c1359b routes/web.php:59
    Then the references are returned

  # evidence: ev-3d89280dbc routes/web.php:59
  @query:ListReferences @confidence:strong
  Scenario: An unauthenticated user cannot list the references
    # evidence: ev-84ff8150f7 routes/web.php:59
    Given a user who is not signed in
    # evidence: ev-3d89280dbc routes/web.php:59
    When the user lists the references
    # evidence: ev-84ff8150f7 routes/web.php:59
    Then the request is denied as unauthorized
