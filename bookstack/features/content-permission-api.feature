# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ContentPermissionApi
Feature: ContentPermissionApi
  Operations found in the code: GET /api/content-permissions/{contentType}/{contentId}, PUT /api/content-permissions/{contentType}/{contentId}.

  # evidence: ev-71f2b7151d routes/api.php:80
  @query:GetContentPermissionApi @confidence:inferred
  Scenario: Retrieve the content permission api
    # evidence: ev-71f2b7151d routes/api.php:80
    Given an existing content permission api
    # evidence: ev-71f2b7151d routes/api.php:80
    When the user retrieves the content permission api
    # evidence: ev-d2cd45290c routes/api.php:80
    Then the content permission api is returned

  # evidence: ev-bffc54ad66 routes/api.php:81
  @command:UpdateContentPermissionApi @confidence:inferred
  Scenario: Update the content permission api
    # evidence: ev-bffc54ad66 routes/api.php:81
    Given an existing content permission api
    # evidence: ev-bffc54ad66 routes/api.php:81
    When the user updates the content permission api
    # evidence: ev-3622de9271 routes/api.php:81
    Then the content permission api is updated
