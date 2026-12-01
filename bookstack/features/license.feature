# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:License
Feature: License
  Operations found in the code: GET /licenses.

  # evidence: ev-feceed9585 routes/web.php:30
  @query:ListLicenses @confidence:inferred
  Scenario: List the licenses
    # evidence: ev-feceed9585 routes/web.php:30
    When the user lists the licenses
    # evidence: ev-51478c7380 routes/web.php:30
    Then the licenses are returned
