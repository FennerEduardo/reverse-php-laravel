# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Book
Feature: Book
  Operations found in the code: GET /api/books, POST /api/books, DELETE /api/books/{id}, GET /api/books/{id}, PUT /api/books/{id}, GET /api/books/{id}/export/html, GET /api/books/{id}/export/markdown, GET /api/books/{id}/export/pdf, GET /api/books/{id}/export/plaintext, GET /api/books/{id}/export/zip, DELETE /books/{bookSlug}/chapter/{chapterSlug}, GET /books/{bookSlug}/chapter/{chapterSlug}, PUT /books/{bookSlug}/chapter/{chapterSlug}, POST /books/{bookSlug}/chapter/{chapterSlug}/convert-to-book, GET /books/{bookSlug}/chapter/{chapterSlug}/copy, POST /books/{bookSlug}/chapter/{chapterSlug}/copy, POST /books/{bookSlug}/chapter/{chapterSlug}/create-guest-page, GET /books/{bookSlug}/chapter/{chapterSlug}/create-page, GET /books/{bookSlug}/chapter/{chapterSlug}/delete, GET /books/{bookSlug}/chapter/{chapterSlug}/edit, GET /books/{bookSlug}/chapter/{chapterSlug}/export/html, GET /books/{bookSlug}/chapter/{chapterSlug}/export/markdown, GET /books/{bookSlug}/chapter/{chapterSlug}/export/pdf, GET /books/{bookSlug}/chapter/{chapterSlug}/export/plaintext, GET /books/{bookSlug}/chapter/{chapterSlug}/export/zip, GET /books/{bookSlug}/chapter/{chapterSlug}/move, PUT /books/{bookSlug}/chapter/{chapterSlug}/move, POST /books/{bookSlug}/convert-to-shelf, GET /books/{bookSlug}/copy, POST /books/{bookSlug}/copy, GET /books/{bookSlug}/create-chapter, POST /books/{bookSlug}/create-chapter, POST /books/{bookSlug}/create-guest-page, GET /books/{bookSlug}/create-page, DELETE /books/{bookSlug}/draft/{pageId}, GET /books/{bookSlug}/draft/{pageId}, POST /books/{bookSlug}/draft/{pageId}, GET /books/{bookSlug}/draft/{pageId}/delete, DELETE /books/{bookSlug}/page/{pageSlug}, GET /books/{bookSlug}/page/{pageSlug}, PUT /books/{bookSlug}/page/{pageSlug}, GET /books/{bookSlug}/page/{pageSlug}/copy, POST /books/{bookSlug}/page/{pageSlug}/copy, GET /books/{bookSlug}/page/{pageSlug}/delete, GET /books/{bookSlug}/page/{pageSlug}/edit, GET /books/{bookSlug}/page/{pageSlug}/export/html, GET /books/{bookSlug}/page/{pageSlug}/export/markdown, GET /books/{bookSlug}/page/{pageSlug}/export/pdf, GET /books/{bookSlug}/page/{pageSlug}/export/plaintext, GET /books/{bookSlug}/page/{pageSlug}/export/zip, GET /books/{bookSlug}/page/{pageSlug}/move, PUT /books/{bookSlug}/page/{pageSlug}/move, GET /books/{bookSlug}/page/{pageSlug}/revision/{revisionNum}, DELETE /books/{bookSlug}/page/{pageSlug}/revision/{revisionNum}/delete, PUT /books/{bookSlug}/page/{pageSlug}/revision/{revisionNum}/restore, GET /books/{bookSlug}/sort, PUT /books/{bookSlug}/sort, GET /books/{slug}/delete, GET /books/{slug}/edit, GET /books/{slug}/sort-item, GET /create-book.

  # evidence: ev-34b5d26430 routes/web.php:67, ev-8e2689fc51 routes/api.php:47
  @query:ListBooks @confidence:strong
  Scenario: List the books
    # evidence: ev-980f7ab536 routes/web.php:67
    Given a signed-in user
    # evidence: ev-34b5d26430 routes/web.php:67, ev-8e2689fc51 routes/api.php:47
    When the user lists the books
    # evidence: ev-80d8f99283 routes/api.php:47, ev-d19311b813 routes/web.php:67
    Then the books are returned

  # evidence: ev-34b5d26430 routes/web.php:67, ev-8e2689fc51 routes/api.php:47
  @query:ListBooks @confidence:strong
  Scenario: An unauthenticated user cannot list the books
    # evidence: ev-980f7ab536 routes/web.php:67
    Given a user who is not signed in
    # evidence: ev-34b5d26430 routes/web.php:67, ev-8e2689fc51 routes/api.php:47
    When the user lists the books
    # evidence: ev-980f7ab536 routes/web.php:67
    Then the request is denied as unauthorized

  # evidence: ev-91abf7b2e1 routes/web.php:68, ev-9363c9e01d routes/api.php:48
  @command:CreateBook @confidence:strong
  Scenario: Create a book
    # evidence: ev-e228410438 routes/web.php:68
    Given a signed-in user
    # evidence: ev-91abf7b2e1 routes/web.php:68, ev-9363c9e01d routes/api.php:48
    When the user creates a book
    # evidence: ev-4223d72542 routes/web.php:68, ev-663a6cb1d7 routes/api.php:48
    Then the book is created

  # evidence: ev-91abf7b2e1 routes/web.php:68, ev-9363c9e01d routes/api.php:48
  @command:CreateBook @confidence:strong
  Scenario: An unauthenticated user cannot create a book
    # evidence: ev-e228410438 routes/web.php:68
    Given a user who is not signed in
    # evidence: ev-91abf7b2e1 routes/web.php:68, ev-9363c9e01d routes/api.php:48
    When the user creates a book
    # evidence: ev-e228410438 routes/web.php:68
    Then the request is denied as unauthorized

  # evidence: ev-0f9ab4cdee routes/api.php:51, ev-58726b1e5e routes/web.php:71
  @command:DeleteBook @confidence:strong
  Scenario: Delete the book
    # evidence: ev-c17086a78c routes/web.php:71
    Given a signed-in user
    # evidence: ev-0f9ab4cdee routes/api.php:51, ev-58726b1e5e routes/web.php:71
    And an existing book
    # evidence: ev-0f9ab4cdee routes/api.php:51, ev-58726b1e5e routes/web.php:71
    When the user deletes the book
    # evidence: ev-0268ada6fa routes/api.php:51, ev-1e9e8a9bde routes/web.php:71
    Then the book is deleted

  # evidence: ev-0f9ab4cdee routes/api.php:51, ev-58726b1e5e routes/web.php:71
  @command:DeleteBook @confidence:strong
  Scenario: An unauthenticated user cannot delete the book
    # evidence: ev-c17086a78c routes/web.php:71
    Given a user who is not signed in
    # evidence: ev-0f9ab4cdee routes/api.php:51, ev-58726b1e5e routes/web.php:71
    When the user deletes the book
    # evidence: ev-c17086a78c routes/web.php:71
    Then the request is denied as unauthorized

  # evidence: ev-925a87a858 routes/web.php:73, ev-9651ae0a1f routes/api.php:49
  @query:GetBook @confidence:strong
  Scenario: Retrieve the book
    # evidence: ev-467c50cbe5 routes/web.php:73
    Given a signed-in user
    # evidence: ev-925a87a858 routes/web.php:73, ev-9651ae0a1f routes/api.php:49
    And an existing book
    # evidence: ev-925a87a858 routes/web.php:73, ev-9651ae0a1f routes/api.php:49
    When the user retrieves the book
    # evidence: ev-83b5004902 routes/api.php:49, ev-a67af2edc0 routes/web.php:73
    Then the book is returned

  # evidence: ev-925a87a858 routes/web.php:73, ev-9651ae0a1f routes/api.php:49
  @query:GetBook @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the book
    # evidence: ev-467c50cbe5 routes/web.php:73
    Given a user who is not signed in
    # evidence: ev-925a87a858 routes/web.php:73, ev-9651ae0a1f routes/api.php:49
    When the user retrieves the book
    # evidence: ev-467c50cbe5 routes/web.php:73
    Then the request is denied as unauthorized

  # evidence: ev-3508efa851 routes/api.php:50, ev-e32ed27465 routes/web.php:70
  @command:UpdateBook @confidence:strong
  Scenario: Update the book
    # evidence: ev-be8a25c45d routes/web.php:70
    Given a signed-in user
    # evidence: ev-3508efa851 routes/api.php:50, ev-e32ed27465 routes/web.php:70
    And an existing book
    # evidence: ev-3508efa851 routes/api.php:50, ev-e32ed27465 routes/web.php:70
    When the user updates the book
    # evidence: ev-0a26e641d8 routes/web.php:70, ev-122464e95a routes/api.php:50
    Then the book is updated

  # evidence: ev-3508efa851 routes/api.php:50, ev-e32ed27465 routes/web.php:70
  @command:UpdateBook @confidence:strong
  Scenario: An unauthenticated user cannot update the book
    # evidence: ev-be8a25c45d routes/web.php:70
    Given a user who is not signed in
    # evidence: ev-3508efa851 routes/api.php:50, ev-e32ed27465 routes/web.php:70
    When the user updates the book
    # evidence: ev-be8a25c45d routes/web.php:70
    Then the request is denied as unauthorized

  # evidence: ev-2f737054ca routes/web.php:83, ev-b18b9d70a5 routes/api.php:52
  @query:ExportBookAsHtml @confidence:strong
  Scenario: Export the book as "html"
    # evidence: ev-ffd00532fd routes/web.php:83
    Given a signed-in user
    # evidence: ev-2f737054ca routes/web.php:83, ev-b18b9d70a5 routes/api.php:52
    And an existing book
    # evidence: ev-2f737054ca routes/web.php:83, ev-b18b9d70a5 routes/api.php:52
    When the user exports the book as "html"
    # evidence: ev-358a606189 routes/web.php:83, ev-c33c54841c routes/api.php:52
    Then the book is returned

  # evidence: ev-2f737054ca routes/web.php:83, ev-b18b9d70a5 routes/api.php:52
  @query:ExportBookAsHtml @confidence:strong
  Scenario: An unauthenticated user cannot export the book as "html"
    # evidence: ev-ffd00532fd routes/web.php:83
    Given a user who is not signed in
    # evidence: ev-2f737054ca routes/web.php:83, ev-b18b9d70a5 routes/api.php:52
    When the user exports the book as "html"
    # evidence: ev-ffd00532fd routes/web.php:83
    Then the request is denied as unauthorized

  # evidence: ev-3fd4b46197 routes/web.php:85, ev-83cf5af3fc routes/api.php:55
  @query:ExportBookAsMarkdown @confidence:strong
  Scenario: Export the book as "markdown"
    # evidence: ev-c0c486cede routes/web.php:85
    Given a signed-in user
    # evidence: ev-3fd4b46197 routes/web.php:85, ev-83cf5af3fc routes/api.php:55
    And an existing book
    # evidence: ev-3fd4b46197 routes/web.php:85, ev-83cf5af3fc routes/api.php:55
    When the user exports the book as "markdown"
    # evidence: ev-1f2dc26ae5 routes/api.php:55, ev-d70c2db84d routes/web.php:85
    Then the book is returned

  # evidence: ev-3fd4b46197 routes/web.php:85, ev-83cf5af3fc routes/api.php:55
  @query:ExportBookAsMarkdown @confidence:strong
  Scenario: An unauthenticated user cannot export the book as "markdown"
    # evidence: ev-c0c486cede routes/web.php:85
    Given a user who is not signed in
    # evidence: ev-3fd4b46197 routes/web.php:85, ev-83cf5af3fc routes/api.php:55
    When the user exports the book as "markdown"
    # evidence: ev-c0c486cede routes/web.php:85
    Then the request is denied as unauthorized

  # evidence: ev-86f921ae59 routes/web.php:84, ev-8b765849fb routes/api.php:53
  @query:ExportBookAsPdf @confidence:strong
  Scenario: Export the book as "pdf"
    # evidence: ev-1f3229e6c6 routes/web.php:84
    Given a signed-in user
    # evidence: ev-86f921ae59 routes/web.php:84, ev-8b765849fb routes/api.php:53
    And an existing book
    # evidence: ev-86f921ae59 routes/web.php:84, ev-8b765849fb routes/api.php:53
    When the user exports the book as "pdf"
    # evidence: ev-6377cfd933 routes/web.php:84, ev-821dbb7314 routes/api.php:53
    Then the book is returned

  # evidence: ev-86f921ae59 routes/web.php:84, ev-8b765849fb routes/api.php:53
  @query:ExportBookAsPdf @confidence:strong
  Scenario: An unauthenticated user cannot export the book as "pdf"
    # evidence: ev-1f3229e6c6 routes/web.php:84
    Given a user who is not signed in
    # evidence: ev-86f921ae59 routes/web.php:84, ev-8b765849fb routes/api.php:53
    When the user exports the book as "pdf"
    # evidence: ev-1f3229e6c6 routes/web.php:84
    Then the request is denied as unauthorized

  # evidence: ev-6b3efee668 routes/web.php:87, ev-b81e8c00b2 routes/api.php:54
  @query:ExportBookAsPlaintext @confidence:strong
  Scenario: Export the book as "plaintext"
    # evidence: ev-4c13482f39 routes/web.php:87
    Given a signed-in user
    # evidence: ev-6b3efee668 routes/web.php:87, ev-b81e8c00b2 routes/api.php:54
    And an existing book
    # evidence: ev-6b3efee668 routes/web.php:87, ev-b81e8c00b2 routes/api.php:54
    When the user exports the book as "plaintext"
    # evidence: ev-7e920d096d routes/api.php:54, ev-cc0b42c941 routes/web.php:87
    Then the book is returned

  # evidence: ev-6b3efee668 routes/web.php:87, ev-b81e8c00b2 routes/api.php:54
  @query:ExportBookAsPlaintext @confidence:strong
  Scenario: An unauthenticated user cannot export the book as "plaintext"
    # evidence: ev-4c13482f39 routes/web.php:87
    Given a user who is not signed in
    # evidence: ev-6b3efee668 routes/web.php:87, ev-b81e8c00b2 routes/api.php:54
    When the user exports the book as "plaintext"
    # evidence: ev-4c13482f39 routes/web.php:87
    Then the request is denied as unauthorized

  # evidence: ev-0810ca9c9a routes/api.php:56, ev-feaf171405 routes/web.php:86
  @query:ExportBookAsZip @confidence:strong
  Scenario: Export the book as "zip"
    # evidence: ev-c61832af51 routes/web.php:86
    Given a signed-in user
    # evidence: ev-0810ca9c9a routes/api.php:56, ev-feaf171405 routes/web.php:86
    And an existing book
    # evidence: ev-0810ca9c9a routes/api.php:56, ev-feaf171405 routes/web.php:86
    When the user exports the book as "zip"
    # evidence: ev-9c731f385c routes/web.php:86, ev-adb2af77f3 routes/api.php:56
    Then the book is returned

  # evidence: ev-0810ca9c9a routes/api.php:56, ev-feaf171405 routes/web.php:86
  @query:ExportBookAsZip @confidence:strong
  Scenario: An unauthenticated user cannot export the book as "zip"
    # evidence: ev-c61832af51 routes/web.php:86
    Given a user who is not signed in
    # evidence: ev-0810ca9c9a routes/api.php:56, ev-feaf171405 routes/web.php:86
    When the user exports the book as "zip"
    # evidence: ev-c61832af51 routes/web.php:86
    Then the request is denied as unauthorized

  # evidence: ev-be3dcce0c2 routes/web.php:147
  @command:DeleteBookChapter @confidence:strong
  Scenario: Delete the book chapter
    # evidence: ev-e1e8f73065 routes/web.php:147
    Given a signed-in user
    # evidence: ev-be3dcce0c2 routes/web.php:147
    And an existing book chapter
    # evidence: ev-be3dcce0c2 routes/web.php:147
    When the user deletes the book chapter
    # evidence: ev-26304bd6ca routes/web.php:147
    Then the book chapter is deleted

  # evidence: ev-be3dcce0c2 routes/web.php:147
  @command:DeleteBookChapter @confidence:strong
  Scenario: An unauthenticated user cannot delete the book chapter
    # evidence: ev-e1e8f73065 routes/web.php:147
    Given a user who is not signed in
    # evidence: ev-be3dcce0c2 routes/web.php:147
    When the user deletes the book chapter
    # evidence: ev-e1e8f73065 routes/web.php:147
    Then the request is denied as unauthorized

  # evidence: ev-953c39238b routes/web.php:130
  @query:GetBookChapter @confidence:strong
  Scenario: Retrieve the book chapter
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Given a signed-in user
    # evidence: ev-953c39238b routes/web.php:130
    And an existing book chapter
    # evidence: ev-953c39238b routes/web.php:130
    When the user retrieves the book chapter
    # evidence: ev-7c6c1743c6 routes/web.php:130
    Then the book chapter is returned

  # evidence: ev-953c39238b routes/web.php:130
  @query:GetBookChapter @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the book chapter
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Given a user who is not signed in
    # evidence: ev-953c39238b routes/web.php:130
    When the user retrieves the book chapter
    # evidence: ev-4c96a3a2d8 routes/web.php:130
    Then the request is denied as unauthorized

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateBookChapter @confidence:strong
  Scenario: Update the book chapter
    # evidence: ev-6b0f9699bc routes/web.php:131
    Given a signed-in user
    # evidence: ev-834c6da4fb routes/web.php:131
    And an existing book chapter
    # evidence: ev-834c6da4fb routes/web.php:131
    When the user updates the book chapter
    # evidence: ev-6c1520ed45 routes/web.php:131
    Then the book chapter is updated

  # evidence: ev-834c6da4fb routes/web.php:131
  @command:UpdateBookChapter @confidence:strong
  Scenario: An unauthenticated user cannot update the book chapter
    # evidence: ev-6b0f9699bc routes/web.php:131
    Given a user who is not signed in
    # evidence: ev-834c6da4fb routes/web.php:131
    When the user updates the book chapter
    # evidence: ev-6b0f9699bc routes/web.php:131
    Then the request is denied as unauthorized

  # evidence: ev-7a9f3eda47 routes/web.php:137
  @command:CreateBookChapterConvertToBook @confidence:strong
  Scenario: Create the book chapter convert to book
    # evidence: ev-b1d6d00bd6 routes/web.php:137
    Given a signed-in user
    # evidence: ev-7a9f3eda47 routes/web.php:137
    When the user creates the book chapter convert to book
    # evidence: ev-7ea1b5ec63 routes/web.php:137
    Then the book chapter convert to book is created

  # evidence: ev-7a9f3eda47 routes/web.php:137
  @command:CreateBookChapterConvertToBook @confidence:strong
  Scenario: An unauthenticated user cannot create the book chapter convert to book
    # evidence: ev-b1d6d00bd6 routes/web.php:137
    Given a user who is not signed in
    # evidence: ev-7a9f3eda47 routes/web.php:137
    When the user creates the book chapter convert to book
    # evidence: ev-b1d6d00bd6 routes/web.php:137
    Then the request is denied as unauthorized

  # evidence: ev-5e0264d5b5 routes/web.php:134
  @query:ShowCopyBookFormChapter @confidence:strong
  Scenario: Show the copy book form chapter
    # evidence: ev-020f4e9fe5 routes/web.php:134
    Given a signed-in user
    # evidence: ev-5e0264d5b5 routes/web.php:134
    And an existing copy book form chapter
    # evidence: ev-5e0264d5b5 routes/web.php:134
    When the user shows the copy book form chapter
    # evidence: ev-bf3b74ea57 routes/web.php:134
    Then the copy book form chapter is returned

  # evidence: ev-5e0264d5b5 routes/web.php:134
  @query:ShowCopyBookFormChapter @confidence:strong
  Scenario: An unauthenticated user cannot show the copy book form chapter
    # evidence: ev-020f4e9fe5 routes/web.php:134
    Given a user who is not signed in
    # evidence: ev-5e0264d5b5 routes/web.php:134
    When the user shows the copy book form chapter
    # evidence: ev-020f4e9fe5 routes/web.php:134
    Then the request is denied as unauthorized

  # evidence: ev-afaa09dc0e routes/web.php:135
  @command:CopyBookChapter @confidence:strong
  Scenario: Copy the book chapter
    # evidence: ev-4d8904d39c routes/web.php:135
    Given a signed-in user
    # evidence: ev-afaa09dc0e routes/web.php:135
    And an existing book chapter
    # evidence: ev-afaa09dc0e routes/web.php:135
    When the user copies the book chapter
    # evidence: ev-d96e5ed0a5 routes/web.php:135
    Then the book chapter is copied

  # evidence: ev-afaa09dc0e routes/web.php:135
  @command:CopyBookChapter @confidence:strong
  Scenario: An unauthenticated user cannot copy the book chapter
    # evidence: ev-4d8904d39c routes/web.php:135
    Given a user who is not signed in
    # evidence: ev-afaa09dc0e routes/web.php:135
    When the user copies the book chapter
    # evidence: ev-4d8904d39c routes/web.php:135
    Then the request is denied as unauthorized

  # evidence: ev-0fb95da801 routes/web.php:127
  @command:CreateAsGuestChapter @confidence:strong
  Scenario: Create the as guest chapter
    # evidence: ev-90df859fbf routes/web.php:127
    Given a signed-in user
    # evidence: ev-0fb95da801 routes/web.php:127
    When the user creates the as guest chapter
    # evidence: ev-14ec0e9cb3 routes/web.php:127
    Then the as guest chapter is created

  # evidence: ev-0fb95da801 routes/web.php:127
  @command:CreateAsGuestChapter @confidence:strong
  Scenario: An unauthenticated user cannot create the as guest chapter
    # evidence: ev-90df859fbf routes/web.php:127
    Given a user who is not signed in
    # evidence: ev-0fb95da801 routes/web.php:127
    When the user creates the as guest chapter
    # evidence: ev-90df859fbf routes/web.php:127
    Then the request is denied as unauthorized

  # evidence: ev-990cd31e42 routes/web.php:126
  @query:ShowCreateBookFormBooksChapterCreatePage @confidence:strong
  Scenario: Show the create book form books chapter create page
    # evidence: ev-b89dc20389 routes/web.php:126
    Given a signed-in user
    # evidence: ev-990cd31e42 routes/web.php:126
    And an existing create book form books chapter create page
    # evidence: ev-990cd31e42 routes/web.php:126
    When the user shows the create book form books chapter create page
    # evidence: ev-6214361c09 routes/web.php:126
    Then the create book form books chapter create page is returned

  # evidence: ev-990cd31e42 routes/web.php:126
  @query:ShowCreateBookFormBooksChapterCreatePage @confidence:strong
  Scenario: An unauthenticated user cannot show the create book form books chapter create page
    # evidence: ev-b89dc20389 routes/web.php:126
    Given a user who is not signed in
    # evidence: ev-990cd31e42 routes/web.php:126
    When the user shows the create book form books chapter create page
    # evidence: ev-b89dc20389 routes/web.php:126
    Then the request is denied as unauthorized

  # evidence: ev-9b82161584 routes/web.php:146
  @query:ShowDeleteBookFormChapter @confidence:strong
  Scenario: Show the delete book form chapter
    # evidence: ev-5cf1142a17 routes/web.php:146
    Given a signed-in user
    # evidence: ev-9b82161584 routes/web.php:146
    And an existing delete book form chapter
    # evidence: ev-9b82161584 routes/web.php:146
    When the user shows the delete book form chapter
    # evidence: ev-f95b858dc1 routes/web.php:146
    Then the delete book form chapter is returned

  # evidence: ev-9b82161584 routes/web.php:146
  @query:ShowDeleteBookFormChapter @confidence:strong
  Scenario: An unauthenticated user cannot show the delete book form chapter
    # evidence: ev-5cf1142a17 routes/web.php:146
    Given a user who is not signed in
    # evidence: ev-9b82161584 routes/web.php:146
    When the user shows the delete book form chapter
    # evidence: ev-5cf1142a17 routes/web.php:146
    Then the request is denied as unauthorized

  # evidence: ev-08f35cfbc1 routes/web.php:136
  @query:ShowEditBookFormChapter @confidence:strong
  Scenario: Show the edit book form chapter
    # evidence: ev-860bc5cbe1 routes/web.php:136
    Given a signed-in user
    # evidence: ev-08f35cfbc1 routes/web.php:136
    And an existing edit book form chapter
    # evidence: ev-08f35cfbc1 routes/web.php:136
    When the user shows the edit book form chapter
    # evidence: ev-638e44b797 routes/web.php:136
    Then the edit book form chapter is returned

  # evidence: ev-08f35cfbc1 routes/web.php:136
  @query:ShowEditBookFormChapter @confidence:strong
  Scenario: An unauthenticated user cannot show the edit book form chapter
    # evidence: ev-860bc5cbe1 routes/web.php:136
    Given a user who is not signed in
    # evidence: ev-08f35cfbc1 routes/web.php:136
    When the user shows the edit book form chapter
    # evidence: ev-860bc5cbe1 routes/web.php:136
    Then the request is denied as unauthorized

  # evidence: ev-2fc33726c3 routes/web.php:140
  @query:ExportChapterAsHtml @confidence:strong
  Scenario: Export the chapter as "html"
    # evidence: ev-2d4e9d791e routes/web.php:140
    Given a signed-in user
    # evidence: ev-2fc33726c3 routes/web.php:140
    And an existing chapter
    # evidence: ev-2fc33726c3 routes/web.php:140
    When the user exports the chapter as "html"
    # evidence: ev-c4f896d741 routes/web.php:140
    Then the chapter is returned

  # evidence: ev-2fc33726c3 routes/web.php:140
  @query:ExportChapterAsHtml @confidence:strong
  Scenario: An unauthenticated user cannot export the chapter as "html"
    # evidence: ev-2d4e9d791e routes/web.php:140
    Given a user who is not signed in
    # evidence: ev-2fc33726c3 routes/web.php:140
    When the user exports the chapter as "html"
    # evidence: ev-2d4e9d791e routes/web.php:140
    Then the request is denied as unauthorized

  # evidence: ev-c496cebc66 routes/web.php:141
  @query:ExportChapterAsMarkdown @confidence:strong
  Scenario: Export the chapter as "markdown"
    # evidence: ev-4d3c74b1cf routes/web.php:141
    Given a signed-in user
    # evidence: ev-c496cebc66 routes/web.php:141
    And an existing chapter
    # evidence: ev-c496cebc66 routes/web.php:141
    When the user exports the chapter as "markdown"
    # evidence: ev-4aa4d0c5ec routes/web.php:141
    Then the chapter is returned

  # evidence: ev-c496cebc66 routes/web.php:141
  @query:ExportChapterAsMarkdown @confidence:strong
  Scenario: An unauthenticated user cannot export the chapter as "markdown"
    # evidence: ev-4d3c74b1cf routes/web.php:141
    Given a user who is not signed in
    # evidence: ev-c496cebc66 routes/web.php:141
    When the user exports the chapter as "markdown"
    # evidence: ev-4d3c74b1cf routes/web.php:141
    Then the request is denied as unauthorized

  # evidence: ev-1f5d6ef75f routes/web.php:139
  @query:ExportChapterAsPdf @confidence:strong
  Scenario: Export the chapter as "pdf"
    # evidence: ev-a170df5298 routes/web.php:139
    Given a signed-in user
    # evidence: ev-1f5d6ef75f routes/web.php:139
    And an existing chapter
    # evidence: ev-1f5d6ef75f routes/web.php:139
    When the user exports the chapter as "pdf"
    # evidence: ev-2ed14a9714 routes/web.php:139
    Then the chapter is returned

  # evidence: ev-1f5d6ef75f routes/web.php:139
  @query:ExportChapterAsPdf @confidence:strong
  Scenario: An unauthenticated user cannot export the chapter as "pdf"
    # evidence: ev-a170df5298 routes/web.php:139
    Given a user who is not signed in
    # evidence: ev-1f5d6ef75f routes/web.php:139
    When the user exports the chapter as "pdf"
    # evidence: ev-a170df5298 routes/web.php:139
    Then the request is denied as unauthorized

  # evidence: ev-82e9ded492 routes/web.php:142
  @query:ExportChapterAsPlaintext @confidence:strong
  Scenario: Export the chapter as "plaintext"
    # evidence: ev-f0b87aa0f7 routes/web.php:142
    Given a signed-in user
    # evidence: ev-82e9ded492 routes/web.php:142
    And an existing chapter
    # evidence: ev-82e9ded492 routes/web.php:142
    When the user exports the chapter as "plaintext"
    # evidence: ev-1c65b83530 routes/web.php:142
    Then the chapter is returned

  # evidence: ev-82e9ded492 routes/web.php:142
  @query:ExportChapterAsPlaintext @confidence:strong
  Scenario: An unauthenticated user cannot export the chapter as "plaintext"
    # evidence: ev-f0b87aa0f7 routes/web.php:142
    Given a user who is not signed in
    # evidence: ev-82e9ded492 routes/web.php:142
    When the user exports the chapter as "plaintext"
    # evidence: ev-f0b87aa0f7 routes/web.php:142
    Then the request is denied as unauthorized

  # evidence: ev-0a387b8c34 routes/web.php:143
  @query:ExportChapterAsZip @confidence:strong
  Scenario: Export the chapter as "zip"
    # evidence: ev-4e6b99e90b routes/web.php:143
    Given a signed-in user
    # evidence: ev-0a387b8c34 routes/web.php:143
    And an existing chapter
    # evidence: ev-0a387b8c34 routes/web.php:143
    When the user exports the chapter as "zip"
    # evidence: ev-41cadc2ebf routes/web.php:143
    Then the chapter is returned

  # evidence: ev-0a387b8c34 routes/web.php:143
  @query:ExportChapterAsZip @confidence:strong
  Scenario: An unauthenticated user cannot export the chapter as "zip"
    # evidence: ev-4e6b99e90b routes/web.php:143
    Given a user who is not signed in
    # evidence: ev-0a387b8c34 routes/web.php:143
    When the user exports the chapter as "zip"
    # evidence: ev-4e6b99e90b routes/web.php:143
    Then the request is denied as unauthorized

  # evidence: ev-555e527739 routes/web.php:132
  @query:ShowMoveBookFormChapter @confidence:strong
  Scenario: Show the move book form chapter
    # evidence: ev-8743a778cd routes/web.php:132
    Given a signed-in user
    # evidence: ev-555e527739 routes/web.php:132
    And an existing move book form chapter
    # evidence: ev-555e527739 routes/web.php:132
    When the user shows the move book form chapter
    # evidence: ev-417a087edd routes/web.php:132
    Then the move book form chapter is returned

  # evidence: ev-555e527739 routes/web.php:132
  @query:ShowMoveBookFormChapter @confidence:strong
  Scenario: An unauthenticated user cannot show the move book form chapter
    # evidence: ev-8743a778cd routes/web.php:132
    Given a user who is not signed in
    # evidence: ev-555e527739 routes/web.php:132
    When the user shows the move book form chapter
    # evidence: ev-8743a778cd routes/web.php:132
    Then the request is denied as unauthorized

  # evidence: ev-091abcf125 routes/web.php:133
  @command:UpdateBookChapterMove @confidence:strong
  Scenario: Update the book chapter move
    # evidence: ev-e2185f4350 routes/web.php:133
    Given a signed-in user
    # evidence: ev-091abcf125 routes/web.php:133
    And an existing book chapter move
    # evidence: ev-091abcf125 routes/web.php:133
    When the user updates the book chapter move
    # evidence: ev-40e0c65ef1 routes/web.php:133
    Then the book chapter move is updated

  # evidence: ev-091abcf125 routes/web.php:133
  @command:UpdateBookChapterMove @confidence:strong
  Scenario: An unauthenticated user cannot update the book chapter move
    # evidence: ev-e2185f4350 routes/web.php:133
    Given a user who is not signed in
    # evidence: ev-091abcf125 routes/web.php:133
    When the user updates the book chapter move
    # evidence: ev-e2185f4350 routes/web.php:133
    Then the request is denied as unauthorized

  # evidence: ev-e1dd4cebe5 routes/web.php:79
  @command:CreateBookConvertToShelf @confidence:strong
  Scenario: Create the book convert to shelf
    # evidence: ev-057c01258a routes/web.php:79
    Given a signed-in user
    # evidence: ev-e1dd4cebe5 routes/web.php:79
    When the user creates the book convert to shelf
    # evidence: ev-71f2fb83e6 routes/web.php:79
    Then the book convert to shelf is created

  # evidence: ev-e1dd4cebe5 routes/web.php:79
  @command:CreateBookConvertToShelf @confidence:strong
  Scenario: An unauthenticated user cannot create the book convert to shelf
    # evidence: ev-057c01258a routes/web.php:79
    Given a user who is not signed in
    # evidence: ev-e1dd4cebe5 routes/web.php:79
    When the user creates the book convert to shelf
    # evidence: ev-057c01258a routes/web.php:79
    Then the request is denied as unauthorized

  # evidence: ev-be379d4447 routes/web.php:77
  @query:ShowCopyBookForm @confidence:strong
  Scenario: Show the copy book form
    # evidence: ev-5e14c47b4b routes/web.php:77
    Given a signed-in user
    # evidence: ev-be379d4447 routes/web.php:77
    And an existing copy book form
    # evidence: ev-be379d4447 routes/web.php:77
    When the user shows the copy book form
    # evidence: ev-f0b4255c68 routes/web.php:77
    Then the copy book form is returned

  # evidence: ev-be379d4447 routes/web.php:77
  @query:ShowCopyBookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the copy book form
    # evidence: ev-5e14c47b4b routes/web.php:77
    Given a user who is not signed in
    # evidence: ev-be379d4447 routes/web.php:77
    When the user shows the copy book form
    # evidence: ev-5e14c47b4b routes/web.php:77
    Then the request is denied as unauthorized

  # evidence: ev-759bb89956 routes/web.php:78
  @command:CopyBook @confidence:strong
  Scenario: Copy the book
    # evidence: ev-6218814008 routes/web.php:78
    Given a signed-in user
    # evidence: ev-759bb89956 routes/web.php:78
    And an existing book
    # evidence: ev-759bb89956 routes/web.php:78
    When the user copies the book
    # evidence: ev-0600078dd7 routes/web.php:78
    Then the book is copied

  # evidence: ev-759bb89956 routes/web.php:78
  @command:CopyBook @confidence:strong
  Scenario: An unauthenticated user cannot copy the book
    # evidence: ev-6218814008 routes/web.php:78
    Given a user who is not signed in
    # evidence: ev-759bb89956 routes/web.php:78
    When the user copies the book
    # evidence: ev-6218814008 routes/web.php:78
    Then the request is denied as unauthorized

  # evidence: ev-098d8a3c3c routes/web.php:128
  @query:ShowCreateBookFormBooksCreateChapter @confidence:strong
  Scenario: Show the create book form books create chapter
    # evidence: ev-89c6669b7e routes/web.php:128
    Given a signed-in user
    # evidence: ev-098d8a3c3c routes/web.php:128
    And an existing create book form books create chapter
    # evidence: ev-098d8a3c3c routes/web.php:128
    When the user shows the create book form books create chapter
    # evidence: ev-180b48d702 routes/web.php:128
    Then the create book form books create chapter is returned

  # evidence: ev-098d8a3c3c routes/web.php:128
  @query:ShowCreateBookFormBooksCreateChapter @confidence:strong
  Scenario: An unauthenticated user cannot show the create book form books create chapter
    # evidence: ev-89c6669b7e routes/web.php:128
    Given a user who is not signed in
    # evidence: ev-098d8a3c3c routes/web.php:128
    When the user shows the create book form books create chapter
    # evidence: ev-89c6669b7e routes/web.php:128
    Then the request is denied as unauthorized

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateBookCreateChapter @confidence:strong
  Scenario: Create the book create chapter
    # evidence: ev-fcc5ebd93b routes/web.php:129
    Given a signed-in user
    # evidence: ev-83a5e412ba routes/web.php:129
    When the user creates the book create chapter
    # evidence: ev-aa17256eba routes/web.php:129
    Then the book create chapter is created

  # evidence: ev-83a5e412ba routes/web.php:129
  @command:CreateBookCreateChapter @confidence:strong
  Scenario: An unauthenticated user cannot create the book create chapter
    # evidence: ev-fcc5ebd93b routes/web.php:129
    Given a user who is not signed in
    # evidence: ev-83a5e412ba routes/web.php:129
    When the user creates the book create chapter
    # evidence: ev-fcc5ebd93b routes/web.php:129
    Then the request is denied as unauthorized

  # evidence: ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario: Create the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91
    Given a signed-in user
    # evidence: ev-6bad3a28a9 routes/web.php:91
    When the user creates the as guest
    # evidence: ev-014a257a33 routes/web.php:91
    Then the as guest is created

  # evidence: ev-6bad3a28a9 routes/web.php:91
  @command:CreateAsGuest @confidence:strong
  Scenario: An unauthenticated user cannot create the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91
    Given a user who is not signed in
    # evidence: ev-6bad3a28a9 routes/web.php:91
    When the user creates the as guest
    # evidence: ev-8bc6f435e3 routes/web.php:91
    Then the request is denied as unauthorized

  # evidence: ev-8c20439fb8 routes/web.php:90
  @query:ShowCreateBookFormBooksCreatePage @confidence:strong
  Scenario: Show the create book form books create page
    # evidence: ev-30d93e9b86 routes/web.php:90
    Given a signed-in user
    # evidence: ev-8c20439fb8 routes/web.php:90
    And an existing create book form books create page
    # evidence: ev-8c20439fb8 routes/web.php:90
    When the user shows the create book form books create page
    # evidence: ev-0786b3ddda routes/web.php:90
    Then the create book form books create page is returned

  # evidence: ev-8c20439fb8 routes/web.php:90
  @query:ShowCreateBookFormBooksCreatePage @confidence:strong
  Scenario: An unauthenticated user cannot show the create book form books create page
    # evidence: ev-30d93e9b86 routes/web.php:90
    Given a user who is not signed in
    # evidence: ev-8c20439fb8 routes/web.php:90
    When the user shows the create book form books create page
    # evidence: ev-30d93e9b86 routes/web.php:90
    Then the request is denied as unauthorized

  # evidence: ev-685a400ee4 routes/web.php:112
  @command:DeleteDraft @confidence:strong
  Scenario: Delete the draft
    # evidence: ev-9cfae41b5b routes/web.php:112
    Given a signed-in user
    # evidence: ev-685a400ee4 routes/web.php:112
    And an existing draft
    # evidence: ev-685a400ee4 routes/web.php:112
    When the user deletes the draft
    # evidence: ev-187ec5d644 routes/web.php:112
    Then the draft is deleted

  # evidence: ev-685a400ee4 routes/web.php:112
  @command:DeleteDraft @confidence:strong
  Scenario: An unauthenticated user cannot delete the draft
    # evidence: ev-9cfae41b5b routes/web.php:112
    Given a user who is not signed in
    # evidence: ev-685a400ee4 routes/web.php:112
    When the user deletes the draft
    # evidence: ev-9cfae41b5b routes/web.php:112
    Then the request is denied as unauthorized

  # evidence: ev-49eaaf9a65 routes/web.php:92
  @query:ShowEditDraftForm @confidence:strong
  Scenario: Show the edit draft form
    # evidence: ev-14f8234953 routes/web.php:92
    Given a signed-in user
    # evidence: ev-49eaaf9a65 routes/web.php:92
    And an existing edit draft form
    # evidence: ev-49eaaf9a65 routes/web.php:92
    When the user shows the edit draft form
    # evidence: ev-480ea6ce6b routes/web.php:92
    Then the edit draft form is returned

  # evidence: ev-49eaaf9a65 routes/web.php:92
  @query:ShowEditDraftForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit draft form
    # evidence: ev-14f8234953 routes/web.php:92
    Given a user who is not signed in
    # evidence: ev-49eaaf9a65 routes/web.php:92
    When the user shows the edit draft form
    # evidence: ev-14f8234953 routes/web.php:92
    Then the request is denied as unauthorized

  # evidence: ev-5fc4182db0 routes/web.php:93
  @command:CreateBookDraft @confidence:strong
  Scenario: Create the book draft
    # evidence: ev-a6883ea076 routes/web.php:93
    Given a signed-in user
    # evidence: ev-5fc4182db0 routes/web.php:93
    When the user creates the book draft
    # evidence: ev-03f3b7730b routes/web.php:93
    Then the book draft is created

  # evidence: ev-5fc4182db0 routes/web.php:93
  @command:CreateBookDraft @confidence:strong
  Scenario: An unauthenticated user cannot create the book draft
    # evidence: ev-a6883ea076 routes/web.php:93
    Given a user who is not signed in
    # evidence: ev-5fc4182db0 routes/web.php:93
    When the user creates the book draft
    # evidence: ev-a6883ea076 routes/web.php:93
    Then the request is denied as unauthorized

  # evidence: ev-15940b5325 routes/web.php:106
  @query:ShowDeleteBookFormDraft @confidence:strong
  Scenario: Show the delete book form draft
    # evidence: ev-04912a86bb routes/web.php:106
    Given a signed-in user
    # evidence: ev-15940b5325 routes/web.php:106
    And an existing delete book form draft
    # evidence: ev-15940b5325 routes/web.php:106
    When the user shows the delete book form draft
    # evidence: ev-fb2c22d463 routes/web.php:106
    Then the delete book form draft is returned

  # evidence: ev-15940b5325 routes/web.php:106
  @query:ShowDeleteBookFormDraft @confidence:strong
  Scenario: An unauthenticated user cannot show the delete book form draft
    # evidence: ev-04912a86bb routes/web.php:106
    Given a user who is not signed in
    # evidence: ev-15940b5325 routes/web.php:106
    When the user shows the delete book form draft
    # evidence: ev-04912a86bb routes/web.php:106
    Then the request is denied as unauthorized

  # evidence: ev-6e808bafb0 routes/web.php:111
  @command:DeleteBookPage @confidence:strong
  Scenario: Delete the book page
    # evidence: ev-bf00d2e11d routes/web.php:111
    Given a signed-in user
    # evidence: ev-6e808bafb0 routes/web.php:111
    And an existing book page
    # evidence: ev-6e808bafb0 routes/web.php:111
    When the user deletes the book page
    # evidence: ev-78bdf8f1ed routes/web.php:111
    Then the book page is deleted

  # evidence: ev-6e808bafb0 routes/web.php:111
  @command:DeleteBookPage @confidence:strong
  Scenario: An unauthenticated user cannot delete the book page
    # evidence: ev-bf00d2e11d routes/web.php:111
    Given a user who is not signed in
    # evidence: ev-6e808bafb0 routes/web.php:111
    When the user deletes the book page
    # evidence: ev-bf00d2e11d routes/web.php:111
    Then the request is denied as unauthorized

  # evidence: ev-8ddffe3b65 routes/web.php:94
  @query:GetBookPage @confidence:strong
  Scenario: Retrieve the book page
    # evidence: ev-5363aef03e routes/web.php:94
    Given a signed-in user
    # evidence: ev-8ddffe3b65 routes/web.php:94
    And an existing book page
    # evidence: ev-8ddffe3b65 routes/web.php:94
    When the user retrieves the book page
    # evidence: ev-a862998330 routes/web.php:94
    Then the book page is returned

  # evidence: ev-8ddffe3b65 routes/web.php:94
  @query:GetBookPage @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the book page
    # evidence: ev-5363aef03e routes/web.php:94
    Given a user who is not signed in
    # evidence: ev-8ddffe3b65 routes/web.php:94
    When the user retrieves the book page
    # evidence: ev-5363aef03e routes/web.php:94
    Then the request is denied as unauthorized

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdateBookPage @confidence:strong
  Scenario: Update the book page
    # evidence: ev-deae6abb1d routes/web.php:110
    Given a signed-in user
    # evidence: ev-572135871d routes/web.php:110
    And an existing book page
    # evidence: ev-572135871d routes/web.php:110
    When the user updates the book page
    # evidence: ev-bb14cf6f21 routes/web.php:110
    Then the book page is updated

  # evidence: ev-572135871d routes/web.php:110
  @command:UpdateBookPage @confidence:strong
  Scenario: An unauthenticated user cannot update the book page
    # evidence: ev-deae6abb1d routes/web.php:110
    Given a user who is not signed in
    # evidence: ev-572135871d routes/web.php:110
    When the user updates the book page
    # evidence: ev-deae6abb1d routes/web.php:110
    Then the request is denied as unauthorized

  # evidence: ev-409a12910c routes/web.php:103
  @query:ShowCopyBookFormPage @confidence:strong
  Scenario: Show the copy book form page
    # evidence: ev-727efaeba8 routes/web.php:103
    Given a signed-in user
    # evidence: ev-409a12910c routes/web.php:103
    And an existing copy book form page
    # evidence: ev-409a12910c routes/web.php:103
    When the user shows the copy book form page
    # evidence: ev-672578b3b7 routes/web.php:103
    Then the copy book form page is returned

  # evidence: ev-409a12910c routes/web.php:103
  @query:ShowCopyBookFormPage @confidence:strong
  Scenario: An unauthenticated user cannot show the copy book form page
    # evidence: ev-727efaeba8 routes/web.php:103
    Given a user who is not signed in
    # evidence: ev-409a12910c routes/web.php:103
    When the user shows the copy book form page
    # evidence: ev-727efaeba8 routes/web.php:103
    Then the request is denied as unauthorized

  # evidence: ev-abb18f5a28 routes/web.php:104
  @command:CopyBookPage @confidence:strong
  Scenario: Copy the book page
    # evidence: ev-ca77164cdd routes/web.php:104
    Given a signed-in user
    # evidence: ev-abb18f5a28 routes/web.php:104
    And an existing book page
    # evidence: ev-abb18f5a28 routes/web.php:104
    When the user copies the book page
    # evidence: ev-bda5b85955 routes/web.php:104
    Then the book page is copied

  # evidence: ev-abb18f5a28 routes/web.php:104
  @command:CopyBookPage @confidence:strong
  Scenario: An unauthenticated user cannot copy the book page
    # evidence: ev-ca77164cdd routes/web.php:104
    Given a user who is not signed in
    # evidence: ev-abb18f5a28 routes/web.php:104
    When the user copies the book page
    # evidence: ev-ca77164cdd routes/web.php:104
    Then the request is denied as unauthorized

  # evidence: ev-c6c8049058 routes/web.php:105
  @query:ShowDeleteBookFormPage @confidence:strong
  Scenario: Show the delete book form page
    # evidence: ev-3ca775a2b7 routes/web.php:105
    Given a signed-in user
    # evidence: ev-c6c8049058 routes/web.php:105
    And an existing delete book form page
    # evidence: ev-c6c8049058 routes/web.php:105
    When the user shows the delete book form page
    # evidence: ev-29d9bc8a9a routes/web.php:105
    Then the delete book form page is returned

  # evidence: ev-c6c8049058 routes/web.php:105
  @query:ShowDeleteBookFormPage @confidence:strong
  Scenario: An unauthenticated user cannot show the delete book form page
    # evidence: ev-3ca775a2b7 routes/web.php:105
    Given a user who is not signed in
    # evidence: ev-c6c8049058 routes/web.php:105
    When the user shows the delete book form page
    # evidence: ev-3ca775a2b7 routes/web.php:105
    Then the request is denied as unauthorized

  # evidence: ev-14e2187ea1 routes/web.php:100
  @query:ShowEditBookFormPage @confidence:strong
  Scenario: Show the edit book form page
    # evidence: ev-c654093b31 routes/web.php:100
    Given a signed-in user
    # evidence: ev-14e2187ea1 routes/web.php:100
    And an existing edit book form page
    # evidence: ev-14e2187ea1 routes/web.php:100
    When the user shows the edit book form page
    # evidence: ev-fa0be47b30 routes/web.php:100
    Then the edit book form page is returned

  # evidence: ev-14e2187ea1 routes/web.php:100
  @query:ShowEditBookFormPage @confidence:strong
  Scenario: An unauthenticated user cannot show the edit book form page
    # evidence: ev-c654093b31 routes/web.php:100
    Given a user who is not signed in
    # evidence: ev-14e2187ea1 routes/web.php:100
    When the user shows the edit book form page
    # evidence: ev-c654093b31 routes/web.php:100
    Then the request is denied as unauthorized

  # evidence: ev-704353846d routes/web.php:96
  @query:ExportPageAsHtml @confidence:strong
  Scenario: Export the page as "html"
    # evidence: ev-2af71e7d57 routes/web.php:96
    Given a signed-in user
    # evidence: ev-704353846d routes/web.php:96
    And an existing page
    # evidence: ev-704353846d routes/web.php:96
    When the user exports the page as "html"
    # evidence: ev-16f46dc9f8 routes/web.php:96
    Then the page is returned

  # evidence: ev-704353846d routes/web.php:96
  @query:ExportPageAsHtml @confidence:strong
  Scenario: An unauthenticated user cannot export the page as "html"
    # evidence: ev-2af71e7d57 routes/web.php:96
    Given a user who is not signed in
    # evidence: ev-704353846d routes/web.php:96
    When the user exports the page as "html"
    # evidence: ev-2af71e7d57 routes/web.php:96
    Then the request is denied as unauthorized

  # evidence: ev-c462180aef routes/web.php:97
  @query:ExportPageAsMarkdown @confidence:strong
  Scenario: Export the page as "markdown"
    # evidence: ev-ef43b14d4d routes/web.php:97
    Given a signed-in user
    # evidence: ev-c462180aef routes/web.php:97
    And an existing page
    # evidence: ev-c462180aef routes/web.php:97
    When the user exports the page as "markdown"
    # evidence: ev-f84f9c35f2 routes/web.php:97
    Then the page is returned

  # evidence: ev-c462180aef routes/web.php:97
  @query:ExportPageAsMarkdown @confidence:strong
  Scenario: An unauthenticated user cannot export the page as "markdown"
    # evidence: ev-ef43b14d4d routes/web.php:97
    Given a user who is not signed in
    # evidence: ev-c462180aef routes/web.php:97
    When the user exports the page as "markdown"
    # evidence: ev-ef43b14d4d routes/web.php:97
    Then the request is denied as unauthorized

  # evidence: ev-c566e9409f routes/web.php:95
  @query:ExportPageAsPdf @confidence:strong
  Scenario: Export the page as "pdf"
    # evidence: ev-8140bfb8fc routes/web.php:95
    Given a signed-in user
    # evidence: ev-c566e9409f routes/web.php:95
    And an existing page
    # evidence: ev-c566e9409f routes/web.php:95
    When the user exports the page as "pdf"
    # evidence: ev-b84f4a2047 routes/web.php:95
    Then the page is returned

  # evidence: ev-c566e9409f routes/web.php:95
  @query:ExportPageAsPdf @confidence:strong
  Scenario: An unauthenticated user cannot export the page as "pdf"
    # evidence: ev-8140bfb8fc routes/web.php:95
    Given a user who is not signed in
    # evidence: ev-c566e9409f routes/web.php:95
    When the user exports the page as "pdf"
    # evidence: ev-8140bfb8fc routes/web.php:95
    Then the request is denied as unauthorized

  # evidence: ev-57252e51ac routes/web.php:98
  @query:ExportPageAsPlaintext @confidence:strong
  Scenario: Export the page as "plaintext"
    # evidence: ev-fffd3e3972 routes/web.php:98
    Given a signed-in user
    # evidence: ev-57252e51ac routes/web.php:98
    And an existing page
    # evidence: ev-57252e51ac routes/web.php:98
    When the user exports the page as "plaintext"
    # evidence: ev-b851bd4dde routes/web.php:98
    Then the page is returned

  # evidence: ev-57252e51ac routes/web.php:98
  @query:ExportPageAsPlaintext @confidence:strong
  Scenario: An unauthenticated user cannot export the page as "plaintext"
    # evidence: ev-fffd3e3972 routes/web.php:98
    Given a user who is not signed in
    # evidence: ev-57252e51ac routes/web.php:98
    When the user exports the page as "plaintext"
    # evidence: ev-fffd3e3972 routes/web.php:98
    Then the request is denied as unauthorized

  # evidence: ev-70bb71abc2 routes/web.php:99
  @query:ExportPageAsZip @confidence:strong
  Scenario: Export the page as "zip"
    # evidence: ev-d23603be7a routes/web.php:99
    Given a signed-in user
    # evidence: ev-70bb71abc2 routes/web.php:99
    And an existing page
    # evidence: ev-70bb71abc2 routes/web.php:99
    When the user exports the page as "zip"
    # evidence: ev-69d6e71653 routes/web.php:99
    Then the page is returned

  # evidence: ev-70bb71abc2 routes/web.php:99
  @query:ExportPageAsZip @confidence:strong
  Scenario: An unauthenticated user cannot export the page as "zip"
    # evidence: ev-d23603be7a routes/web.php:99
    Given a user who is not signed in
    # evidence: ev-70bb71abc2 routes/web.php:99
    When the user exports the page as "zip"
    # evidence: ev-d23603be7a routes/web.php:99
    Then the request is denied as unauthorized

  # evidence: ev-fc711c6ae6 routes/web.php:101
  @query:ShowMoveBookForm @confidence:strong
  Scenario: Show the move book form
    # evidence: ev-19603dcbbc routes/web.php:101
    Given a signed-in user
    # evidence: ev-fc711c6ae6 routes/web.php:101
    And an existing move book form
    # evidence: ev-fc711c6ae6 routes/web.php:101
    When the user shows the move book form
    # evidence: ev-f30db6d414 routes/web.php:101
    Then the move book form is returned

  # evidence: ev-fc711c6ae6 routes/web.php:101
  @query:ShowMoveBookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the move book form
    # evidence: ev-19603dcbbc routes/web.php:101
    Given a user who is not signed in
    # evidence: ev-fc711c6ae6 routes/web.php:101
    When the user shows the move book form
    # evidence: ev-19603dcbbc routes/web.php:101
    Then the request is denied as unauthorized

  # evidence: ev-7709b9c9d9 routes/web.php:102
  @command:UpdateBookPageMove @confidence:strong
  Scenario: Update the book page move
    # evidence: ev-4d5a9efa27 routes/web.php:102
    Given a signed-in user
    # evidence: ev-7709b9c9d9 routes/web.php:102
    And an existing book page move
    # evidence: ev-7709b9c9d9 routes/web.php:102
    When the user updates the book page move
    # evidence: ev-f004cefeee routes/web.php:102
    Then the book page move is updated

  # evidence: ev-7709b9c9d9 routes/web.php:102
  @command:UpdateBookPageMove @confidence:strong
  Scenario: An unauthenticated user cannot update the book page move
    # evidence: ev-4d5a9efa27 routes/web.php:102
    Given a user who is not signed in
    # evidence: ev-7709b9c9d9 routes/web.php:102
    When the user updates the book page move
    # evidence: ev-4d5a9efa27 routes/web.php:102
    Then the request is denied as unauthorized

  # evidence: ev-1a19d0f154 routes/web.php:117
  @query:GetNumber @confidence:strong
  Scenario: Retrieve the number
    # evidence: ev-ca2914fd56 routes/web.php:117
    Given a signed-in user
    # evidence: ev-1a19d0f154 routes/web.php:117
    And an existing number
    # evidence: ev-1a19d0f154 routes/web.php:117
    When the user retrieves the number
    # evidence: ev-22b9e058e0 routes/web.php:117
    Then the number is returned

  # evidence: ev-1a19d0f154 routes/web.php:117
  @query:GetNumber @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the number
    # evidence: ev-ca2914fd56 routes/web.php:117
    Given a user who is not signed in
    # evidence: ev-1a19d0f154 routes/web.php:117
    When the user retrieves the number
    # evidence: ev-ca2914fd56 routes/web.php:117
    Then the request is denied as unauthorized

  # evidence: ev-218a6e7d8e routes/web.php:120
  @command:DeleteBookPageRevisionDelete @confidence:strong
  Scenario: Delete the book page revision delete
    # evidence: ev-4db1bb13dd routes/web.php:120
    Given a signed-in user
    # evidence: ev-218a6e7d8e routes/web.php:120
    And an existing book page revision delete
    # evidence: ev-218a6e7d8e routes/web.php:120
    When the user deletes the book page revision delete
    # evidence: ev-4fb15234c6 routes/web.php:120
    Then the book page revision delete is deleted

  # evidence: ev-218a6e7d8e routes/web.php:120
  @command:DeleteBookPageRevisionDelete @confidence:strong
  Scenario: An unauthenticated user cannot delete the book page revision delete
    # evidence: ev-4db1bb13dd routes/web.php:120
    Given a user who is not signed in
    # evidence: ev-218a6e7d8e routes/web.php:120
    When the user deletes the book page revision delete
    # evidence: ev-4db1bb13dd routes/web.php:120
    Then the request is denied as unauthorized

  # evidence: ev-45d0e9a366 routes/web.php:119
  @command:RestoreBook @confidence:strong
  Scenario: Restore the book
    # evidence: ev-57e72726c6 routes/web.php:119
    Given a signed-in user
    # evidence: ev-45d0e9a366 routes/web.php:119
    And an existing book
    # evidence: ev-45d0e9a366 routes/web.php:119
    When the user restores the book
    # evidence: ev-8c705a3c85 routes/web.php:119
    Then the book is restored

  # evidence: ev-45d0e9a366 routes/web.php:119
  @command:RestoreBook @confidence:strong
  Scenario: An unauthenticated user cannot restore the book
    # evidence: ev-57e72726c6 routes/web.php:119
    Given a user who is not signed in
    # evidence: ev-45d0e9a366 routes/web.php:119
    When the user restores the book
    # evidence: ev-57e72726c6 routes/web.php:119
    Then the request is denied as unauthorized

  # evidence: ev-cccbff9ce9 routes/web.php:80
  @query:ListSortBooks @confidence:strong
  Scenario: List the sort books
    # evidence: ev-c37eda8f8f routes/web.php:80
    Given a signed-in user
    # evidence: ev-cccbff9ce9 routes/web.php:80
    And an existing sort book
    # evidence: ev-cccbff9ce9 routes/web.php:80
    When the user lists the sort books
    # evidence: ev-0403cbc0c4 routes/web.php:80
    Then the sort books are returned

  # evidence: ev-cccbff9ce9 routes/web.php:80
  @query:ListSortBooks @confidence:strong
  Scenario: An unauthenticated user cannot list the sort books
    # evidence: ev-c37eda8f8f routes/web.php:80
    Given a user who is not signed in
    # evidence: ev-cccbff9ce9 routes/web.php:80
    When the user lists the sort books
    # evidence: ev-c37eda8f8f routes/web.php:80
    Then the request is denied as unauthorized

  # evidence: ev-140ae44558 routes/web.php:81
  @command:UpdateBookSort @confidence:strong
  Scenario: Update the book sort
    # evidence: ev-d1efa6c6f9 routes/web.php:81
    Given a signed-in user
    # evidence: ev-140ae44558 routes/web.php:81
    And an existing book sort
    # evidence: ev-140ae44558 routes/web.php:81
    When the user updates the book sort
    # evidence: ev-5155b21d4a routes/web.php:81
    Then the book sort is updated

  # evidence: ev-140ae44558 routes/web.php:81
  @command:UpdateBookSort @confidence:strong
  Scenario: An unauthenticated user cannot update the book sort
    # evidence: ev-d1efa6c6f9 routes/web.php:81
    Given a user who is not signed in
    # evidence: ev-140ae44558 routes/web.php:81
    When the user updates the book sort
    # evidence: ev-d1efa6c6f9 routes/web.php:81
    Then the request is denied as unauthorized

  # evidence: ev-1b295ffb99 routes/web.php:76
  @query:ShowDeleteBookForm @confidence:strong
  Scenario: Show the delete book form
    # evidence: ev-cbb7e61632 routes/web.php:76
    Given a signed-in user
    # evidence: ev-1b295ffb99 routes/web.php:76
    And an existing delete book form
    # evidence: ev-1b295ffb99 routes/web.php:76
    When the user shows the delete book form
    # evidence: ev-8466d3dae1 routes/web.php:76
    Then the delete book form is returned

  # evidence: ev-1b295ffb99 routes/web.php:76
  @query:ShowDeleteBookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete book form
    # evidence: ev-cbb7e61632 routes/web.php:76
    Given a user who is not signed in
    # evidence: ev-1b295ffb99 routes/web.php:76
    When the user shows the delete book form
    # evidence: ev-cbb7e61632 routes/web.php:76
    Then the request is denied as unauthorized

  # evidence: ev-f3ec34b039 routes/web.php:69
  @query:ShowEditBookForm @confidence:strong
  Scenario: Show the edit book form
    # evidence: ev-789b4ad2b6 routes/web.php:69
    Given a signed-in user
    # evidence: ev-f3ec34b039 routes/web.php:69
    And an existing edit book form
    # evidence: ev-f3ec34b039 routes/web.php:69
    When the user shows the edit book form
    # evidence: ev-4b2193e097 routes/web.php:69
    Then the edit book form is returned

  # evidence: ev-f3ec34b039 routes/web.php:69
  @query:ShowEditBookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit book form
    # evidence: ev-789b4ad2b6 routes/web.php:69
    Given a user who is not signed in
    # evidence: ev-f3ec34b039 routes/web.php:69
    When the user shows the edit book form
    # evidence: ev-789b4ad2b6 routes/web.php:69
    Then the request is denied as unauthorized

  # evidence: ev-72b8b88520 routes/web.php:72
  @query:GetItem @confidence:strong
  Scenario: Retrieve the item
    # evidence: ev-d1364422df routes/web.php:72
    Given a signed-in user
    # evidence: ev-72b8b88520 routes/web.php:72
    And an existing item
    # evidence: ev-72b8b88520 routes/web.php:72
    When the user retrieves the item
    # evidence: ev-61caacc9e9 routes/web.php:72
    Then the item is returned

  # evidence: ev-72b8b88520 routes/web.php:72
  @query:GetItem @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the item
    # evidence: ev-d1364422df routes/web.php:72
    Given a user who is not signed in
    # evidence: ev-72b8b88520 routes/web.php:72
    When the user retrieves the item
    # evidence: ev-d1364422df routes/web.php:72
    Then the request is denied as unauthorized

  # evidence: ev-a15f715079 routes/web.php:64
  @query:ShowCreateBookForm @confidence:strong
  Scenario: Show a create book form
    # evidence: ev-85ca527616 routes/web.php:64
    Given a signed-in user
    # evidence: ev-a15f715079 routes/web.php:64
    When the user shows a create book form
    # evidence: ev-023a23c3ca routes/web.php:64
    Then the create book form is returned

  # evidence: ev-a15f715079 routes/web.php:64
  @query:ShowCreateBookForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create book form
    # evidence: ev-85ca527616 routes/web.php:64
    Given a user who is not signed in
    # evidence: ev-a15f715079 routes/web.php:64
    When the user shows a create book form
    # evidence: ev-85ca527616 routes/web.php:64
    Then the request is denied as unauthorized
