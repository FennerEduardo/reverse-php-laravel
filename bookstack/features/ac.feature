# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Ac
Feature: Ac
  Operations found in the code: GET /saml2/acs, POST /saml2/acs.

  # evidence: ev-cde6034958 routes/web.php:370
  @query:ProcessAcs @confidence:inferred
  Scenario: Process an acs
    # evidence: ev-cde6034958 routes/web.php:370
    When the user processes an acs
    # evidence: ev-4126b050d1 routes/web.php:370
    Then the acs is returned

  # evidence: ev-ad1b18cf27 routes/web.php:365
  @command:StartAcs @confidence:inferred
  Scenario: Start an acs
    # evidence: ev-ad1b18cf27 routes/web.php:365
    When the user starts an acs
    # evidence: ev-8f431f13b9 routes/web.php:365
    Then the acs is started
