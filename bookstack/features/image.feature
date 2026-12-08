# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Image
Feature: Image
  Operations found in the code: DELETE /images/{id}, PUT /images/{id}, PUT /images/{id}/file, PUT /images/{id}/rebuild-thumbnails, GET /images/drawio, POST /images/drawio, GET /images/drawio/base64/{id}, GET /images/edit/{id}, GET /images/gallery, POST /images/gallery, GET /uploads/images/{path}.
  References: JointPermission, Page.

  # evidence: ev-b26415269b routes/web.php:162
  @command:DeleteImage @confidence:strong
  Scenario: Delete the image
    # evidence: ev-cb09256453 routes/web.php:162, ev-f87e0a4366 app/Uploads/Controllers/ImageController.php:129
    Given a signed-in user
    # evidence: ev-b26415269b routes/web.php:162
    And an existing image
    # evidence: ev-b26415269b routes/web.php:162
    When the user deletes the image
    # evidence: ev-1c17198cdb routes/web.php:162
    Then the image is deleted

  # evidence: ev-b26415269b routes/web.php:162
  @command:DeleteImage @confidence:strong
  Scenario: An unauthenticated user cannot delete the image
    # evidence: ev-cb09256453 routes/web.php:162
    Given a user who is not signed in
    # evidence: ev-b26415269b routes/web.php:162
    When the user deletes the image
    # evidence: ev-cb09256453 routes/web.php:162
    Then the request is denied as unauthorized

  # evidence: ev-b26415269b routes/web.php:162
  @command:DeleteImage @confidence:strong
  Scenario: A user without the image-delete permission cannot delete the image
    # evidence: ev-f87e0a4366 app/Uploads/Controllers/ImageController.php:129
    Given a user without the "image-delete" permission
    # evidence: ev-b26415269b routes/web.php:162
    When the user deletes the image
    # evidence: ev-f87e0a4366 app/Uploads/Controllers/ImageController.php:129
    Then the request is denied as forbidden

  # evidence: ev-55f08ea30a routes/web.php:161
  @command:UpdateImage @confidence:strong
  Scenario: Update the image
    # evidence: ev-211745d53c routes/web.php:161, ev-8ef6f5a0f5 app/Uploads/Controllers/ImageController.php:54
    Given a signed-in user
    # evidence: ev-55f08ea30a routes/web.php:161
    And an existing image
    # evidence: ev-1a87216680 app/Uploads/Controllers/ImageController.php:46, ev-55f08ea30a routes/web.php:161
    When the user updates the image with
      | field | rules                   |
      | name  | required, string, min 2 |
    # evidence: ev-229619aafa routes/web.php:161
    Then the image is updated

  # evidence: ev-55f08ea30a routes/web.php:161
  @command:UpdateImage @confidence:strong
  Scenario Outline: Updating the image is rejected when a field is invalid
    # evidence: ev-211745d53c routes/web.php:161, ev-8ef6f5a0f5 app/Uploads/Controllers/ImageController.php:54
    Given a signed-in user
    # evidence: ev-55f08ea30a routes/web.php:161
    When the user updates the image
    # evidence: ev-30e6429061 app/Uploads/Controllers/ImageController.php:49, ev-860c7f9212 app/Uploads/Controllers/ImageController.php:49, ev-b8838e8e0d app/Uploads/Controllers/ImageController.php:49
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem                       |
      # evidence: ev-30e6429061 app/Uploads/Controllers/ImageController.php:49
      | name  | missing                       |
      # evidence: ev-b8838e8e0d app/Uploads/Controllers/ImageController.php:49
      | name  | not a text                    |
      # evidence: ev-860c7f9212 app/Uploads/Controllers/ImageController.php:49
      | name  | not large enough (at least 2) |

  # evidence: ev-55f08ea30a routes/web.php:161
  @command:UpdateImage @confidence:strong
  Scenario: An unauthenticated user cannot update the image
    # evidence: ev-211745d53c routes/web.php:161
    Given a user who is not signed in
    # evidence: ev-55f08ea30a routes/web.php:161
    When the user updates the image
    # evidence: ev-211745d53c routes/web.php:161
    Then the request is denied as unauthorized

  # evidence: ev-55f08ea30a routes/web.php:161
  @command:UpdateImage @confidence:strong
  Scenario: A user without the image-update permission cannot update the image
    # evidence: ev-8ef6f5a0f5 app/Uploads/Controllers/ImageController.php:54
    Given a user without the "image-update" permission
    # evidence: ev-55f08ea30a routes/web.php:161
    When the user updates the image
    # evidence: ev-8ef6f5a0f5 app/Uploads/Controllers/ImageController.php:54
    Then the request is denied as forbidden

  # evidence: ev-f97f175989 routes/web.php:159
  @command:UpdateFile @confidence:strong
  Scenario: Update the file
    # evidence: ev-be93c8e94a routes/web.php:159, ev-e0680ada2b app/Uploads/Controllers/ImageController.php:75
    Given a signed-in user
    # evidence: ev-f97f175989 routes/web.php:159
    And an existing file
    # evidence: ev-5ab038c6c4 app/Uploads/Controllers/ImageController.php:67, ev-f97f175989 routes/web.php:159
    When the user updates the file with
      | field | rules          |
      | file  | required, file |
    # evidence: ev-c16aa7579b routes/web.php:159
    Then the file is updated

  # evidence: ev-f97f175989 routes/web.php:159
  @command:UpdateFile @confidence:strong
  Scenario Outline: Updating the file is rejected when a field is invalid
    # evidence: ev-be93c8e94a routes/web.php:159, ev-e0680ada2b app/Uploads/Controllers/ImageController.php:75
    Given a signed-in user
    # evidence: ev-f97f175989 routes/web.php:159
    When the user updates the file
    # evidence: ev-db522ff01b app/Uploads/Controllers/ImageController.php:70, ev-f6ce4a7d46 app/Uploads/Controllers/ImageController.php:70
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field | problem          |
      # evidence: ev-f6ce4a7d46 app/Uploads/Controllers/ImageController.php:70
      | file  | missing          |
      # evidence: ev-db522ff01b app/Uploads/Controllers/ImageController.php:70
      | file  | not a valid file |

  # evidence: ev-f97f175989 routes/web.php:159
  @command:UpdateFile @confidence:strong
  Scenario: An unauthenticated user cannot update the file
    # evidence: ev-be93c8e94a routes/web.php:159
    Given a user who is not signed in
    # evidence: ev-f97f175989 routes/web.php:159
    When the user updates the file
    # evidence: ev-be93c8e94a routes/web.php:159
    Then the request is denied as unauthorized

  # evidence: ev-f97f175989 routes/web.php:159
  @command:UpdateFile @confidence:strong
  Scenario: A user without the image-update permission cannot update the file
    # evidence: ev-e0680ada2b app/Uploads/Controllers/ImageController.php:75
    Given a user without the "image-update" permission
    # evidence: ev-f97f175989 routes/web.php:159
    When the user updates the file
    # evidence: ev-e0680ada2b app/Uploads/Controllers/ImageController.php:75
    Then the request is denied as forbidden

  # evidence: ev-80c342a3a7 routes/web.php:160
  @command:UpdateImageRebuildThumbnails @confidence:strong
  Scenario: Update the image rebuild thumbnails
    # evidence: ev-6f60f3b7ec app/Uploads/Controllers/ImageController.php:144, ev-e33994fdf4 routes/web.php:160
    Given a signed-in user
    # evidence: ev-80c342a3a7 routes/web.php:160
    And an existing image rebuild thumbnails
    # evidence: ev-80c342a3a7 routes/web.php:160
    When the user updates the image rebuild thumbnails
    # evidence: ev-e464464b98 routes/web.php:160
    Then the image rebuild thumbnails is updated

  # evidence: ev-80c342a3a7 routes/web.php:160
  @command:UpdateImageRebuildThumbnails @confidence:strong
  Scenario: An unauthenticated user cannot update the image rebuild thumbnails
    # evidence: ev-e33994fdf4 routes/web.php:160
    Given a user who is not signed in
    # evidence: ev-80c342a3a7 routes/web.php:160
    When the user updates the image rebuild thumbnails
    # evidence: ev-e33994fdf4 routes/web.php:160
    Then the request is denied as unauthorized

  # evidence: ev-80c342a3a7 routes/web.php:160
  @command:UpdateImageRebuildThumbnails @confidence:strong
  Scenario: A user without the image-update permission cannot update the image rebuild thumbnails
    # evidence: ev-6f60f3b7ec app/Uploads/Controllers/ImageController.php:144
    Given a user without the "image-update" permission
    # evidence: ev-80c342a3a7 routes/web.php:160
    When the user updates the image rebuild thumbnails
    # evidence: ev-6f60f3b7ec app/Uploads/Controllers/ImageController.php:144
    Then the request is denied as forbidden

  # evidence: ev-c54898b513 routes/web.php:155
  @query:ListImages @confidence:strong
  Scenario: List the images
    # evidence: ev-93253c073c routes/web.php:155
    Given a signed-in user
    # evidence: ev-c54898b513 routes/web.php:155
    When the user lists the images
    # evidence: ev-5cb50697ad routes/web.php:155
    Then the images are returned

  # evidence: ev-c54898b513 routes/web.php:155
  @query:ListImages @confidence:strong
  Scenario: An unauthenticated user cannot list the images
    # evidence: ev-93253c073c routes/web.php:155
    Given a user who is not signed in
    # evidence: ev-c54898b513 routes/web.php:155
    When the user lists the images
    # evidence: ev-93253c073c routes/web.php:155
    Then the request is denied as unauthorized

  # evidence: ev-a927f901c0 routes/web.php:157
  @command:CreateImage @confidence:strong
  Scenario: Create an image
    # evidence: ev-0a72627e4c app/Uploads/Controllers/DrawioImageController.php:68, ev-632c09f5a9 app/Uploads/Controllers/DrawioImageController.php:59, ev-a617a5a4b9 routes/web.php:157
    Given a signed-in user
    # evidence: ev-80653d8980 app/Uploads/Controllers/DrawioImageController.php:57, ev-a927f901c0 routes/web.php:157
    When the user creates an image with
      | field       | rules             |
      | image       | required, string  |
      | uploaded_to | required, integer |
    # evidence: ev-99ad90586b routes/web.php:157
    Then the image is created

  # evidence: ev-a927f901c0 routes/web.php:157
  @command:CreateImage @confidence:strong
  Scenario Outline: Creating an image is rejected when a field is invalid
    # evidence: ev-0a72627e4c app/Uploads/Controllers/DrawioImageController.php:68, ev-632c09f5a9 app/Uploads/Controllers/DrawioImageController.php:59, ev-a617a5a4b9 routes/web.php:157
    Given a signed-in user
    # evidence: ev-a927f901c0 routes/web.php:157
    When the user creates an image
    # evidence: ev-6877d711a5 app/Uploads/Controllers/DrawioImageController.php:62, ev-7b81a69703 app/Uploads/Controllers/DrawioImageController.php:61, ev-a271f0ed89 app/Uploads/Controllers/DrawioImageController.php:61, ev-dc658ea08c app/Uploads/Controllers/DrawioImageController.php:62
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem            |
      # evidence: ev-7b81a69703 app/Uploads/Controllers/DrawioImageController.php:61
      | image       | missing            |
      # evidence: ev-a271f0ed89 app/Uploads/Controllers/DrawioImageController.php:61
      | image       | not a text         |
      # evidence: ev-dc658ea08c app/Uploads/Controllers/DrawioImageController.php:62
      | uploaded to | missing            |
      # evidence: ev-6877d711a5 app/Uploads/Controllers/DrawioImageController.php:62
      | uploaded to | not a whole number |

  # evidence: ev-a927f901c0 routes/web.php:157
  @command:CreateImage @confidence:strong
  Scenario: An unauthenticated user cannot create an image
    # evidence: ev-a617a5a4b9 routes/web.php:157
    Given a user who is not signed in
    # evidence: ev-a927f901c0 routes/web.php:157
    When the user creates an image
    # evidence: ev-a617a5a4b9 routes/web.php:157
    Then the request is denied as unauthorized

  # evidence: ev-a927f901c0 routes/web.php:157
  @command:CreateImage @confidence:strong
  Scenario: A user without the image-create-all permission cannot create an image
    # evidence: ev-0a72627e4c app/Uploads/Controllers/DrawioImageController.php:68, ev-632c09f5a9 app/Uploads/Controllers/DrawioImageController.php:59
    Given a user without the "image-create-all" permission
    # evidence: ev-a927f901c0 routes/web.php:157
    When the user creates an image
    # evidence: ev-0a72627e4c app/Uploads/Controllers/DrawioImageController.php:68, ev-632c09f5a9 app/Uploads/Controllers/DrawioImageController.php:59
    Then the request is denied as forbidden

  # evidence: ev-a60c2e6bb6 routes/web.php:156
  @query:GetAsBase64 @confidence:strong
  Scenario: Retrieve the as base64
    # evidence: ev-6b8ac30be2 routes/web.php:156
    Given a signed-in user
    # evidence: ev-a60c2e6bb6 routes/web.php:156
    And an existing as base64
    # evidence: ev-a60c2e6bb6 routes/web.php:156
    When the user retrieves the as base64
    # evidence: ev-087509b613 routes/web.php:156
    Then the as base64 is returned

  # evidence: ev-a60c2e6bb6 routes/web.php:156
  @query:GetAsBase64 @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the as base64
    # evidence: ev-6b8ac30be2 routes/web.php:156
    Given a user who is not signed in
    # evidence: ev-a60c2e6bb6 routes/web.php:156
    When the user retrieves the as base64
    # evidence: ev-6b8ac30be2 routes/web.php:156
    Then the request is denied as unauthorized

  # evidence: ev-b91f421ab7 routes/web.php:158
  @query:ShowEditImageForm @confidence:strong
  Scenario: Show the edit image form
    # evidence: ev-c793a2523f routes/web.php:158
    Given a signed-in user
    # evidence: ev-b91f421ab7 routes/web.php:158
    And an existing image
    # evidence: ev-b91f421ab7 routes/web.php:158
    When the user shows the edit image form
    # evidence: ev-95bbb355e3 routes/web.php:158
    Then the edit image form is returned

  # evidence: ev-b91f421ab7 routes/web.php:158
  @query:ShowEditImageForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit image form
    # evidence: ev-c793a2523f routes/web.php:158
    Given a user who is not signed in
    # evidence: ev-b91f421ab7 routes/web.php:158
    When the user shows the edit image form
    # evidence: ev-c793a2523f routes/web.php:158
    Then the request is denied as unauthorized

  # evidence: ev-88beb1b581 routes/web.php:153
  @query:ListGalleryImages @confidence:strong
  Scenario: List the gallery images
    # evidence: ev-64769b82fe routes/web.php:153
    Given a signed-in user
    # evidence: ev-88beb1b581 routes/web.php:153
    When the user lists the gallery images
    # evidence: ev-84de04168d routes/web.php:153
    Then the gallery images are returned

  # evidence: ev-88beb1b581 routes/web.php:153
  @query:ListGalleryImages @confidence:strong
  Scenario: An unauthenticated user cannot list the gallery images
    # evidence: ev-64769b82fe routes/web.php:153
    Given a user who is not signed in
    # evidence: ev-88beb1b581 routes/web.php:153
    When the user lists the gallery images
    # evidence: ev-64769b82fe routes/web.php:153
    Then the request is denied as unauthorized

  # evidence: ev-10839aa1a1 routes/web.php:154
  @command:CreateImageGallery @confidence:strong
  Scenario: Create an image gallery
    # evidence: ev-4e623eb860 app/Uploads/Controllers/GalleryImageController.php:73, ev-5f22b4a88b routes/web.php:154, ev-6555c249f9 app/Uploads/Controllers/GalleryImageController.php:58
    Given a signed-in user
    # evidence: ev-10839aa1a1 routes/web.php:154, ev-3751687cf7 app/Uploads/Controllers/GalleryImageController.php:56
    When the user creates an image gallery with
      | field       | rules             |
      | uploaded_to | required, integer |
    # evidence: ev-0dadfe5c02 routes/web.php:154
    Then the image gallery is created

  # evidence: ev-10839aa1a1 routes/web.php:154
  @command:CreateImageGallery @confidence:strong
  Scenario Outline: Creating an image gallery is rejected when a field is invalid
    # evidence: ev-4e623eb860 app/Uploads/Controllers/GalleryImageController.php:73, ev-5f22b4a88b routes/web.php:154, ev-6555c249f9 app/Uploads/Controllers/GalleryImageController.php:58
    Given a signed-in user
    # evidence: ev-10839aa1a1 routes/web.php:154
    When the user creates an image gallery
    # evidence: ev-0539dae7d4 app/Uploads/Controllers/GalleryImageController.php:63, ev-8817341c1a app/Uploads/Controllers/GalleryImageController.php:63
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field       | problem            |
      # evidence: ev-8817341c1a app/Uploads/Controllers/GalleryImageController.php:63
      | uploaded to | missing            |
      # evidence: ev-0539dae7d4 app/Uploads/Controllers/GalleryImageController.php:63
      | uploaded to | not a whole number |

  # evidence: ev-10839aa1a1 routes/web.php:154
  @command:CreateImageGallery @confidence:strong
  Scenario: An unauthenticated user cannot create an image gallery
    # evidence: ev-5f22b4a88b routes/web.php:154
    Given a user who is not signed in
    # evidence: ev-10839aa1a1 routes/web.php:154
    When the user creates an image gallery
    # evidence: ev-5f22b4a88b routes/web.php:154
    Then the request is denied as unauthorized

  # evidence: ev-10839aa1a1 routes/web.php:154
  @command:CreateImageGallery @confidence:strong
  Scenario: A user without the image-create-all permission cannot create an image gallery
    # evidence: ev-4e623eb860 app/Uploads/Controllers/GalleryImageController.php:73, ev-6555c249f9 app/Uploads/Controllers/GalleryImageController.php:58
    Given a user without the "image-create-all" permission
    # evidence: ev-10839aa1a1 routes/web.php:154
    When the user creates an image gallery
    # evidence: ev-4e623eb860 app/Uploads/Controllers/GalleryImageController.php:73, ev-6555c249f9 app/Uploads/Controllers/GalleryImageController.php:58
    Then the request is denied as forbidden

  # evidence: ev-884527f25f routes/web.php:37
  @query:GetImage @confidence:strong
  Scenario: Retrieve the image
    # evidence: ev-e675361e67 routes/web.php:37
    Given a signed-in user
    # evidence: ev-884527f25f routes/web.php:37
    And an existing image
    # evidence: ev-884527f25f routes/web.php:37
    When the user retrieves the image
    # evidence: ev-4ad467768a routes/web.php:37
    Then the image is returned

  # evidence: ev-884527f25f routes/web.php:37
  @query:GetImage @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the image
    # evidence: ev-e675361e67 routes/web.php:37
    Given a user who is not signed in
    # evidence: ev-884527f25f routes/web.php:37
    When the user retrieves the image
    # evidence: ev-e675361e67 routes/web.php:37
    Then the request is denied as unauthorized
