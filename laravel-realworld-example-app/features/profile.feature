# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Profile
Feature: Profile
  Operations found in the code: GET /api/profiles/{user}, DELETE /api/profiles/{user}/follow, POST /api/profiles/{user}/follow.

  # evidence: ev-2f5708aed5 routes/api.php:22
  @query:GetProfile @confidence:inferred
  Scenario: Retrieve the profile
    # evidence: ev-2f5708aed5 routes/api.php:22
    Given an existing profile
    # evidence: ev-2f5708aed5 routes/api.php:22
    When the user retrieves the profile
    # evidence: ev-7676f45fda routes/api.php:22
    Then the profile is returned

  # evidence: ev-d6f4dca744 routes/api.php:24
  @command:DeleteProfile @confidence:inferred
  Scenario: Delete the profile
    # evidence: ev-d6f4dca744 routes/api.php:24
    Given an existing profile
    # evidence: ev-d6f4dca744 routes/api.php:24
    When the user deletes the profile
    # evidence: ev-8ca29ccf50 routes/api.php:24
    Then the profile is deleted

  # evidence: ev-775ff24341 routes/api.php:23
  @command:FollowProfile @confidence:inferred
  Scenario: Follow the profile
    # evidence: ev-775ff24341 routes/api.php:23
    Given an existing profile
    # evidence: ev-775ff24341 routes/api.php:23
    When the user follows the profile
    # evidence: ev-91ac68ac50 routes/api.php:23
    Then the profile is followed
