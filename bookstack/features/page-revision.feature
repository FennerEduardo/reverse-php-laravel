# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:PageRevision
Feature: PageRevision
  Operations found in the code: GET /books/{bookSlug}/page/{pageSlug}/revision/{revisionNum}/changes, GET /books/{bookSlug}/page/{pageSlug}/revisions, GET /books/{bookSlug}/page/{pageSlug}/revisions/{revisionId}, GET /books/{bookSlug}/page/{pageSlug}/revisions/{revisionId}/changes.
  References: Page, User.

  # evidence: ev-48cdacebeb routes/web.php:118
  @query:ListRevisionChangesPageRevisiones @confidence:strong
  Scenario: List the revision changes page revisiones
    # evidence: ev-127f33490e app/Entities/Controllers/PageRevisionController.php:121, ev-c1f195f103 routes/web.php:118
    Given a signed-in user
    # evidence: ev-48cdacebeb routes/web.php:118
    And an existing revision changes page revisione
    # evidence: ev-48cdacebeb routes/web.php:118
    When the user lists the revision changes page revisiones
    # evidence: ev-aeb8dc70e1 routes/web.php:118
    Then the revision changes page revisiones are returned

  # evidence: ev-48cdacebeb routes/web.php:118
  @query:ListRevisionChangesPageRevisiones @confidence:strong
  Scenario: An unauthenticated user cannot list the revision changes page revisiones
    # evidence: ev-c1f195f103 routes/web.php:118
    Given a user who is not signed in
    # evidence: ev-48cdacebeb routes/web.php:118
    When the user lists the revision changes page revisiones
    # evidence: ev-c1f195f103 routes/web.php:118
    Then the request is denied as unauthorized

  # evidence: ev-48cdacebeb routes/web.php:118
  @query:ListRevisionChangesPageRevisiones @confidence:strong
  Scenario: A user without the revision-view-all permission cannot list the revision changes page revisiones
    # evidence: ev-127f33490e app/Entities/Controllers/PageRevisionController.php:121
    Given a user without the "revision-view-all" permission
    # evidence: ev-48cdacebeb routes/web.php:118
    When the user lists the revision changes page revisiones
    # evidence: ev-127f33490e app/Entities/Controllers/PageRevisionController.php:121
    Then the request is denied as forbidden

  # evidence: ev-6793e0941a routes/web.php:116
  @query:ListPageRevisiones @confidence:strong
  Scenario: List the page revisiones
    # evidence: ev-ac4757c6bd app/Entities/Controllers/PageRevisionController.php:44, ev-c49c677e04 routes/web.php:116
    Given a signed-in user
    # evidence: ev-6793e0941a routes/web.php:116
    And an existing page revisione
    # evidence: ev-6793e0941a routes/web.php:116
    When the user lists the page revisiones
    # evidence: ev-0107ee4e89 routes/web.php:116
    Then the page revisiones are returned

  # evidence: ev-6793e0941a routes/web.php:116
  @query:ListPageRevisiones @confidence:strong
  Scenario: An unauthenticated user cannot list the page revisiones
    # evidence: ev-c49c677e04 routes/web.php:116
    Given a user who is not signed in
    # evidence: ev-6793e0941a routes/web.php:116
    When the user lists the page revisiones
    # evidence: ev-c49c677e04 routes/web.php:116
    Then the request is denied as unauthorized

  # evidence: ev-6793e0941a routes/web.php:116
  @query:ListPageRevisiones @confidence:strong
  Scenario: A user without the revision-view-all permission cannot list the page revisiones
    # evidence: ev-ac4757c6bd app/Entities/Controllers/PageRevisionController.php:44
    Given a user without the "revision-view-all" permission
    # evidence: ev-6793e0941a routes/web.php:116
    When the user lists the page revisiones
    # evidence: ev-ac4757c6bd app/Entities/Controllers/PageRevisionController.php:44
    Then the request is denied as forbidden

  # evidence: ev-518f427144 routes/web.php:122
  @query:GetPageRevisionById @confidence:strong
  Scenario: Retrieve the page revision by id
    # evidence: ev-cbc3a02927 routes/web.php:122, ev-fbe447d70d app/Entities/Controllers/PageRevisionController.php:92
    Given a signed-in user
    # evidence: ev-518f427144 routes/web.php:122
    And an existing page revision by id
    # evidence: ev-518f427144 routes/web.php:122
    When the user retrieves the page revision by id
    # evidence: ev-a1b2ee9370 routes/web.php:122
    Then the page revision by id is returned

  # evidence: ev-518f427144 routes/web.php:122
  @query:GetPageRevisionById @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the page revision by id
    # evidence: ev-cbc3a02927 routes/web.php:122
    Given a user who is not signed in
    # evidence: ev-518f427144 routes/web.php:122
    When the user retrieves the page revision by id
    # evidence: ev-cbc3a02927 routes/web.php:122
    Then the request is denied as unauthorized

  # evidence: ev-518f427144 routes/web.php:122
  @query:GetPageRevisionById @confidence:strong
  Scenario: A user without the revision-view-all permission cannot retrieve the page revision by id
    # evidence: ev-fbe447d70d app/Entities/Controllers/PageRevisionController.php:92
    Given a user without the "revision-view-all" permission
    # evidence: ev-518f427144 routes/web.php:122
    When the user retrieves the page revision by id
    # evidence: ev-fbe447d70d app/Entities/Controllers/PageRevisionController.php:92
    Then the request is denied as forbidden

  # evidence: ev-c9cb486e7f routes/web.php:123
  @query:ListChangesPageRevisiones @confidence:strong
  Scenario: List the changes page revisiones
    # evidence: ev-56764796c9 app/Entities/Controllers/PageRevisionController.php:136, ev-87d9516e26 routes/web.php:123
    Given a signed-in user
    # evidence: ev-c9cb486e7f routes/web.php:123
    And an existing changes page revisione
    # evidence: ev-c9cb486e7f routes/web.php:123
    When the user lists the changes page revisiones
    # evidence: ev-4c12a9d2cb routes/web.php:123
    Then the changes page revisiones are returned

  # evidence: ev-c9cb486e7f routes/web.php:123
  @query:ListChangesPageRevisiones @confidence:strong
  Scenario: An unauthenticated user cannot list the changes page revisiones
    # evidence: ev-87d9516e26 routes/web.php:123
    Given a user who is not signed in
    # evidence: ev-c9cb486e7f routes/web.php:123
    When the user lists the changes page revisiones
    # evidence: ev-87d9516e26 routes/web.php:123
    Then the request is denied as unauthorized

  # evidence: ev-c9cb486e7f routes/web.php:123
  @query:ListChangesPageRevisiones @confidence:strong
  Scenario: A user without the revision-view-all permission cannot list the changes page revisiones
    # evidence: ev-56764796c9 app/Entities/Controllers/PageRevisionController.php:136
    Given a user without the "revision-view-all" permission
    # evidence: ev-c9cb486e7f routes/web.php:123
    When the user lists the changes page revisiones
    # evidence: ev-56764796c9 app/Entities/Controllers/PageRevisionController.php:136
    Then the request is denied as forbidden
