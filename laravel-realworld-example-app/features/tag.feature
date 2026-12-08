# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Tag
Feature: Tag
  Operations found in the code: GET /api/tags.
  References: Article.

  # evidence: ev-9682d80c7a routes/api.php:42
  @query:ListTags @confidence:inferred
  Scenario: List the tags
    # evidence: ev-9682d80c7a routes/api.php:42
    When the user lists the tags
    # evidence: ev-9158b01ba6 routes/api.php:42
    Then the tags are returned
