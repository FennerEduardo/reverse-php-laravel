# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:CleanupImage
Feature: CleanupImage
  Operations found in the code: DELETE /settings/maintenance/cleanup-images.

  # evidence: ev-0769d62083 routes/web.php:236
  @command:DeleteCleanupImage @confidence:strong
  Scenario: Delete a cleanup image
    # evidence: ev-6228f16def routes/web.php:236
    Given a signed-in user
    # evidence: ev-0769d62083 routes/web.php:236
    When the user deletes a cleanup image
    # evidence: ev-3eb8612bf5 routes/web.php:236
    Then the cleanup image is deleted

  # evidence: ev-0769d62083 routes/web.php:236
  @command:DeleteCleanupImage @confidence:strong
  Scenario: An unauthenticated user cannot delete a cleanup image
    # evidence: ev-6228f16def routes/web.php:236
    Given a user who is not signed in
    # evidence: ev-0769d62083 routes/web.php:236
    When the user deletes a cleanup image
    # evidence: ev-6228f16def routes/web.php:236
    Then the request is denied as unauthorized
