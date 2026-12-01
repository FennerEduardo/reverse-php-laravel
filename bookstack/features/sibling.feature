# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Sibling
Feature: Sibling
  Operations found in the code: GET /search/entity/siblings.

  # evidence: ev-18014c6c9b routes/web.php:199
  @query:SearchSiblings @confidence:strong
  Scenario: Search a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Given a signed-in user
    # evidence: ev-18014c6c9b routes/web.php:199
    When the user searches a siblings
    # evidence: ev-99b7356a9c routes/web.php:199
    Then the siblings is returned

  # evidence: ev-18014c6c9b routes/web.php:199
  @query:SearchSiblings @confidence:strong
  Scenario: An unauthenticated user cannot search a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Given a user who is not signed in
    # evidence: ev-18014c6c9b routes/web.php:199
    When the user searches a siblings
    # evidence: ev-e25a973c5c routes/web.php:199
    Then the request is denied as unauthorized
