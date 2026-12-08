# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Attachment
Feature: Attachment
  Operations found in the code: GET /api/attachments, POST /api/attachments, DELETE /api/attachments/{id}, GET /api/attachments/{id}, PUT /api/attachments/{id}, GET /attachments/edit/{id}, GET /attachments/get/page/{pageId}, POST /attachments/link, PUT /attachments/sort/page/{pageId}, POST /attachments/upload, POST /attachments/upload/{id}.
  References: JointPermission, Page.

  # evidence: ev-56a01c1682 routes/api.php:66
  @query:ListAttachments @confidence:inferred
  Scenario: List the attachments
    # evidence: ev-56a01c1682 routes/api.php:66
    When the user lists the attachments
    # evidence: ev-565e355dd8 routes/api.php:66
    Then the attachments are returned

  # evidence: ev-041b7d04da routes/api.php:67
  @command:CreateAttachment @confidence:strong
  Scenario: Create an attachment
    # evidence: ev-2dc34936cc app/Uploads/Controllers/AttachmentApiController.php:50, ev-96ac4e865e app/Uploads/Controllers/AttachmentApiController.php:55
    Given a signed-in user
    # evidence: ev-041b7d04da routes/api.php:67
    When the user creates an attachment
    # evidence: ev-6316820267 routes/api.php:67
    Then the attachment is created

  # evidence: ev-041b7d04da routes/api.php:67
  @command:CreateAttachment @confidence:strong
  Scenario: A user without the attachment-create-all permission cannot create an attachment
    # evidence: ev-2dc34936cc app/Uploads/Controllers/AttachmentApiController.php:50, ev-96ac4e865e app/Uploads/Controllers/AttachmentApiController.php:55
    Given a user without the "attachment-create-all" permission
    # evidence: ev-041b7d04da routes/api.php:67
    When the user creates an attachment
    # evidence: ev-2dc34936cc app/Uploads/Controllers/AttachmentApiController.php:50, ev-96ac4e865e app/Uploads/Controllers/AttachmentApiController.php:55
    Then the request is denied as forbidden

  # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
  @command:DeleteAttachment @confidence:strong
  Scenario: Delete the attachment
    # evidence: ev-323fca3569 app/Uploads/Controllers/AttachmentApiController.php:168, ev-b322385f75 routes/web.php:173, ev-cbaba2e912 app/Uploads/Controllers/AttachmentController.php:257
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

  # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
  @command:DeleteAttachment @confidence:strong
  Scenario: A user without the attachment-delete permission cannot delete the attachment
    # evidence: ev-323fca3569 app/Uploads/Controllers/AttachmentApiController.php:168, ev-cbaba2e912 app/Uploads/Controllers/AttachmentController.php:257
    Given a user without the "attachment-delete" permission
    # evidence: ev-4cc9f53cd3 routes/web.php:173, ev-dc05eabab8 routes/api.php:70
    When the user deletes the attachment
    # evidence: ev-323fca3569 app/Uploads/Controllers/AttachmentApiController.php:168, ev-cbaba2e912 app/Uploads/Controllers/AttachmentController.php:257
    Then the request is denied as forbidden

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
    # evidence: ev-5846c0a9d4 app/Uploads/Controllers/AttachmentApiController.php:147, ev-76f4e0baea app/Uploads/Controllers/AttachmentApiController.php:145, ev-77d358d9c2 app/Uploads/Controllers/AttachmentController.php:113, ev-7a92970b39 app/Uploads/Controllers/AttachmentController.php:114, ev-9eaf84f5c4 app/Uploads/Controllers/AttachmentApiController.php:146, ev-c3e93da79d app/Uploads/Controllers/AttachmentApiController.php:139, ev-cb63651589 routes/web.php:169, ev-da0cdbf217 app/Uploads/Controllers/AttachmentController.php:112
    Given a signed-in user
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    And an existing attachment
    # evidence: ev-0c6531d099 app/Uploads/Controllers/AttachmentController.php:108, ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment with
      | field                | rules                            |
      | attachment_edit_name | required, string, min 1, max 255 |
      | attachment_edit_url  | string, min 1, max 2000          |
    # evidence: ev-3df86718fe routes/api.php:69, ev-9860adc99f routes/web.php:169
    Then the attachment is updated

  # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
  @command:UpdateAttachment @confidence:strong
  Scenario Outline: Updating the attachment is rejected when a field is invalid
    # evidence: ev-5846c0a9d4 app/Uploads/Controllers/AttachmentApiController.php:147, ev-76f4e0baea app/Uploads/Controllers/AttachmentApiController.php:145, ev-77d358d9c2 app/Uploads/Controllers/AttachmentController.php:113, ev-7a92970b39 app/Uploads/Controllers/AttachmentController.php:114, ev-9eaf84f5c4 app/Uploads/Controllers/AttachmentApiController.php:146, ev-c3e93da79d app/Uploads/Controllers/AttachmentApiController.php:139, ev-cb63651589 routes/web.php:169, ev-da0cdbf217 app/Uploads/Controllers/AttachmentController.php:112
    Given a signed-in user
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment
    # evidence: ev-0a2548cac6 app/Uploads/Controllers/AttachmentController.php:118, ev-260c7c8779 app/Uploads/Controllers/AttachmentController.php:118, ev-5af2520ff2 app/Uploads/Controllers/AttachmentController.php:118, ev-65ae90697c app/Uploads/Controllers/AttachmentController.php:119, ev-841fcae9ae app/Uploads/Controllers/AttachmentController.php:119, ev-ceee78686c app/Uploads/Controllers/AttachmentController.php:118, ev-d35431969b app/Uploads/Controllers/AttachmentController.php:119
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field                | problem                         |
      # evidence: ev-260c7c8779 app/Uploads/Controllers/AttachmentController.php:118
      | attachment edit name | missing                         |
      # evidence: ev-ceee78686c app/Uploads/Controllers/AttachmentController.php:118
      | attachment edit name | not a text                      |
      # evidence: ev-5af2520ff2 app/Uploads/Controllers/AttachmentController.php:118
      | attachment edit name | not large enough (at least 1)   |
      # evidence: ev-0a2548cac6 app/Uploads/Controllers/AttachmentController.php:118
      | attachment edit name | not small enough (at most 255)  |
      # evidence: ev-841fcae9ae app/Uploads/Controllers/AttachmentController.php:119
      | attachment edit url  | not a text                      |
      # evidence: ev-65ae90697c app/Uploads/Controllers/AttachmentController.php:119
      | attachment edit url  | not large enough (at least 1)   |
      # evidence: ev-d35431969b app/Uploads/Controllers/AttachmentController.php:119
      | attachment edit url  | not small enough (at most 2000) |

  # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
  @command:UpdateAttachment @confidence:strong
  Scenario: An unauthenticated user cannot update the attachment
    # evidence: ev-cb63651589 routes/web.php:169
    Given a user who is not signed in
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment
    # evidence: ev-cb63651589 routes/web.php:169
    Then the request is denied as unauthorized

  # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
  @command:UpdateAttachment @confidence:strong
  Scenario: A user without the page-update permission cannot update the attachment
    # evidence: ev-5846c0a9d4 app/Uploads/Controllers/AttachmentApiController.php:147, ev-76f4e0baea app/Uploads/Controllers/AttachmentApiController.php:145, ev-77d358d9c2 app/Uploads/Controllers/AttachmentController.php:113, ev-7a92970b39 app/Uploads/Controllers/AttachmentController.php:114, ev-9eaf84f5c4 app/Uploads/Controllers/AttachmentApiController.php:146, ev-c3e93da79d app/Uploads/Controllers/AttachmentApiController.php:139, ev-da0cdbf217 app/Uploads/Controllers/AttachmentController.php:112
    Given a user without the "page-update" permission
    # evidence: ev-2077a48c90 routes/web.php:169, ev-f4d50521d1 routes/api.php:69
    When the user updates the attachment
    # evidence: ev-5846c0a9d4 app/Uploads/Controllers/AttachmentApiController.php:147, ev-76f4e0baea app/Uploads/Controllers/AttachmentApiController.php:145, ev-77d358d9c2 app/Uploads/Controllers/AttachmentController.php:113, ev-7a92970b39 app/Uploads/Controllers/AttachmentController.php:114, ev-9eaf84f5c4 app/Uploads/Controllers/AttachmentApiController.php:146, ev-c3e93da79d app/Uploads/Controllers/AttachmentApiController.php:139, ev-da0cdbf217 app/Uploads/Controllers/AttachmentController.php:112
    Then the request is denied as forbidden

  # evidence: ev-9894fad490 routes/web.php:170
  @query:ShowEditAttachmentForm @confidence:strong
  Scenario: Show the edit attachment form
    # evidence: ev-07db44177e app/Uploads/Controllers/AttachmentController.php:96, ev-26a3a286b3 app/Uploads/Controllers/AttachmentController.php:97, ev-b432b0e04f routes/web.php:170, ev-ff30bccfa8 app/Uploads/Controllers/AttachmentController.php:98
    Given a signed-in user
    # evidence: ev-9894fad490 routes/web.php:170
    And an existing attachment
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

  # evidence: ev-9894fad490 routes/web.php:170
  @query:ShowEditAttachmentForm @confidence:strong
  Scenario: A user without the page-view permission cannot show the edit attachment form
    # evidence: ev-07db44177e app/Uploads/Controllers/AttachmentController.php:96, ev-26a3a286b3 app/Uploads/Controllers/AttachmentController.php:97, ev-ff30bccfa8 app/Uploads/Controllers/AttachmentController.php:98
    Given a user without the "page-view" permission
    # evidence: ev-9894fad490 routes/web.php:170
    When the user shows the edit attachment form
    # evidence: ev-07db44177e app/Uploads/Controllers/AttachmentController.php:96, ev-26a3a286b3 app/Uploads/Controllers/AttachmentController.php:97, ev-ff30bccfa8 app/Uploads/Controllers/AttachmentController.php:98
    Then the request is denied as forbidden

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
  @command:AttachLink @confidence:strong
  Scenario: Attach a link
    # evidence: ev-c64bd765fa app/Uploads/Controllers/AttachmentController.php:148, ev-d7f2a3bac9 routes/web.php:168, ev-f05b482e55 app/Uploads/Controllers/AttachmentController.php:149
    Given a signed-in user
    # evidence: ev-7e935cbed3 routes/web.php:168, ev-8c368bc51d app/Uploads/Controllers/AttachmentController.php:143
    When the user attaches a link with
      | field                       | rules                             |
      | attachment_link_uploaded_to | required, integer                 |
      | attachment_link_name        | required, string, min 1, max 255  |
      | attachment_link_url         | required, string, min 1, max 2000 |
    # evidence: ev-a472d9f05a routes/web.php:168
    Then the link is attached

  # evidence: ev-7e935cbed3 routes/web.php:168
  @command:AttachLink @confidence:strong
  Scenario Outline: Attaching a link is rejected when a field is invalid
    # evidence: ev-c64bd765fa app/Uploads/Controllers/AttachmentController.php:148, ev-d7f2a3bac9 routes/web.php:168, ev-f05b482e55 app/Uploads/Controllers/AttachmentController.php:149
    Given a signed-in user
    # evidence: ev-7e935cbed3 routes/web.php:168
    When the user attaches a link
    # evidence: ev-1770c86b93 app/Uploads/Controllers/AttachmentController.php:154, ev-59ddc56ef0 app/Uploads/Controllers/AttachmentController.php:154, ev-6cf8843843 app/Uploads/Controllers/AttachmentController.php:155, ev-8076670c8b app/Uploads/Controllers/AttachmentController.php:155, ev-9059716f1e app/Uploads/Controllers/AttachmentController.php:155, ev-baf0b8bb7d app/Uploads/Controllers/AttachmentController.php:155, ev-d02f5ab725 app/Uploads/Controllers/AttachmentController.php:153, ev-e472780af8 app/Uploads/Controllers/AttachmentController.php:154, ev-f76a61326f app/Uploads/Controllers/AttachmentController.php:154, ev-f7da56c753 app/Uploads/Controllers/AttachmentController.php:153
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field                       | problem                         |
      # evidence: ev-59ddc56ef0 app/Uploads/Controllers/AttachmentController.php:154
      | attachment link name        | missing                         |
      # evidence: ev-e472780af8 app/Uploads/Controllers/AttachmentController.php:154
      | attachment link name        | not a text                      |
      # evidence: ev-1770c86b93 app/Uploads/Controllers/AttachmentController.php:154
      | attachment link name        | not large enough (at least 1)   |
      # evidence: ev-f76a61326f app/Uploads/Controllers/AttachmentController.php:154
      | attachment link name        | not small enough (at most 255)  |
      # evidence: ev-f7da56c753 app/Uploads/Controllers/AttachmentController.php:153
      | attachment link uploaded to | missing                         |
      # evidence: ev-d02f5ab725 app/Uploads/Controllers/AttachmentController.php:153
      | attachment link uploaded to | not a whole number              |
      # evidence: ev-6cf8843843 app/Uploads/Controllers/AttachmentController.php:155
      | attachment link url         | missing                         |
      # evidence: ev-baf0b8bb7d app/Uploads/Controllers/AttachmentController.php:155
      | attachment link url         | not a text                      |
      # evidence: ev-9059716f1e app/Uploads/Controllers/AttachmentController.php:155
      | attachment link url         | not large enough (at least 1)   |
      # evidence: ev-8076670c8b app/Uploads/Controllers/AttachmentController.php:155
      | attachment link url         | not small enough (at most 2000) |

  # evidence: ev-7e935cbed3 routes/web.php:168
  @command:AttachLink @confidence:strong
  Scenario: An unauthenticated user cannot attach a link
    # evidence: ev-d7f2a3bac9 routes/web.php:168
    Given a user who is not signed in
    # evidence: ev-7e935cbed3 routes/web.php:168
    When the user attaches a link
    # evidence: ev-d7f2a3bac9 routes/web.php:168
    Then the request is denied as unauthorized

  # evidence: ev-7e935cbed3 routes/web.php:168
  @command:AttachLink @confidence:strong
  Scenario: A user without the attachment-create-all permission cannot attach a link
    # evidence: ev-c64bd765fa app/Uploads/Controllers/AttachmentController.php:148, ev-f05b482e55 app/Uploads/Controllers/AttachmentController.php:149
    Given a user without the "attachment-create-all" permission
    # evidence: ev-7e935cbed3 routes/web.php:168
    When the user attaches a link
    # evidence: ev-c64bd765fa app/Uploads/Controllers/AttachmentController.php:148, ev-f05b482e55 app/Uploads/Controllers/AttachmentController.php:149
    Then the request is denied as forbidden

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario: Update the attachment sort page
    # evidence: ev-be8c1f91b7 app/Uploads/Controllers/AttachmentController.php:200, ev-f3e196a733 routes/web.php:172
    Given a signed-in user
    # evidence: ev-811b2465c7 routes/web.php:172
    And an existing attachment sort page
    # evidence: ev-5520b0297c app/Uploads/Controllers/AttachmentController.php:193, ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page with
      | field | rules           |
      | order | required, array |
    # evidence: ev-a362674941 routes/web.php:172
    Then the attachment sort page is updated

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario Outline: Updating the attachment sort page is rejected when a field is invalid
    # evidence: ev-be8c1f91b7 app/Uploads/Controllers/AttachmentController.php:200, ev-f3e196a733 routes/web.php:172
    Given a signed-in user
    # evidence: ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page
    # evidence: ev-aed8e6fffc app/Uploads/Controllers/AttachmentController.php:196, ev-db9d8fc2b0 app/Uploads/Controllers/AttachmentController.php:196
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem    |
      # evidence: ev-aed8e6fffc app/Uploads/Controllers/AttachmentController.php:196
      | order | missing    |
      # evidence: ev-db9d8fc2b0 app/Uploads/Controllers/AttachmentController.php:196
      | order | not a list |

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario: An unauthenticated user cannot update the attachment sort page
    # evidence: ev-f3e196a733 routes/web.php:172
    Given a user who is not signed in
    # evidence: ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page
    # evidence: ev-f3e196a733 routes/web.php:172
    Then the request is denied as unauthorized

  # evidence: ev-811b2465c7 routes/web.php:172
  @command:UpdateAttachmentSortPage @confidence:strong
  Scenario: A user without the page-update permission cannot update the attachment sort page
    # evidence: ev-be8c1f91b7 app/Uploads/Controllers/AttachmentController.php:200
    Given a user without the "page-update" permission
    # evidence: ev-811b2465c7 routes/web.php:172
    When the user updates the attachment sort page
    # evidence: ev-be8c1f91b7 app/Uploads/Controllers/AttachmentController.php:200
    Then the request is denied as forbidden

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario: Upload an attachment
    # evidence: ev-302650ef6b routes/web.php:166, ev-edb5ad5287 app/Uploads/Controllers/AttachmentController.php:46, ev-f5d24a9254 app/Uploads/Controllers/AttachmentController.php:47
    Given a signed-in user
    # evidence: ev-41bcc34980 routes/web.php:166, ev-fe9831e211 app/Uploads/Controllers/AttachmentController.php:36
    When the user uploads an attachment with
      | field       | rules             |
      | uploaded_to | required, integer |
    # evidence: ev-a703b3b54e routes/web.php:166
    Then the attachment is uploaded

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario Outline: Uploading an attachment is rejected when a field is invalid
    # evidence: ev-302650ef6b routes/web.php:166, ev-edb5ad5287 app/Uploads/Controllers/AttachmentController.php:46, ev-f5d24a9254 app/Uploads/Controllers/AttachmentController.php:47
    Given a signed-in user
    # evidence: ev-41bcc34980 routes/web.php:166
    When the user uploads an attachment
    # evidence: ev-860c8dba9f app/Uploads/Controllers/AttachmentController.php:39, ev-fc439b5df0 app/Uploads/Controllers/AttachmentController.php:39
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem            |
      # evidence: ev-860c8dba9f app/Uploads/Controllers/AttachmentController.php:39
      | uploaded to | missing            |
      # evidence: ev-fc439b5df0 app/Uploads/Controllers/AttachmentController.php:39
      | uploaded to | not a whole number |

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario: An unauthenticated user cannot upload an attachment
    # evidence: ev-302650ef6b routes/web.php:166
    Given a user who is not signed in
    # evidence: ev-41bcc34980 routes/web.php:166
    When the user uploads an attachment
    # evidence: ev-302650ef6b routes/web.php:166
    Then the request is denied as unauthorized

  # evidence: ev-41bcc34980 routes/web.php:166
  @command:UploadAttachment @confidence:strong
  Scenario: A user without the attachment-create-all permission cannot upload an attachment
    # evidence: ev-edb5ad5287 app/Uploads/Controllers/AttachmentController.php:46, ev-f5d24a9254 app/Uploads/Controllers/AttachmentController.php:47
    Given a user without the "attachment-create-all" permission
    # evidence: ev-41bcc34980 routes/web.php:166
    When the user uploads an attachment
    # evidence: ev-edb5ad5287 app/Uploads/Controllers/AttachmentController.php:46, ev-f5d24a9254 app/Uploads/Controllers/AttachmentController.php:47
    Then the request is denied as forbidden

  # evidence: ev-e707d295de routes/web.php:167
  @command:UploadUpdate @confidence:strong
  Scenario: Upload the update
    # evidence: ev-956df8e3f6 routes/web.php:167, ev-bfc320101b app/Uploads/Controllers/AttachmentController.php:74, ev-cd82d5f24e app/Uploads/Controllers/AttachmentController.php:73, ev-cf6f1e7e18 app/Uploads/Controllers/AttachmentController.php:75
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

  # evidence: ev-e707d295de routes/web.php:167
  @command:UploadUpdate @confidence:strong
  Scenario: A user without the page-view permission cannot upload the update
    # evidence: ev-bfc320101b app/Uploads/Controllers/AttachmentController.php:74, ev-cd82d5f24e app/Uploads/Controllers/AttachmentController.php:73, ev-cf6f1e7e18 app/Uploads/Controllers/AttachmentController.php:75
    Given a user without the "page-view" permission
    # evidence: ev-e707d295de routes/web.php:167
    When the user uploads the update
    # evidence: ev-bfc320101b app/Uploads/Controllers/AttachmentController.php:74, ev-cd82d5f24e app/Uploads/Controllers/AttachmentController.php:73, ev-cf6f1e7e18 app/Uploads/Controllers/AttachmentController.php:75
    Then the request is denied as forbidden
