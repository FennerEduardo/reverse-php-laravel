# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:RebuildThumbnail
Feature: RebuildThumbnail
  Operations found in the code: PUT /images/{id}/rebuild-thumbnails.

  # evidence: ev-80c342a3a7 routes/web.php:160
  @command:UpdateRebuildThumbnail @confidence:strong
  Scenario: Update the rebuild thumbnail
    # evidence: ev-e33994fdf4 routes/web.php:160
    Given a signed-in user
    # evidence: ev-80c342a3a7 routes/web.php:160
    And an existing rebuild thumbnail
    # evidence: ev-80c342a3a7 routes/web.php:160
    When the user updates the rebuild thumbnail
    # evidence: ev-e464464b98 routes/web.php:160
    Then the rebuild thumbnail is updated

  # evidence: ev-80c342a3a7 routes/web.php:160
  @command:UpdateRebuildThumbnail @confidence:strong
  Scenario: An unauthenticated user cannot update the rebuild thumbnail
    # evidence: ev-e33994fdf4 routes/web.php:160
    Given a user who is not signed in
    # evidence: ev-80c342a3a7 routes/web.php:160
    When the user updates the rebuild thumbnail
    # evidence: ev-e33994fdf4 routes/web.php:160
    Then the request is denied as unauthorized
