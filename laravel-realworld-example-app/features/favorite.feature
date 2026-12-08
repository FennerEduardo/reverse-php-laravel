# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Favorite
Feature: Favorite
  Operations found in the code: DELETE /api/articles/{article}/favorite, POST /api/articles/{article}/favorite.

  # evidence: ev-c61a3f120d routes/api.php:28
  @command:DeleteFavorite @confidence:strong
  Scenario: Delete the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Given a signed-in user
    # evidence: ev-c61a3f120d routes/api.php:28
    And an existing favorite
    # evidence: ev-c61a3f120d routes/api.php:28
    When the user deletes the favorite
    # evidence: ev-35991d4044 routes/api.php:28
    Then the favorite is deleted

  # evidence: ev-c61a3f120d routes/api.php:28
  @command:DeleteFavorite @confidence:strong
  Scenario: An unauthenticated user cannot delete the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Given a user who is not signed in
    # evidence: ev-c61a3f120d routes/api.php:28
    When the user deletes the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Then the request is denied as unauthorized

  # evidence: ev-3cf47eef8f routes/api.php:27
  @command:AddFavorite @confidence:strong
  Scenario: Add the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Given a signed-in user
    # evidence: ev-3cf47eef8f routes/api.php:27
    And an existing favorite
    # evidence: ev-3cf47eef8f routes/api.php:27
    When the user adds the favorite
    # evidence: ev-9119c64745 routes/api.php:27
    Then the favorite is added

  # evidence: ev-3cf47eef8f routes/api.php:27
  @command:AddFavorite @confidence:strong
  Scenario: An unauthenticated user cannot add the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Given a user who is not signed in
    # evidence: ev-3cf47eef8f routes/api.php:27
    When the user adds the favorite
    # evidence: ev-9f5b9ab346 app/Http/Controllers/Api/FavoriteController.php:19
    Then the request is denied as unauthorized
