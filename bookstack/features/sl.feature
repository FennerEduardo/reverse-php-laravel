# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Sl
Feature: Sl
  Operations found in the code: GET /saml2/sls.

  # evidence: ev-1c203cc3a0 routes/web.php:364
  @query:ListSls @confidence:inferred
  Scenario: List the sls
    # evidence: ev-1c203cc3a0 routes/web.php:364
    When the user lists the sls
    # evidence: ev-73a4920748 routes/web.php:364
    Then the sls are returned
