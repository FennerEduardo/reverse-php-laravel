# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Comment
Feature: Comment
  Operations found in the code: GET /api/comments, POST /api/comments, DELETE /api/comments/{id}, GET /api/comments/{id}, PUT /api/comments/{id}, DELETE /comment/{id}, PUT /comment/{id}, PUT /comment/{id}/archive, PUT /comment/{id}/unarchive, POST /comment/{pageId}.
  References: JointPermission.

  # evidence: ev-1241d0f1d2 routes/api.php:74
  @query:ListComments @confidence:inferred
  Scenario: List the comments
    # evidence: ev-1241d0f1d2 routes/api.php:74
    When the user lists the comments
    # evidence: ev-4994d13e37 routes/api.php:74
    Then the comments are returned

  # evidence: ev-da8df01a33 routes/api.php:75
  @command:CreateComment @confidence:strong
  Scenario: Create a comment
    # evidence: ev-334eef092d app/Activity/Controllers/CommentApiController.php:65
    Given a signed-in user
    # evidence: ev-da8df01a33 routes/api.php:75
    When the user creates a comment
    # evidence: ev-98a6ad6dea routes/api.php:75
    Then the comment is created

  # evidence: ev-da8df01a33 routes/api.php:75
  @command:CreateComment @confidence:strong
  Scenario: A user without the comment-create-all permission cannot create a comment
    # evidence: ev-334eef092d app/Activity/Controllers/CommentApiController.php:65
    Given a user without the "comment-create-all" permission
    # evidence: ev-da8df01a33 routes/api.php:75
    When the user creates a comment
    # evidence: ev-334eef092d app/Activity/Controllers/CommentApiController.php:65
    Then the request is denied as forbidden

  # evidence: ev-147817570a routes/api.php:78
  @command:DeleteCommentComments @confidence:strong
  Scenario: Delete the comment comments
    # evidence: ev-1ee98afb5b app/Activity/Controllers/CommentApiController.php:142
    Given a signed-in user
    # evidence: ev-147817570a routes/api.php:78
    And an existing comment comments
    # evidence: ev-147817570a routes/api.php:78
    When the user deletes the comment comments
    # evidence: ev-01e174496a routes/api.php:78
    Then the comment comments is deleted

  # evidence: ev-147817570a routes/api.php:78
  @command:DeleteCommentComments @confidence:strong
  Scenario: A user without the comment-delete permission cannot delete the comment comments
    # evidence: ev-1ee98afb5b app/Activity/Controllers/CommentApiController.php:142
    Given a user without the "comment-delete" permission
    # evidence: ev-147817570a routes/api.php:78
    When the user deletes the comment comments
    # evidence: ev-1ee98afb5b app/Activity/Controllers/CommentApiController.php:142
    Then the request is denied as forbidden

  # evidence: ev-dd2e286848 routes/api.php:76
  @query:GetComment @confidence:inferred
  Scenario: Retrieve the comment
    # evidence: ev-dd2e286848 routes/api.php:76
    Given an existing comment
    # evidence: ev-dd2e286848 routes/api.php:76
    When the user retrieves the comment
    # evidence: ev-24c7e33ffc routes/api.php:76
    Then the comment is returned

  # evidence: ev-3cc484f518 routes/api.php:77
  @command:UpdateCommentComments @confidence:strong
  Scenario: Update the comment comments
    # evidence: ev-70c8f2c7a1 app/Activity/Controllers/CommentApiController.php:116
    Given a signed-in user
    # evidence: ev-3cc484f518 routes/api.php:77
    And an existing comment comments
    # evidence: ev-3cc484f518 routes/api.php:77
    When the user updates the comment comments
    # evidence: ev-ebf82176ec routes/api.php:77
    Then the comment comments is updated

  # evidence: ev-3cc484f518 routes/api.php:77
  @command:UpdateCommentComments @confidence:strong
  Scenario: A user without the comment-update permission cannot update the comment comments
    # evidence: ev-70c8f2c7a1 app/Activity/Controllers/CommentApiController.php:116
    Given a user without the "comment-update" permission
    # evidence: ev-3cc484f518 routes/api.php:77
    When the user updates the comment comments
    # evidence: ev-70c8f2c7a1 app/Activity/Controllers/CommentApiController.php:116
    Then the request is denied as forbidden

  # evidence: ev-e214b78207 routes/web.php:190
  @command:DeleteComment @confidence:strong
  Scenario: Delete the comment
    # evidence: ev-49acf8e0ba app/Activity/Controllers/CommentController.php:117, ev-f356f71b1e routes/web.php:190
    Given a signed-in user
    # evidence: ev-e214b78207 routes/web.php:190
    And an existing comment
    # evidence: ev-e214b78207 routes/web.php:190
    When the user deletes the comment
    # evidence: ev-d491dccf92 routes/web.php:190
    Then the comment is deleted

  # evidence: ev-e214b78207 routes/web.php:190
  @command:DeleteComment @confidence:strong
  Scenario: An unauthenticated user cannot delete the comment
    # evidence: ev-f356f71b1e routes/web.php:190
    Given a user who is not signed in
    # evidence: ev-e214b78207 routes/web.php:190
    When the user deletes the comment
    # evidence: ev-f356f71b1e routes/web.php:190
    Then the request is denied as unauthorized

  # evidence: ev-e214b78207 routes/web.php:190
  @command:DeleteComment @confidence:strong
  Scenario: A user without the comment-delete permission cannot delete the comment
    # evidence: ev-49acf8e0ba app/Activity/Controllers/CommentController.php:117
    Given a user without the "comment-delete" permission
    # evidence: ev-e214b78207 routes/web.php:190
    When the user deletes the comment
    # evidence: ev-49acf8e0ba app/Activity/Controllers/CommentController.php:117
    Then the request is denied as forbidden

  # evidence: ev-5e1c40012d routes/web.php:189
  @command:UpdateComment @confidence:strong
  Scenario: Update the comment
    # evidence: ev-1abb385a36 app/Activity/Controllers/CommentController.php:63, ev-27272046be routes/web.php:189
    Given a signed-in user
    # evidence: ev-5e1c40012d routes/web.php:189
    And an existing comment
    # evidence: ev-5e1c40012d routes/web.php:189, ev-8c25334eff app/Activity/Controllers/CommentController.php:56
    When the user updates the comment with
      | field | rules            |
      | html  | required, string |
    # evidence: ev-ecdfac7079 routes/web.php:189
    Then the comment is updated

  # evidence: ev-5e1c40012d routes/web.php:189
  @command:UpdateComment @confidence:strong
  Scenario Outline: Updating the comment is rejected when a field is invalid
    # evidence: ev-1abb385a36 app/Activity/Controllers/CommentController.php:63, ev-27272046be routes/web.php:189
    Given a signed-in user
    # evidence: ev-5e1c40012d routes/web.php:189
    When the user updates the comment
    # evidence: ev-2387cc5498 app/Activity/Controllers/CommentController.php:59, ev-473a5645d4 app/Activity/Controllers/CommentController.php:59
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem    |
      # evidence: ev-2387cc5498 app/Activity/Controllers/CommentController.php:59
      | html  | missing    |
      # evidence: ev-473a5645d4 app/Activity/Controllers/CommentController.php:59
      | html  | not a text |

  # evidence: ev-5e1c40012d routes/web.php:189
  @command:UpdateComment @confidence:strong
  Scenario: An unauthenticated user cannot update the comment
    # evidence: ev-27272046be routes/web.php:189
    Given a user who is not signed in
    # evidence: ev-5e1c40012d routes/web.php:189
    When the user updates the comment
    # evidence: ev-27272046be routes/web.php:189
    Then the request is denied as unauthorized

  # evidence: ev-5e1c40012d routes/web.php:189
  @command:UpdateComment @confidence:strong
  Scenario: A user without the comment-update permission cannot update the comment
    # evidence: ev-1abb385a36 app/Activity/Controllers/CommentController.php:63
    Given a user without the "comment-update" permission
    # evidence: ev-5e1c40012d routes/web.php:189
    When the user updates the comment
    # evidence: ev-1abb385a36 app/Activity/Controllers/CommentController.php:63
    Then the request is denied as forbidden

  # evidence: ev-4024a784f4 routes/web.php:187
  @command:ArchiveComment @confidence:strong
  Scenario: Archive the comment
    # evidence: ev-4ed1110ea1 routes/web.php:187
    Given a signed-in user
    # evidence: ev-4024a784f4 routes/web.php:187
    And an existing comment
    # evidence: ev-4024a784f4 routes/web.php:187
    When the user archives the comment
    # evidence: ev-82b65c321c routes/web.php:187
    Then the comment is archived

  # evidence: ev-4024a784f4 routes/web.php:187
  @command:ArchiveComment @confidence:strong
  Scenario: An unauthenticated user cannot archive the comment
    # evidence: ev-4ed1110ea1 routes/web.php:187
    Given a user who is not signed in
    # evidence: ev-4024a784f4 routes/web.php:187
    When the user archives the comment
    # evidence: ev-4ed1110ea1 routes/web.php:187
    Then the request is denied as unauthorized

  # evidence: ev-a5fe747036 routes/web.php:188
  @command:UpdateCommentUnarchive @confidence:strong
  Scenario: Update the comment unarchive
    # evidence: ev-fc854a2fd8 routes/web.php:188
    Given a signed-in user
    # evidence: ev-a5fe747036 routes/web.php:188
    And an existing comment unarchive
    # evidence: ev-a5fe747036 routes/web.php:188
    When the user updates the comment unarchive
    # evidence: ev-8c060dced9 routes/web.php:188
    Then the comment unarchive is updated

  # evidence: ev-a5fe747036 routes/web.php:188
  @command:UpdateCommentUnarchive @confidence:strong
  Scenario: An unauthenticated user cannot update the comment unarchive
    # evidence: ev-fc854a2fd8 routes/web.php:188
    Given a user who is not signed in
    # evidence: ev-a5fe747036 routes/web.php:188
    When the user updates the comment unarchive
    # evidence: ev-fc854a2fd8 routes/web.php:188
    Then the request is denied as unauthorized

  # evidence: ev-9d011b2100 routes/web.php:186
  @command:CreatePageComment @confidence:strong
  Scenario: Create the page comment
    # evidence: ev-51d84eb4ab routes/web.php:186, ev-c6292e150f app/Activity/Controllers/CommentController.php:41
    Given a signed-in user
    # evidence: ev-10bbad22a0 app/Activity/Controllers/CommentController.php:27, ev-9d011b2100 routes/web.php:186
    When the user creates the page comment with
      | field       | rules            |
      | html        | required, string |
      | parent_id   | integer          |
      | content_ref | string           |
    # evidence: ev-966dccd7ae routes/web.php:186
    Then the page comment is created

  # evidence: ev-9d011b2100 routes/web.php:186
  @command:CreatePageComment @confidence:strong
  Scenario Outline: Creating the page comment is rejected when a field is invalid
    # evidence: ev-51d84eb4ab routes/web.php:186, ev-c6292e150f app/Activity/Controllers/CommentController.php:41
    Given a signed-in user
    # evidence: ev-9d011b2100 routes/web.php:186
    When the user creates the page comment
    # evidence: ev-2ebd273763 app/Activity/Controllers/CommentController.php:31, ev-507784f0e3 app/Activity/Controllers/CommentController.php:30, ev-8df0ece485 app/Activity/Controllers/CommentController.php:30, ev-8eb45c9448 app/Activity/Controllers/CommentController.php:32
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem            |
      # evidence: ev-8eb45c9448 app/Activity/Controllers/CommentController.php:32
      | content ref | not a text         |
      # evidence: ev-507784f0e3 app/Activity/Controllers/CommentController.php:30
      | html        | missing            |
      # evidence: ev-8df0ece485 app/Activity/Controllers/CommentController.php:30
      | html        | not a text         |
      # evidence: ev-2ebd273763 app/Activity/Controllers/CommentController.php:31
      | parent id   | not a whole number |

  # evidence: ev-9d011b2100 routes/web.php:186
  @command:CreatePageComment @confidence:strong
  Scenario: An unauthenticated user cannot create the page comment
    # evidence: ev-51d84eb4ab routes/web.php:186
    Given a user who is not signed in
    # evidence: ev-9d011b2100 routes/web.php:186
    When the user creates the page comment
    # evidence: ev-51d84eb4ab routes/web.php:186
    Then the request is denied as unauthorized

  # evidence: ev-9d011b2100 routes/web.php:186
  @command:CreatePageComment @confidence:strong
  Scenario: A user without the comment-create-all permission cannot create the page comment
    # evidence: ev-c6292e150f app/Activity/Controllers/CommentController.php:41
    Given a user without the "comment-create-all" permission
    # evidence: ev-9d011b2100 routes/web.php:186
    When the user creates the page comment
    # evidence: ev-c6292e150f app/Activity/Controllers/CommentController.php:41
    Then the request is denied as forbidden
