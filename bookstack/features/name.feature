# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Name
Feature: Name
  Operations found in the code: GET /api/tags/names.

  # evidence: ev-3424ab607b routes/api.php:115
  @query:ListNames @confidence:inferred
  Scenario: List the names
    # evidence: ev-3424ab607b routes/api.php:115
    When the user lists the names
    # evidence: ev-be6ccaa393 routes/api.php:115
    Then the names are returned
