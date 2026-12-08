# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ImageGalleryApi
Feature: ImageGalleryApi
  Operations found in the code: GET /api/image-gallery, POST /api/image-gallery, DELETE /api/image-gallery/{id}, GET /api/image-gallery/{id}, PUT /api/image-gallery/{id}, GET /api/image-gallery/{id}/data, GET /api/image-gallery/url/data.

  # evidence: ev-e9f6673740 routes/api.php:85
  @query:ListImageGalleryApis @confidence:inferred
  Scenario: List the image gallery apis
    # evidence: ev-e9f6673740 routes/api.php:85
    When the user lists the image gallery apis
    # evidence: ev-83589b1f45 routes/api.php:85
    Then the image gallery apis are returned

  # evidence: ev-7c97905180 routes/api.php:86
  @command:CreateImageGalleryApi @confidence:strong
  Scenario: Create an image gallery api
    # evidence: ev-a2085c09dc app/Uploads/Controllers/ImageGalleryApiController.php:78, ev-c4508c4a02 app/Uploads/Controllers/ImageGalleryApiController.php:75
    Given a signed-in user
    # evidence: ev-7c97905180 routes/api.php:86
    When the user creates an image gallery api
    # evidence: ev-31504fb764 routes/api.php:86
    Then the image gallery api is created

  # evidence: ev-7c97905180 routes/api.php:86
  @command:CreateImageGalleryApi @confidence:strong
  Scenario: A user without the image-create-all permission cannot create an image gallery api
    # evidence: ev-a2085c09dc app/Uploads/Controllers/ImageGalleryApiController.php:78, ev-c4508c4a02 app/Uploads/Controllers/ImageGalleryApiController.php:75
    Given a user without the "image-create-all" permission
    # evidence: ev-7c97905180 routes/api.php:86
    When the user creates an image gallery api
    # evidence: ev-a2085c09dc app/Uploads/Controllers/ImageGalleryApiController.php:78, ev-c4508c4a02 app/Uploads/Controllers/ImageGalleryApiController.php:75
    Then the request is denied as forbidden

  # evidence: ev-f271aa1b3a routes/api.php:91
  @command:DeleteImageGalleryApi @confidence:strong
  Scenario: Delete the image gallery api
    # evidence: ev-fb83a8dc60 app/Uploads/Controllers/ImageGalleryApiController.php:163
    Given a signed-in user
    # evidence: ev-f271aa1b3a routes/api.php:91
    And an existing image gallery api
    # evidence: ev-f271aa1b3a routes/api.php:91
    When the user deletes the image gallery api
    # evidence: ev-1eb4197158 routes/api.php:91
    Then the image gallery api is deleted

  # evidence: ev-f271aa1b3a routes/api.php:91
  @command:DeleteImageGalleryApi @confidence:strong
  Scenario: A user without the image-delete permission cannot delete the image gallery api
    # evidence: ev-fb83a8dc60 app/Uploads/Controllers/ImageGalleryApiController.php:163
    Given a user without the "image-delete" permission
    # evidence: ev-f271aa1b3a routes/api.php:91
    When the user deletes the image gallery api
    # evidence: ev-fb83a8dc60 app/Uploads/Controllers/ImageGalleryApiController.php:163
    Then the request is denied as forbidden

  # evidence: ev-428e704447 routes/api.php:88
  @query:GetImageGalleryApi @confidence:inferred
  Scenario: Retrieve the image gallery api
    # evidence: ev-428e704447 routes/api.php:88
    Given an existing image gallery api
    # evidence: ev-428e704447 routes/api.php:88
    When the user retrieves the image gallery api
    # evidence: ev-6f1f9d9a43 routes/api.php:88
    Then the image gallery api is returned

  # evidence: ev-f03a00ff4a routes/api.php:90
  @command:UpdateImageGalleryApi @confidence:strong
  Scenario: Update the image gallery api
    # evidence: ev-fc47fbd0be app/Uploads/Controllers/ImageGalleryApiController.php:145
    Given a signed-in user
    # evidence: ev-f03a00ff4a routes/api.php:90
    And an existing image gallery api
    # evidence: ev-f03a00ff4a routes/api.php:90
    When the user updates the image gallery api
    # evidence: ev-526e173283 routes/api.php:90
    Then the image gallery api is updated

  # evidence: ev-f03a00ff4a routes/api.php:90
  @command:UpdateImageGalleryApi @confidence:strong
  Scenario: A user without the image-update permission cannot update the image gallery api
    # evidence: ev-fc47fbd0be app/Uploads/Controllers/ImageGalleryApiController.php:145
    Given a user without the "image-update" permission
    # evidence: ev-f03a00ff4a routes/api.php:90
    When the user updates the image gallery api
    # evidence: ev-fc47fbd0be app/Uploads/Controllers/ImageGalleryApiController.php:145
    Then the request is denied as forbidden

  # evidence: ev-ca547ab997 routes/api.php:89
  @query:ListDataImageGalleryApis @confidence:inferred
  Scenario: List the data image gallery apis
    # evidence: ev-ca547ab997 routes/api.php:89
    Given an existing data image gallery apis
    # evidence: ev-ca547ab997 routes/api.php:89
    When the user lists the data image gallery apis
    # evidence: ev-ce8b0925d7 routes/api.php:89
    Then the data image gallery apis are returned

  # evidence: ev-346515c707 routes/api.php:87
  @query:ListUrlDataImageGalleryApis @confidence:inferred
  Scenario: List the url data image gallery apis
    # evidence: ev-346515c707 routes/api.php:87
    When the user lists the url data image gallery apis
    # evidence: ev-a37daf82bb routes/api.php:87
    Then the url data image gallery apis are returned
