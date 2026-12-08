# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Watch
Feature: Watch
  Operations found in the code: PUT /watching/update.
  References: JointPermission.

  # evidence: ev-04c21577f1 routes/web.php:218
  @command:UpdateWatch @confidence:strong
  Scenario: Update a watch
    # evidence: ev-5afa96b77a routes/web.php:218, ev-727c2ae957 app/Activity/Controllers/WatchController.php:15
    Given a signed-in user
    # evidence: ev-04c21577f1 routes/web.php:218
    When the user updates a watch
    # evidence: ev-1399ad62d3 routes/web.php:218
    Then the watch is updated

  # evidence: ev-04c21577f1 routes/web.php:218
  @command:UpdateWatch @confidence:strong
  Scenario: An unauthenticated user cannot update a watch
    # evidence: ev-5afa96b77a routes/web.php:218
    Given a user who is not signed in
    # evidence: ev-04c21577f1 routes/web.php:218
    When the user updates a watch
    # evidence: ev-5afa96b77a routes/web.php:218
    Then the request is denied as unauthorized

  # evidence: ev-04c21577f1 routes/web.php:218
  @command:UpdateWatch @confidence:strong
  Scenario: A user without the receive-notifications permission cannot update a watch
    # evidence: ev-727c2ae957 app/Activity/Controllers/WatchController.php:15
    Given a user without the "receive-notifications" permission
    # evidence: ev-04c21577f1 routes/web.php:218
    When the user updates a watch
    # evidence: ev-727c2ae957 app/Activity/Controllers/WatchController.php:15
    Then the request is denied as forbidden
