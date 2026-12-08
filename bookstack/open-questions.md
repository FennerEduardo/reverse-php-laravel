# Open questions: bookstack

What `ghk reverse propose` could not answer from the code. Each one names the evidence it comes from (ids in `ghk reverse explain`).

- **POST /api/attachments**: CreateAttachment stores the uploaded file (app/Uploads/Controllers/AttachmentApiController.php:58). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **POST /attachments/upload**: UploadAttachment stores the uploaded file (app/Uploads/Controllers/AttachmentController.php:49). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **POST /attachments/upload/{id}**: UploadUpdate stores the uploaded file (app/Uploads/Controllers/AttachmentController.php:77). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **POST /import**: UploadImport stores the uploaded file (app/Exports/Controllers/ImportController.php:48). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **POST /api/imports**: CreateImport stores the uploaded file (app/Exports/Controllers/ImportApiController.php:52). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **PUT /api/attachments/{id}**: UpdateAttachment stores the uploaded file (app/Uploads/Controllers/AttachmentApiController.php:150). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **PUT /images/{id}/file**: UpdateFile stores the uploaded file (app/Uploads/Controllers/ImageController.php:76). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **PUT /my-account/profile**: UpdateProfile stores the uploaded profile_image file (app/Users/Controllers/UserAccountController.php:71). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
- **PUT /settings/users/{id}**: UpdateUserSettings stores the uploaded profile_image file (app/Users/Controllers/UserController.php:165). Where are the files kept now, and which sizes and types are accepted? The generated service takes JSON only.
