# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:CopyPermission
Feature: CopyPermission
  Operations found in the code: POST /shelves/{slug}/copy-permissions.

  # evidence: ev-4350efed39 routes/web.php:58
  @command:CreateCopyPermission @confidence:strong
  Scenario: Create the copy permission
    # evidence: ev-0697e6db3d routes/web.php:58
    Given a signed-in user
    # evidence: ev-4350efed39 routes/web.php:58
    When the user creates the copy permission
    # evidence: ev-7526cfd517 routes/web.php:58
    Then the copy permission is created

  # evidence: ev-4350efed39 routes/web.php:58
  @command:CreateCopyPermission @confidence:strong
  Scenario: An unauthenticated user cannot create the copy permission
    # evidence: ev-0697e6db3d routes/web.php:58
    Given a user who is not signed in
    # evidence: ev-4350efed39 routes/web.php:58
    When the user creates the copy permission
    # evidence: ev-0697e6db3d routes/web.php:58
    Then the request is denied as unauthorized
