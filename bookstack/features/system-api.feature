# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:SystemApi
Feature: SystemApi
  Operations found in the code: GET /api/system.

  # evidence: ev-cd093607bf routes/api.php:113
  @query:ViewSystemPage @confidence:inferred
  Scenario: View the system page
    # evidence: ev-cd093607bf routes/api.php:113
    When the user views the system page
    # evidence: ev-d163177e6a routes/api.php:113
    Then the system page is returned
