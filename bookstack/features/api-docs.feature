# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ApiDocs
Feature: ApiDocs
  Operations found in the code: GET /api, GET /api/docs.json.

  # evidence: ev-dda295c48e routes/web.php:41
  @query:ListApiDocs @confidence:strong
  Scenario: List the api docs
    # evidence: ev-3cdccd96df routes/web.php:41
    Given a signed-in user
    # evidence: ev-dda295c48e routes/web.php:41
    When the user lists the api docs
    # evidence: ev-4b69ba6d6f routes/web.php:41
    Then the api doces are returned

  # evidence: ev-dda295c48e routes/web.php:41
  @query:ListApiDocs @confidence:strong
  Scenario: An unauthenticated user cannot list the api docs
    # evidence: ev-3cdccd96df routes/web.php:41
    Given a user who is not signed in
    # evidence: ev-dda295c48e routes/web.php:41
    When the user lists the api docs
    # evidence: ev-3cdccd96df routes/web.php:41
    Then the request is denied as unauthorized

  # evidence: ev-0b5c2659bb routes/api.php:83
  @query:ListDocsJsonApiDocs @confidence:inferred
  Scenario: List the docs json api docs
    # evidence: ev-0b5c2659bb routes/api.php:83
    When the user lists the docs json api docs
    # evidence: ev-54c18a2d1a routes/api.php:83
    Then the docs json api doces are returned
