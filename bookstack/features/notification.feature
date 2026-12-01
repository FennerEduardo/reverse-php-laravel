# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Notification
Feature: Notification
  Operations found in the code: GET /my-account/notifications, PUT /my-account/notifications.

  # evidence: ev-88eff69663 routes/web.php:267
  @query:GetNotifications @confidence:strong
  Scenario: Retrieve the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267
    Given a signed-in user
    # evidence: ev-88eff69663 routes/web.php:267
    When the user retrieves the notifications
    # evidence: ev-3f007b86a8 routes/web.php:267
    Then the notifications is returned

  # evidence: ev-88eff69663 routes/web.php:267
  @query:GetNotifications @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267
    Given a user who is not signed in
    # evidence: ev-88eff69663 routes/web.php:267
    When the user retrieves the notifications
    # evidence: ev-60d687c6e8 routes/web.php:267
    Then the request is denied as unauthorized

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario: Update a notifications
    # evidence: ev-608c0112a6 routes/web.php:268
    Given a signed-in user
    # evidence: ev-89ba57f649 routes/web.php:268
    When the user updates a notifications
    # evidence: ev-95f26e82cf routes/web.php:268
    Then the notifications is updated

  # evidence: ev-89ba57f649 routes/web.php:268
  @command:UpdateNotifications @confidence:strong
  Scenario: An unauthenticated user cannot update a notifications
    # evidence: ev-608c0112a6 routes/web.php:268
    Given a user who is not signed in
    # evidence: ev-89ba57f649 routes/web.php:268
    When the user updates a notifications
    # evidence: ev-608c0112a6 routes/web.php:268
    Then the request is denied as unauthorized
