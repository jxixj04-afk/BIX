# مواصفات واجهة برمجة التطبيقات (API)

## نظرة عامة

هذه الوثيقة تصف واجهات برمجة التطبيقات (APIs) المستخدمة في تطبيق Bix.

## عنوان API الأساسي

```
https://api.bix.dev/api/v1
```

## المصادقة

جميع طلبات API تتطلب مصادقة باستخدام رمز JWT في رأس الطلب:

```
Authorization: Bearer {token}
```

## النقاط النهائية (Endpoints)

### المستخدمين

#### الحصول على المستخدم الحالي

```
GET /users/me
```

**الاستجابة**:

```json
{
  "id": "123456",
  "username": "user123",
  "displayName": "User Name",
  "bio": "This is my bio",
  "avatarUrl": "https://example.com/avatar.jpg",
  "followersCount": 100,
  "followingCount": 50,
  "videosCount": 20,
  "likesCount": 500,
  "createdAt": "2023-01-01T00:00:00Z"
}
```

#### الحصول على مستخدم بواسطة المعرف

```
GET /users/{id}
```

**الاستجابة**:

```json
{
  "id": "123456",
  "username": "user123",
  "displayName": "User Name",
  "bio": "This is my bio",
  "avatarUrl": "https://example.com/avatar.jpg",
  "followersCount": 100,
  "followingCount": 50,
  "videosCount": 20,
  "likesCount": 500,
  "createdAt": "2023-01-01T00:00:00Z",
  "isFollowing": false
}
```

### الفيديوهات

#### الحصول على تغذية الفيديو

```
GET /videos/feed
```

**المعلمات**:

- `page`: رقم الصفحة (افتراضي: 1)
- `limit`: عدد العناصر في الصفحة (افتراضي: 10)

**الاستجابة**:

```json
{
  "videos": [
    {
      "id": "video123",
      "description": "This is a video",
      "videoUrl": "https://example.com/video.mp4",
      "thumbnailUrl": "https://example.com/thumbnail.jpg",
      "user": {
        "id": "user123",
        "username": "username",
        "displayName": "User Name",
        "avatarUrl": "https://example.com/avatar.jpg"
      },
      "likesCount": 100,
      "commentsCount": 50,
      "sharesCount": 20,
      "isLiked": false,
      "createdAt": "2023-01-01T00:00:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 10,
    "totalItems": 100,
    "totalPages": 10
  }
}
```

## رموز الحالة

- `200 OK`: تم تنفيذ الطلب بنجاح
- `201 Created`: تم إنشاء المورد بنجاح
- `400 Bad Request`: طلب غير صالح
- `401 Unauthorized`: المصادقة مطلوبة
- `403 Forbidden`: ليس لديك صلاحية للوصول إلى المورد
- `404 Not Found`: المورد غير موجود
- `500 Internal Server Error`: حدث خطأ في الخادم

## التعامل مع الأخطاء

في حالة حدوث خطأ، سيتم إرجاع استجابة JSON بالتنسيق التالي:

```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "وصف الخطأ"
  }
}
```
