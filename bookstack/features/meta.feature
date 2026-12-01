# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Meta
Feature: Meta
  Operations found in the code: GET /manifest.json, GET /opensearch.xml.

  # evidence: ev-21866847d4 routes/web.php:29
  @query:ViewManifestPage @confidence:inferred
  Scenario: View the manifest page
    # evidence: ev-21866847d4 routes/web.php:29
    When the user views the manifest page
    # evidence: ev-4c500995b7 routes/web.php:29
    Then the manifest page is returned

  # evidence: ev-83b657d420 routes/web.php:31
  @query:ViewOpensearchPage @confidence:inferred
  Scenario: View the opensearch page
    # evidence: ev-83b657d420 routes/web.php:31
    When the user views the opensearch page
    # evidence: ev-561728df95 routes/web.php:31
    Then the opensearch page is returned
