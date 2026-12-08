# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Bookshelf
Feature: Bookshelf
  Operations found in the code: GET /create-shelf, GET /shelves/{slug}/delete, GET /shelves/{slug}/edit.
  References: Book, Image.

  # evidence: ev-c621fd1f82 routes/web.php:48
  @query:ShowCreateBookshelfForm @confidence:strong
  Scenario: Show a create bookshelf form
    # evidence: ev-16cc83e779 routes/web.php:48, ev-a8fac34f0b app/Entities/Controllers/BookshelfController.php:62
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

  # evidence: ev-c621fd1f82 routes/web.php:48
  @query:ShowCreateBookshelfForm @confidence:strong
  Scenario: A user without the bookshelf-create-all permission cannot show a create bookshelf form
    # evidence: ev-a8fac34f0b app/Entities/Controllers/BookshelfController.php:62
    Given a user without the "bookshelf-create-all" permission
    # evidence: ev-c621fd1f82 routes/web.php:48
    When the user shows a create bookshelf form
    # evidence: ev-a8fac34f0b app/Entities/Controllers/BookshelfController.php:62
    Then the request is denied as forbidden

  # evidence: ev-cb261106e3 routes/web.php:52
  @query:ShowDeleteBookshelfForm @confidence:strong
  Scenario: Show the delete bookshelf form
    # evidence: ev-1364ae9299 app/Entities/Controllers/BookshelfController.php:197, ev-b8776aaf70 routes/web.php:52
    Given a signed-in user
    # evidence: ev-cb261106e3 routes/web.php:52
    And an existing bookshelf
    # evidence: ev-cb261106e3 routes/web.php:52
    When the user shows the delete bookshelf form
    # evidence: ev-9581f333a7 routes/web.php:52
    Then the delete bookshelf form is returned

  # evidence: ev-cb261106e3 routes/web.php:52
  @query:ShowDeleteBookshelfForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete bookshelf form
    # evidence: ev-b8776aaf70 routes/web.php:52
    Given a user who is not signed in
    # evidence: ev-cb261106e3 routes/web.php:52
    When the user shows the delete bookshelf form
    # evidence: ev-b8776aaf70 routes/web.php:52
    Then the request is denied as unauthorized

  # evidence: ev-cb261106e3 routes/web.php:52
  @query:ShowDeleteBookshelfForm @confidence:strong
  Scenario: A user without the bookshelf-delete permission cannot show the delete bookshelf form
    # evidence: ev-1364ae9299 app/Entities/Controllers/BookshelfController.php:197
    Given a user without the "bookshelf-delete" permission
    # evidence: ev-cb261106e3 routes/web.php:52
    When the user shows the delete bookshelf form
    # evidence: ev-1364ae9299 app/Entities/Controllers/BookshelfController.php:197
    Then the request is denied as forbidden

  # evidence: ev-04e6d37de3 routes/web.php:51
  @query:ShowEditBookshelfForm @confidence:strong
  Scenario: Show the edit bookshelf form
    # evidence: ev-bf3defe94c app/Entities/Controllers/BookshelfController.php:145, ev-d1a900b1f7 routes/web.php:51
    Given a signed-in user
    # evidence: ev-04e6d37de3 routes/web.php:51
    And an existing bookshelf
    # evidence: ev-04e6d37de3 routes/web.php:51
    When the user shows the edit bookshelf form
    # evidence: ev-574816f18d routes/web.php:51
    Then the edit bookshelf form is returned

  # evidence: ev-04e6d37de3 routes/web.php:51
  @query:ShowEditBookshelfForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit bookshelf form
    # evidence: ev-d1a900b1f7 routes/web.php:51
    Given a user who is not signed in
    # evidence: ev-04e6d37de3 routes/web.php:51
    When the user shows the edit bookshelf form
    # evidence: ev-d1a900b1f7 routes/web.php:51
    Then the request is denied as unauthorized

  # evidence: ev-04e6d37de3 routes/web.php:51
  @query:ShowEditBookshelfForm @confidence:strong
  Scenario: A user without the bookshelf-update permission cannot show the edit bookshelf form
    # evidence: ev-bf3defe94c app/Entities/Controllers/BookshelfController.php:145
    Given a user without the "bookshelf-update" permission
    # evidence: ev-04e6d37de3 routes/web.php:51
    When the user shows the edit bookshelf form
    # evidence: ev-bf3defe94c app/Entities/Controllers/BookshelfController.php:145
    Then the request is denied as forbidden
