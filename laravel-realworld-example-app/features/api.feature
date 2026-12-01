# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Api
Feature: Api
  Operations found in the code: GET /.

  # evidence: ev-8aec3cceb7 routes/web.php:14
  @query:ListApis @confidence:inferred
  Scenario: List the apis
    # evidence: ev-8aec3cceb7 routes/web.php:14
    When the user lists the apis
    # evidence: ev-d0bd2c747b routes/web.php:14
    Then the apises are returned
