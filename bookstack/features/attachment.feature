# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Attachment
Feature: Attachment
  Operations found in the code: GET /api/attachments, POST /api/attachments, DELETE /api/attachments/{id}, GET /api/attachments/{id}, PUT /api/attachments/{id}, GET /attachments/edit/{id}, GET /attachments/get/page/{pageId}, POST /attachments/link, PUT /attachments/sort/page/{pageId}, POST /attachments/upload, POST /attachments/upload/{id}.

  # evidence: ev-56a01c1682 routes/api.php:66
  @query:ListAttachments @confidence:inferred
  Scenario: List the attachments
    # evidence: ev-56a01c1682 routes/api.php:66
    When the user lists the attachments
    # evidence: ev-565e355dd8 routes/api.php:66
    Then the attachments are returned

  # evidence: ev-041b7d04da routes/api.php:67
  @command:CreateAttachment @confidence:inferred
  Scenario: Create an attachment
    # evidence: ev-041b7d04da routes/api.php:67
    When the user creates an attachment
    # evidence: ev-6316820267 routes/api.php:67
    Then the attachment is created

  # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
  @command:DeleteAttachment @confidence:strong
  Scenario: Delete the attachment
    # evidence: ev-b322385f75 routes/web.php:173
    Given a signed-in user
    # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
    And an existing attachment
    # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
    When the user deletes the attachment
    # evidence: ev-15aee00b57 routes/web.php:173, ev-21ff04ead8 routes/api.php:70
    Then the attachment is deleted

  # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
  @command:DeleteAttachment @confidence:strong
  Scenario: An unauthenticated user cannot delete the attachment
    # evidence: ev-b322385f75 routes/web.php:173
    Given a user who is not signed in
    # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
    When the user deletes the attachment
    # evidence: ev-b322385f75 routes/web.php:173
    Then the request is denied as unauthorized

  # evidence: ev-8f4a6e5634 routes/web.php:165, ev-e9266845aa routes/api.php:68
  @query:GetAttachment @confidence:strong
  Scenario: Retrieve the attachment
    # evidence: ev-7bb9d32e26 routes/web.php:165
    Given a signed-in user
    # evidence: ev-8f4a6e5634 routes/web.php:165, ev-e9266845aa routes/api.php:68
    And an existing attachment
    # evidence: ev-8f4a6e5634 routes/web.php:165, ev-e9266845aa routes/api.php:68
    When the user retrieves the attachment
    # evidence: ev-828bd4a992 routes/web.php:165, ev-feddce1f39 routes/api.php:68
    Then the attachment is returned

  # evidence: ev-8f4a6e5634 routes/web.php:165, ev-e9266845aa routes/api.php:68
  @query:GetAttachment @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the attachment
    # evidence: ev-7bb9d32e26 routes/web.php:165
    Given a user who is not signed in
    # evidence: ev-8f4a6e5634 routes/web.php:165, ev-e9266845aa routes/api.php:68
    When the user retrieves the attachment
    # evidence: ev-7bb9d32e26 routes/web.php:165
    Then the request is denied as unauthorized

  # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
  @command:UpdateAttachment @confidence:strong
  Scenario: Update the attachment
    # evidence: ev-cb63651589 routes/web.php:169
    Given a signed-in user
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    And an existing attachment
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment
    # evidence: ev-3df86718fe routes/api.php:69, ev-9860adc99f routes/web.php:169
    Then the attachment is updated

  # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
  @command:UpdateAttachment @confidence:strong
  Scenario: An unauthenticated user cannot update the attachment
    # evidence: ev-cb63651589 routes/web.php:169
    Given a user who is not signed in
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment
    # evidence: ev-cb63651589 routes/web.php:169
    Then the request is denied as unauthorized

  # evidence: ev-9894fad490 routes/web.php:170
  @query:ShowEditAttachmentForm @confidence:strong
  Scenario: Show the edit attachment form
    # evidence: ev-b432b0e04f routes/web.php:170
    Given a signed-in user
    # evidence: ev-9894fad490 routes/web.php:170
    And an existing edit attachment form
    # evidence: ev-9894fad490 routes/web.php:170
    When the user shows the edit attachment form
    # evidence: ev-dd59699000 routes/web.php:170
    Then the edit attachment form is returned

  # evidence: ev-9894fad490 routes/web.php:170
  @query:ShowEditAttachmentForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit attachment form
    # evidence: ev-b432b0e04f routes/web.php:170
    Given a user who is not signed in
    # evidence: ev-9894fad490 routes/web.php:170
    When the user shows the edit attachment form
    # evidence: ev-b432b0e04f routes/web.php:170
    Then the request is denied as unauthorized

  # evidence: ev-3480c169b1 routes/web.php:171
  @query:ListPage @confidence:strong
  Scenario: List the page
    # evidence: ev-f88eabbc2d routes/web.php:171
    Given a signed-in user
    # evidence: ev-3480c169b1 routes/web.php:171
    And an existing page
    # evidence: ev-3480c169b1 routes/web.php:171
    When the user lists the page
    # evidence: ev-4b5d92be33 routes/web.php:171
    Then the pages are returned

  # evidence: ev-3480c169b1 routes/web.php:171
  @query:ListPage @confidence:strong
  Scenario: An unauthenticated user cannot list the page
    # evidence: ev-f88eabbc2d routes/web.php:171
    Given a user who is not signed in
    # evidence: ev-3480c169b1 routes/web.php:171
    When the user lists the page
    # evidence: ev-f88eabbc2d routes/web.php:171
    Then the request is denied as unauthorized

  # evidence: ev-7e935cbed3 routes/web.php:168
  @command:LinkAttachment @confidence:strong
  Scenario: Link an attachment
    # evidence: ev-d7f2a3bac9 routes/web.php:168
    Given a signed-in user
    # evidence: ev-7e935cbed3 routes/web.php:168
    When the user links an attachment
    # evidence: ev-a472d9f05a routes/web.php:168
    Then the attachment is linked

  # evidence: ev-7e935cbed3 routes/web.php:168
  @command:LinkAttachment @confidence:strong
  Scenario: An unauthenticated user cannot link an attachment
    # evidence: ev-d7f2a3bac9 routes/web.php:168
    Given a user who is not signed in
    # evidence: ev-7e935cbed3 routes/web.php:168
    When the user links an attachment
    # evidence: ev-d7f2a3bac9 routes/web.php:168
    Then the request is denied as unauthorized

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario: Update the attachment sort page
    # evidence: ev-f3e196a733 routes/web.php:172
    Given a signed-in user
    # evidence: ev-811b2465c7 routes/web.php:172
    And an existing attachment sort page
    # evidence: ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page
    # evidence: ev-a362674941 routes/web.php:172
    Then the attachment sort page is updated

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario: An unauthenticated user cannot update the attachment sort page
    # evidence: ev-f3e196a733 routes/web.php:172
    Given a user who is not signed in
    # evidence: ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page
    # evidence: ev-f3e196a733 routes/web.php:172
    Then the request is denied as unauthorized

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario: Upload an attachment
    # evidence: ev-302650ef6b routes/web.php:166
    Given a signed-in user
    # evidence: ev-41bcc34980 routes/web.php:166
    When the user uploads an attachment
    # evidence: ev-a703b3b54e routes/web.php:166
    Then the attachment is uploaded

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario: An unauthenticated user cannot upload an attachment
    # evidence: ev-302650ef6b routes/web.php:166
    Given a user who is not signed in
    # evidence: ev-41bcc34980 routes/web.php:166
    When the user uploads an attachment
    # evidence: ev-302650ef6b routes/web.php:166
    Then the request is denied as unauthorized

  # evidence: ev-e707d295de routes/web.php:167
  @command:UploadUpdate @confidence:strong
  Scenario: Upload the update
    # evidence: ev-956df8e3f6 routes/web.php:167
    Given a signed-in user
    # evidence: ev-e707d295de routes/web.php:167
    And an existing update
    # evidence: ev-e707d295de routes/web.php:167
    When the user uploads the update
    # evidence: ev-36fa6c5501 routes/web.php:167
    Then the update is uploaded

  # evidence: ev-e707d295de routes/web.php:167
  @command:UploadUpdate @confidence:strong
  Scenario: An unauthenticated user cannot upload the update
    # evidence: ev-956df8e3f6 routes/web.php:167
    Given a user who is not signed in
    # evidence: ev-e707d295de routes/web.php:167
    When the user uploads the update
    # evidence: ev-956df8e3f6 routes/web.php:167
    Then the request is denied as unauthorized
