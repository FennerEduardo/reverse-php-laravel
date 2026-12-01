# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Shelve
Feature: Shelve
  Operations found in the code: GET /api/shelves, POST /api/shelves, DELETE /api/shelves/{id}, GET /api/shelves/{id}, PUT /api/shelves/{id}, GET /shelves/{shelfSlug}/create-book, POST /shelves/{shelfSlug}/create-book, GET /shelves/{slug}/delete, GET /shelves/{slug}/edit.

  # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
  @query:ListShelves @confidence:strong
  Scenario: List the shelves
    # evidence: ev-67e741492d routes/web.php:49
    Given a signed-in user
    # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
    When the user lists the shelves
    # evidence: ev-7b9bbcea48 routes/api.php:58, ev-92e2b7354d routes/web.php:49
    Then the shelves are returned

  # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
  @query:ListShelves @confidence:strong
  Scenario: An unauthenticated user cannot list the shelves
    # evidence: ev-67e741492d routes/web.php:49
    Given a user who is not signed in
    # evidence: ev-abcde273fc routes/api.php:58, ev-f2e098d9c3 routes/web.php:49
    When the user lists the shelves
    # evidence: ev-67e741492d routes/web.php:49
    Then the request is denied as unauthorized

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateShelve @confidence:strong
  Scenario: Create a shelve
    # evidence: ev-4b9faca76b routes/web.php:50
    Given a signed-in user
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
    When the user creates a shelve
    # evidence: ev-2592d4e4c3 routes/web.php:50, ev-4dee1865e3 routes/api.php:59
    Then the shelve is created

  # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
  @command:CreateShelve @confidence:strong
  Scenario: An unauthenticated user cannot create a shelve
    # evidence: ev-4b9faca76b routes/web.php:50
    Given a user who is not signed in
    # evidence: ev-03ac705784 routes/web.php:50, ev-38a0a271c5 routes/api.php:59
    When the user creates a shelve
    # evidence: ev-4b9faca76b routes/web.php:50
    Then the request is denied as unauthorized

  # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
  @command:DeleteShelve @confidence:strong
  Scenario: Delete the shelve
    # evidence: ev-d1a87db3dd routes/web.php:55
    Given a signed-in user
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    And an existing shelve
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    When the user deletes the shelve
    # evidence: ev-1de7cb62af routes/api.php:62, ev-5229fcdda9 routes/web.php:55
    Then the shelve is deleted

  # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
  @command:DeleteShelve @confidence:strong
  Scenario: An unauthenticated user cannot delete the shelve
    # evidence: ev-d1a87db3dd routes/web.php:55
    Given a user who is not signed in
    # evidence: ev-15439336e2 routes/api.php:62, ev-e5fd261977 routes/web.php:55
    When the user deletes the shelve
    # evidence: ev-d1a87db3dd routes/web.php:55
    Then the request is denied as unauthorized

  # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
  @query:GetShelve @confidence:strong
  Scenario: Retrieve the shelve
    # evidence: ev-a3f91bfc36 routes/web.php:53
    Given a signed-in user
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    And an existing shelve
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    When the user retrieves the shelve
    # evidence: ev-42b5ec39af routes/web.php:53, ev-9e6f02257a routes/api.php:60
    Then the shelve is returned

  # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
  @query:GetShelve @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the shelve
    # evidence: ev-a3f91bfc36 routes/web.php:53
    Given a user who is not signed in
    # evidence: ev-058a67b352 routes/web.php:53, ev-7cfde04843 routes/api.php:60
    When the user retrieves the shelve
    # evidence: ev-a3f91bfc36 routes/web.php:53
    Then the request is denied as unauthorized

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateShelve @confidence:strong
  Scenario: Update the shelve
    # evidence: ev-23457833e9 routes/web.php:54
    Given a signed-in user
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    And an existing shelve
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    When the user updates the shelve
    # evidence: ev-37211b02cc routes/web.php:54, ev-e857948b1b routes/api.php:61
    Then the shelve is updated

  # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
  @command:UpdateShelve @confidence:strong
  Scenario: An unauthenticated user cannot update the shelve
    # evidence: ev-23457833e9 routes/web.php:54
    Given a user who is not signed in
    # evidence: ev-44cb11c894 routes/web.php:54, ev-6476e4f872 routes/api.php:61
    When the user updates the shelve
    # evidence: ev-23457833e9 routes/web.php:54
    Then the request is denied as unauthorized

  # evidence: ev-93bb3dacd5 routes/web.php:62
  @query:ShowCreateShelveForm @confidence:strong
  Scenario: Show the create shelve form
    # evidence: ev-e210a43ac5 routes/web.php:62
    Given a signed-in user
    # evidence: ev-93bb3dacd5 routes/web.php:62
    And an existing create shelve form
    # evidence: ev-93bb3dacd5 routes/web.php:62
    When the user shows the create shelve form
    # evidence: ev-14a851faac routes/web.php:62
    Then the create shelve form is returned

  # evidence: ev-93bb3dacd5 routes/web.php:62
  @query:ShowCreateShelveForm @confidence:strong
  Scenario: An unauthenticated user cannot show the create shelve form
    # evidence: ev-e210a43ac5 routes/web.php:62
    Given a user who is not signed in
    # evidence: ev-93bb3dacd5 routes/web.php:62
    When the user shows the create shelve form
    # evidence: ev-e210a43ac5 routes/web.php:62
    Then the request is denied as unauthorized

  # evidence: ev-ac2f227263 routes/web.php:63
  @command:CreateShelveCreateBook @confidence:strong
  Scenario: Create the shelve create book
    # evidence: ev-31a3a32584 routes/web.php:63
    Given a signed-in user
    # evidence: ev-ac2f227263 routes/web.php:63
    When the user creates the shelve create book
    # evidence: ev-b06f17b399 routes/web.php:63
    Then the shelve create book is created

  # evidence: ev-ac2f227263 routes/web.php:63
  @command:CreateShelveCreateBook @confidence:strong
  Scenario: An unauthenticated user cannot create the shelve create book
    # evidence: ev-31a3a32584 routes/web.php:63
    Given a user who is not signed in
    # evidence: ev-ac2f227263 routes/web.php:63
    When the user creates the shelve create book
    # evidence: ev-31a3a32584 routes/web.php:63
    Then the request is denied as unauthorized

  # evidence: ev-cb261106e3 routes/web.php:52
  @query:ShowDeleteShelveForm @confidence:strong
  Scenario: Show the delete shelve form
    # evidence: ev-b8776aaf70 routes/web.php:52
    Given a signed-in user
    # evidence: ev-cb261106e3 routes/web.php:52
    And an existing delete shelve form
    # evidence: ev-cb261106e3 routes/web.php:52
    When the user shows the delete shelve form
    # evidence: ev-9581f333a7 routes/web.php:52
    Then the delete shelve form is returned

  # evidence: ev-cb261106e3 routes/web.php:52
  @query:ShowDeleteShelveForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete shelve form
    # evidence: ev-b8776aaf70 routes/web.php:52
    Given a user who is not signed in
    # evidence: ev-cb261106e3 routes/web.php:52
    When the user shows the delete shelve form
    # evidence: ev-b8776aaf70 routes/web.php:52
    Then the request is denied as unauthorized

  # evidence: ev-04e6d37de3 routes/web.php:51
  @query:ShowEditShelveForm @confidence:strong
  Scenario: Show the edit shelve form
    # evidence: ev-d1a900b1f7 routes/web.php:51
    Given a signed-in user
    # evidence: ev-04e6d37de3 routes/web.php:51
    And an existing edit shelve form
    # evidence: ev-04e6d37de3 routes/web.php:51
    When the user shows the edit shelve form
    # evidence: ev-574816f18d routes/web.php:51
    Then the edit shelve form is returned

  # evidence: ev-04e6d37de3 routes/web.php:51
  @query:ShowEditShelveForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit shelve form
    # evidence: ev-d1a900b1f7 routes/web.php:51
    Given a user who is not signed in
    # evidence: ev-04e6d37de3 routes/web.php:51
    When the user shows the edit shelve form
    # evidence: ev-d1a900b1f7 routes/web.php:51
    Then the request is denied as unauthorized
