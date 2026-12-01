# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Bookshelf
Feature: Bookshelf
  Operations found in the code: GET /create-shelf.

  # evidence: ev-c621fd1f82 routes/web.php:48
  @query:ShowCreateBookshelfForm @confidence:strong
  Scenario: Show a create bookshelf form
    # evidence: ev-16cc83e779 routes/web.php:48
    Given a signed-in user
    # evidence: ev-c621fd1f82 routes/web.php:48
    When the user shows a create bookshelf form
    # evidence: ev-1d512b24f6 routes/web.php:48
    Then the create bookshelf form is returned

  # evidence: ev-c621fd1f82 routes/web.php:48
  @query:ShowCreateBookshelfForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create bookshelf form
    # evidence: ev-16cc83e779 routes/web.php:48
    Given a user who is not signed in
    # evidence: ev-c621fd1f82 routes/web.php:48
    When the user shows a create bookshelf form
    # evidence: ev-16cc83e779 routes/web.php:48
    Then the request is denied as unauthorized
