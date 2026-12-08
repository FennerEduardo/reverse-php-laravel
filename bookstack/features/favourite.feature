# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Favourite
Feature: Favourite
  Operations found in the code: GET /favourites, POST /favourites/add, POST /favourites/remove.
  References: JointPermission.

  # evidence: ev-e8bc12961a routes/web.php:213
  @query:ListFavourites @confidence:strong
  Scenario: List the favourites
    # evidence: ev-b07d512f65 routes/web.php:213
    Given a signed-in user
    # evidence: ev-e8bc12961a routes/web.php:213
    When the user lists the favourites
    # evidence: ev-a13b39bb46 routes/web.php:213
    Then the favourites are returned

  # evidence: ev-e8bc12961a routes/web.php:213
  @query:ListFavourites @confidence:strong
  Scenario: An unauthenticated user cannot list the favourites
    # evidence: ev-b07d512f65 routes/web.php:213
    Given a user who is not signed in
    # evidence: ev-e8bc12961a routes/web.php:213
    When the user lists the favourites
    # evidence: ev-b07d512f65 routes/web.php:213
    Then the request is denied as unauthorized

  # evidence: ev-a0bace2abc routes/web.php:214
  @command:AddFavourite @confidence:strong
  Scenario: Add a favourite
    # evidence: ev-884c60a809 routes/web.php:214
    Given a signed-in user
    # evidence: ev-a0bace2abc routes/web.php:214
    When the user adds a favourite
    # evidence: ev-fb33bf7e44 routes/web.php:214
    Then the favourite is added

  # evidence: ev-a0bace2abc routes/web.php:214
  @command:AddFavourite @confidence:strong
  Scenario: An unauthenticated user cannot add a favourite
    # evidence: ev-884c60a809 routes/web.php:214
    Given a user who is not signed in
    # evidence: ev-a0bace2abc routes/web.php:214
    When the user adds a favourite
    # evidence: ev-884c60a809 routes/web.php:214
    Then the request is denied as unauthorized

  # evidence: ev-67c1609f13 routes/web.php:215
  @command:DeleteFavourite @confidence:strong
  Scenario: Delete a favourite
    # evidence: ev-0988bf0237 routes/web.php:215
    Given a signed-in user
    # evidence: ev-67c1609f13 routes/web.php:215
    When the user deletes a favourite
    # evidence: ev-bfe0eed06f routes/web.php:215
    Then the favourite is deleted

  # evidence: ev-67c1609f13 routes/web.php:215
  @command:DeleteFavourite @confidence:strong
  Scenario: An unauthenticated user cannot delete a favourite
    # evidence: ev-0988bf0237 routes/web.php:215
    Given a user who is not signed in
    # evidence: ev-67c1609f13 routes/web.php:215
    When the user deletes a favourite
    # evidence: ev-0988bf0237 routes/web.php:215
    Then the request is denied as unauthorized
