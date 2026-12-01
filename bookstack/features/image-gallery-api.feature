# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ImageGalleryApi
Feature: ImageGalleryApi
  Operations found in the code: GET /api/image-gallery, POST /api/image-gallery, DELETE /api/image-gallery/{id}, GET /api/image-gallery/{id}, PUT /api/image-gallery/{id}, GET /api/image-gallery/{id}/data, GET /api/image-gallery/url/data.

  # evidence: ev-e9f6673740 routes/api.php:85
  @query:ViewImageGalleryPage @confidence:inferred
  Scenario: View the image gallery page
    # evidence: ev-e9f6673740 routes/api.php:85
    When the user views the image gallery page
    # evidence: ev-83589b1f45 routes/api.php:85
    Then the image gallery page is returned

  # evidence: ev-7c97905180 routes/api.php:86
  @command:CreateImageGalleryApi @confidence:inferred
  Scenario: Create an image gallery api
    # evidence: ev-7c97905180 routes/api.php:86
    When the user creates an image gallery api
    # evidence: ev-31504fb764 routes/api.php:86
    Then the image gallery api is created

  # evidence: ev-f271aa1b3a routes/api.php:91
  @command:DeleteImageGalleryApi @confidence:inferred
  Scenario: Delete the image gallery api
    # evidence: ev-f271aa1b3a routes/api.php:91
    Given an existing image gallery api
    # evidence: ev-f271aa1b3a routes/api.php:91
    When the user deletes the image gallery api
    # evidence: ev-1eb4197158 routes/api.php:91
    Then the image gallery api is deleted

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
  @command:UpdateImageGalleryApi @confidence:inferred
  Scenario: Update the image gallery api
    # evidence: ev-f03a00ff4a routes/api.php:90
    Given an existing image gallery api
    # evidence: ev-f03a00ff4a routes/api.php:90
    When the user updates the image gallery api
    # evidence: ev-526e173283 routes/api.php:90
    Then the image gallery api is updated

  # evidence: ev-ca547ab997 routes/api.php:89
  @query:ListImageGalleryApisById @confidence:inferred
  Scenario: List the image gallery apis by id
    # evidence: ev-ca547ab997 routes/api.php:89
    Given an existing image gallery apis by id
    # evidence: ev-ca547ab997 routes/api.php:89
    When the user lists the image gallery apis by id
    # evidence: ev-ce8b0925d7 routes/api.php:89
    Then the image gallery apis by ids are returned

  # evidence: ev-346515c707 routes/api.php:87
  @query:ListImageGalleryApis @confidence:inferred
  Scenario: List the image gallery apis
    # evidence: ev-346515c707 routes/api.php:87
    When the user lists the image gallery apis
    # evidence: ev-a37daf82bb routes/api.php:87
    Then the image gallery apises are returned
