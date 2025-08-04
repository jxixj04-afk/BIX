# مواصفات واجهة برمجة التطبيقات (API) لتطبيق Bix

## نظرة عامة

توفر واجهة برمجة التطبيقات (API) لتطبيق Bix مجموعة من النقاط النهائية (Endpoints) التي تتيح للتطبيقات العميلة التفاعل مع خدمات الخلفية. تم تصميم واجهة API باستخدام مبادئ REST وتستخدم تنسيق JSON لتبادل البيانات.

## معلومات أساسية

- **عنوان القاعدة**: `https://api.bix.dev/api/v1`
- **بروتوكول**: HTTPS
- **تنسيق البيانات**: JSON
- **المصادقة**: Bearer Token (JWT)
- **ترميز**: UTF-8

## المصادقة والتفويض

### الحصول على رمز الوصول (Access Token)

```
POST /auth/login
```

**طلب**:
```json
{
  "username_or_email": "user@example.com",
  "password": "password123"
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expires_at": "2025-09-04T15:35:00Z",
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "user123",
      "avatar_url": "https://cdn.bix.dev/avatars/user123.jpg"
    }
  }
}
```

### تسجيل مستخدم جديد

```
POST /auth/register
```

**طلب**:
```json
{
  "username": "newuser",
  "email": "newuser@example.com",
  "password": "password123",
  "phone": "+1234567890"
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expires_at": "2025-09-04T15:35:00Z",
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "newuser",
      "avatar_url": null
    }
  }
}
```

### تجديد رمز الوصول

```
POST /auth/refresh
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expires_at": "2025-09-04T15:35:00Z"
  }
}
```

### تسجيل الخروج

```
POST /auth/logout
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "message": "تم تسجيل الخروج بنجاح"
}
```

## إدارة المستخدمين

### الحصول على معلومات المستخدم

```
GET /users/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "user123",
      "bio": "مرحباً بكم في حسابي!",
      "avatar_url": "https://cdn.bix.dev/avatars/user123.jpg",
      "followers_count": 1250,
      "following_count": 350,
      "likes_count": 8500,
      "videos_count": 45,
      "is_following": false,
      "created_at": "2025-01-15T10:30:00Z"
    }
  }
}
```

### تحديث معلومات المستخدم

```
PUT /users/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: multipart/form-data
```

**طلب**:
```
bio: مرحباً بكم في حسابي المحدث!
avatar: [ملف الصورة]
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "user": {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "user123",
      "bio": "مرحباً بكم في حسابي المحدث!",
      "avatar_url": "https://cdn.bix.dev/avatars/user123_updated.jpg",
      "followers_count": 1250,
      "following_count": 350,
      "likes_count": 8500,
      "videos_count": 45,
      "created_at": "2025-01-15T10:30:00Z",
      "updated_at": "2025-08-04T15:35:00Z"
    }
  }
}
```

### متابعة مستخدم

```
POST /users/{id}/follow
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_following": true
  }
}
```

### إلغاء متابعة مستخدم

```
DELETE /users/{id}/follow
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_following": false
  }
}
```

### الحصول على قائمة المتابعين

```
GET /users/{id}/followers
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "users": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440001",
        "username": "follower1",
        "avatar_url": "https://cdn.bix.dev/avatars/follower1.jpg",
        "is_following": true
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440002",
        "username": "follower2",
        "avatar_url": "https://cdn.bix.dev/avatars/follower2.jpg",
        "is_following": false
      }
    ],
    "next_cursor": "cursor_token",
    "total": 1250
  }
}
```

### الحصول على قائمة المتابَعين

```
GET /users/{id}/following
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "users": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440003",
        "username": "following1",
        "avatar_url": "https://cdn.bix.dev/avatars/following1.jpg",
        "is_following": true
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440004",
        "username": "following2",
        "avatar_url": "https://cdn.bix.dev/avatars/following2.jpg",
        "is_following": true
      }
    ],
    "next_cursor": "cursor_token",
    "total": 350
  }
}
```

## إدارة الفيديوهات

### رفع فيديو جديد

```
POST /videos
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
Content-Type: multipart/form-data
```

**طلب**:
```
video: [ملف الفيديو]
description: وصف الفيديو
hashtags: tag1,tag2,tag3
sound_id: 550e8400-e29b-41d4-a716-446655440010 (اختياري)
privacy: public (public, followers, private)
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "video": {
      "id": "550e8400-e29b-41d4-a716-446655440020",
      "user_id": "550e8400-e29b-41d4-a716-446655440000",
      "description": "وصف الفيديو",
      "hashtags": ["tag1", "tag2", "tag3"],
      "sound_id": "550e8400-e29b-41d4-a716-446655440010",
      "cover_url": "https://cdn.bix.dev/covers/video_id.jpg",
      "video_url": "https://cdn.bix.dev/videos/video_id.mp4",
      "status": "processing",
      "created_at": "2025-08-04T15:35:00Z"
    }
  }
}
```

### الحصول على معلومات الفيديو

```
GET /videos/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "video": {
      "id": "550e8400-e29b-41d4-a716-446655440020",
      "user": {
        "id": "550e8400-e29b-41d4-a716-446655440000",
        "username": "user123",
        "avatar_url": "https://cdn.bix.dev/avatars/user123.jpg",
        "is_following": false
      },
      "description": "وصف الفيديو",
      "hashtags": ["tag1", "tag2", "tag3"],
      "sound": {
        "id": "550e8400-e29b-41d4-a716-446655440010",
        "name": "اسم الصوت",
        "artist": "اسم الفنان"
      },
      "duration": 15.5,
      "width": 1080,
      "height": 1920,
      "cover_url": "https://cdn.bix.dev/covers/video_id.jpg",
      "video_url": "https://cdn.bix.dev/videos/video_id.mp4",
      "views_count": 1500,
      "likes_count": 350,
      "comments_count": 45,
      "shares_count": 20,
      "is_liked": false,
      "created_at": "2025-08-04T15:35:00Z"
    }
  }
}
```

### تحديث معلومات الفيديو

```
PUT /videos/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**طلب**:
```json
{
  "description": "وصف الفيديو المحدث",
  "hashtags": ["tag1", "tag2", "tag3", "tag4"],
  "privacy": "followers",
  "allow_comments": true,
  "allow_duet": false
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "video": {
      "id": "550e8400-e29b-41d4-a716-446655440020",
      "description": "وصف الفيديو المحدث",
      "hashtags": ["tag1", "tag2", "tag3", "tag4"],
      "privacy": "followers",
      "allow_comments": true,
      "allow_duet": false,
      "updated_at": "2025-08-04T15:40:00Z"
    }
  }
}
```

### حذف فيديو

```
DELETE /videos/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "message": "تم حذف الفيديو بنجاح"
}
```

### الحصول على فيديوهات المستخدم

```
GET /users/{id}/videos
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440020",
        "description": "وصف الفيديو",
        "cover_url": "https://cdn.bix.dev/covers/video_id.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id.mp4",
        "views_count": 1500,
        "likes_count": 350,
        "comments_count": 45,
        "created_at": "2025-08-04T15:35:00Z"
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440021",
        "description": "وصف الفيديو الثاني",
        "cover_url": "https://cdn.bix.dev/covers/video_id2.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id2.mp4",
        "views_count": 2500,
        "likes_count": 550,
        "comments_count": 75,
        "created_at": "2025-08-03T12:30:00Z"
      }
    ],
    "next_cursor": "cursor_token",
    "total": 45
  }
}
```

## التغذية (Feed)

### الحصول على التغذية الرئيسية (For You)

```
GET /feed
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 10)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440030",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440005",
          "username": "creator1",
          "avatar_url": "https://cdn.bix.dev/avatars/creator1.jpg",
          "is_following": true
        },
        "description": "وصف الفيديو",
        "hashtags": ["trend1", "viral"],
        "sound": {
          "id": "550e8400-e29b-41d4-a716-446655440011",
          "name": "اسم الصوت",
          "artist": "اسم الفنان"
        },
        "cover_url": "https://cdn.bix.dev/covers/video_id3.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id3.mp4",
        "views_count": 25000,
        "likes_count": 5500,
        "comments_count": 750,
        "shares_count": 200,
        "is_liked": false,
        "created_at": "2025-08-02T10:15:00Z"
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440031",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440006",
          "username": "creator2",
          "avatar_url": "https://cdn.bix.dev/avatars/creator2.jpg",
          "is_following": false
        },
        "description": "وصف الفيديو الثاني",
        "hashtags": ["funny", "comedy"],
        "sound": {
          "id": "550e8400-e29b-41d4-a716-446655440012",
          "name": "اسم الصوت الثاني",
          "artist": "اسم الفنان الثاني"
        },
        "cover_url": "https://cdn.bix.dev/covers/video_id4.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id4.mp4",
        "views_count": 35000,
        "likes_count": 7500,
        "comments_count": 950,
        "shares_count": 300,
        "is_liked": true,
        "created_at": "2025-08-01T09:45:00Z"
      }
    ],
    "next_cursor": "cursor_token"
  }
}
```

### الحصول على تغذية المتابَعين (Following)

```
GET /feed/following
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 10)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440032",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440005",
          "username": "creator1",
          "avatar_url": "https://cdn.bix.dev/avatars/creator1.jpg",
          "is_following": true
        },
        "description": "وصف الفيديو",
        "hashtags": ["trend1", "viral"],
        "sound": {
          "id": "550e8400-e29b-41d4-a716-446655440011",
          "name": "اسم الصوت",
          "artist": "اسم الفنان"
        },
        "cover_url": "https://cdn.bix.dev/covers/video_id5.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id5.mp4",
        "views_count": 15000,
        "likes_count": 3500,
        "comments_count": 450,
        "shares_count": 100,
        "is_liked": true,
        "created_at": "2025-08-03T14:20:00Z"
      }
    ],
    "next_cursor": "cursor_token"
  }
}
```

### الحصول على الفيديوهات الرائجة (Trending)

```
GET /feed/trending
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 10)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440033",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440007",
          "username": "trending_creator1",
          "avatar_url": "https://cdn.bix.dev/avatars/trending_creator1.jpg",
          "is_following": false
        },
        "description": "وصف الفيديو الرائج",
        "hashtags": ["trend1", "viral", "challenge"],
        "sound": {
          "id": "550e8400-e29b-41d4-a716-446655440013",
          "name": "اسم الصوت الرائج",
          "artist": "اسم الفنان الرائج"
        },
        "cover_url": "https://cdn.bix.dev/covers/video_id6.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id6.mp4",
        "views_count": 1500000,
        "likes_count": 350000,
        "comments_count": 45000,
        "shares_count": 20000,
        "is_liked": false,
        "created_at": "2025-08-01T08:30:00Z"
      }
    ],
    "next_cursor": "cursor_token"
  }
}
```

## التفاعلات

### إضافة لايك للفيديو

```
POST /videos/{id}/like
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_liked": true,
    "likes_count": 351
  }
}
```

### إزالة لايك من الفيديو

```
DELETE /videos/{id}/like
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_liked": false,
    "likes_count": 350
  }
}
```

### الحصول على تعليقات الفيديو

```
GET /videos/{id}/comments
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "comments": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440040",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440008",
          "username": "commenter1",
          "avatar_url": "https://cdn.bix.dev/avatars/commenter1.jpg"
        },
        "content": "تعليق رائع!",
        "likes_count": 25,
        "is_liked": false,
        "replies_count": 3,
        "created_at": "2025-08-04T12:30:00Z"
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440041",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440009",
          "username": "commenter2",
          "avatar_url": "https://cdn.bix.dev/avatars/commenter2.jpg"
        },
        "content": "أحببت هذا الفيديو!",
        "likes_count": 15,
        "is_liked": true,
        "replies_count": 1,
        "created_at": "2025-08-04T11:45:00Z"
      }
    ],
    "next_cursor": "cursor_token",
    "total": 45
  }
}
```

### إضافة تعليق على الفيديو

```
POST /videos/{id}/comments
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**طلب**:
```json
{
  "content": "تعليق جديد",
  "parent_id": null
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "comment": {
      "id": "550e8400-e29b-41d4-a716-446655440042",
      "user": {
        "id": "550e8400-e29b-41d4-a716-446655440000",
        "username": "user123",
        "avatar_url": "https://cdn.bix.dev/avatars/user123.jpg"
      },
      "content": "تعليق جديد",
      "likes_count": 0,
      "is_liked": false,
      "replies_count": 0,
      "created_at": "2025-08-04T15:45:00Z"
    }
  }
}
```

### الحصول على ردود التعليق

```
GET /comments/{id}/replies
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "replies": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440043",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440010",
          "username": "replier1",
          "avatar_url": "https://cdn.bix.dev/avatars/replier1.jpg"
        },
        "content": "رد على التعليق",
        "likes_count": 5,
        "is_liked": false,
        "created_at": "2025-08-04T13:15:00Z"
      }
    ],
    "next_cursor": "cursor_token",
    "total": 3
  }
}
```

### إضافة لايك للتعليق

```
POST /comments/{id}/like
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_liked": true,
    "likes_count": 26
  }
}
```

### إزالة لايك من التعليق

```
DELETE /comments/{id}/like
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "is_liked": false,
    "likes_count": 25
  }
}
```

### مشاركة الفيديو

```
POST /videos/{id}/share
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**طلب**:
```json
{
  "platform": "whatsapp"
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "share_url": "https://bix.app/v/550e8400-e29b-41d4-a716-446655440020",
    "shares_count": 21
  }
}
```

## البحث

### بحث عام

```
GET /search
```

**معلمات الاستعلام**:
```
q: string (مطلوب)
type: string (اختياري، الافتراضي "all", القيم المحتملة: "all", "users", "videos", "hashtags", "sounds")
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "users": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440011",
        "username": "search_result1",
        "avatar_url": "https://cdn.bix.dev/avatars/search_result1.jpg",
        "followers_count": 5000,
        "is_following": false
      }
    ],
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440050",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440012",
          "username": "video_creator",
          "avatar_url": "https://cdn.bix.dev/avatars/video_creator.jpg"
        },
        "description": "وصف الفيديو المطابق للبحث",
        "cover_url": "https://cdn.bix.dev/covers/video_id7.jpg",
        "views_count": 50000,
        "likes_count": 8000
      }
    ],
    "hashtags": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440060",
        "name": "search_hashtag",
        "videos_count": 15000,
        "views_count": 2500000
      }
    ],
    "sounds": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440070",
        "name": "اسم الصوت المطابق للبحث",
        "artist": "اسم الفنان",
        "uses_count": 8500
      }
    ],
    "next_cursor": "cursor_token"
  }
}
```

### بحث عن مستخدمين

```
GET /search/users
```

**معلمات الاستعلام**:
```
q: string (مطلوب)
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "users": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440011",
        "username": "search_result1",
        "avatar_url": "https://cdn.bix.dev/avatars/search_result1.jpg",
        "bio": "نبذة عن المستخدم",
        "followers_count": 5000,
        "videos_count": 120,
        "is_following": false
      }
    ],
    "next_cursor": "cursor_token",
    "total": 150
  }
}
```

### بحث عن هاشتاغات

```
GET /search/hashtags
```

**معلمات الاستعلام**:
```
q: string (مطلوب)
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "hashtags": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440060",
        "name": "search_hashtag",
        "videos_count": 15000,
        "views_count": 2500000
      }
    ],
    "next_cursor": "cursor_token",
    "total": 25
  }
}
```

## الأصوات

### الحصول على الأصوات الرائجة

```
GET /sounds/trending
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "sounds": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440070",
        "name": "اسم الصوت الرائج",
        "artist": "اسم الفنان",
        "duration": 30.5,
        "audio_url": "https://cdn.bix.dev/sounds/sound_id.mp3",
        "cover_url": "https://cdn.bix.dev/sounds/covers/sound_id.jpg",
        "uses_count": 8500,
        "created_at": "2025-07-15T10:30:00Z"
      }
    ],
    "next_cursor": "cursor_token"
  }
}
```

### الحصول على معلومات الصوت

```
GET /sounds/{id}
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "sound": {
      "id": "550e8400-e29b-41d4-a716-446655440070",
      "name": "اسم الصوت",
      "artist": "اسم الفنان",
      "duration": 30.5,
      "audio_url": "https://cdn.bix.dev/sounds/sound_id.mp3",
      "cover_url": "https://cdn.bix.dev/sounds/covers/sound_id.jpg",
      "uses_count": 8500,
      "created_at": "2025-07-15T10:30:00Z"
    }
  }
}
```

### الحصول على فيديوهات باستخدام صوت معين

```
GET /sounds/{id}/videos
```

**معلمات الاستعلام**:
```
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "videos": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440080",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440013",
          "username": "sound_user1",
          "avatar_url": "https://cdn.bix.dev/avatars/sound_user1.jpg",
          "is_following": false
        },
        "description": "وصف الفيديو باستخدام الصوت",
        "cover_url": "https://cdn.bix.dev/covers/video_id8.jpg",
        "video_url": "https://cdn.bix.dev/videos/video_id8.mp4",
        "views_count": 35000,
        "likes_count": 7500,
        "created_at": "2025-08-01T09:45:00Z"
      }
    ],
    "next_cursor": "cursor_token",
    "total": 8500
  }
}
```

## الإشعارات

### الحصول على الإشعارات

```
GET /notifications
```

**معلمات الاستعلام**:
```
type: string (اختياري، القيم المحتملة: "all", "likes", "comments", "follows", "mentions")
cursor: string (اختياري)
limit: integer (اختياري، الافتراضي 20)
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "notifications": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440090",
        "type": "like",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440014",
          "username": "liker1",
          "avatar_url": "https://cdn.bix.dev/avatars/liker1.jpg"
        },
        "video": {
          "id": "550e8400-e29b-41d4-a716-446655440020",
          "cover_url": "https://cdn.bix.dev/covers/video_id.jpg"
        },
        "created_at": "2025-08-04T14:30:00Z",
        "is_read": false
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440091",
        "type": "follow",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440015",
          "username": "follower3",
          "avatar_url": "https://cdn.bix.dev/avatars/follower3.jpg"
        },
        "created_at": "2025-08-04T13:45:00Z",
        "is_read": true
      },
      {
        "id": "550e8400-e29b-41d4-a716-446655440092",
        "type": "comment",
        "user": {
          "id": "550e8400-e29b-41d4-a716-446655440016",
          "username": "commenter3",
          "avatar_url": "https://cdn.bix.dev/avatars/commenter3.jpg"
        },
        "video": {
          "id": "550e8400-e29b-41d4-a716-446655440021",
          "cover_url": "https://cdn.bix.dev/covers/video_id2.jpg"
        },
        "comment": {
          "id": "550e8400-e29b-41d4-a716-446655440044",
          "content": "تعليق رائع!"
        },
        "created_at": "2025-08-04T12:15:00Z",
        "is_read": false
      }
    ],
    "unread_count": 2,
    "next_cursor": "cursor_token"
  }
}
```

### تحديث حالة الإشعارات كمقروءة

```
PUT /notifications/read
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**طلب**:
```json
{
  "notification_ids": ["550e8400-e29b-41d4-a716-446655440090", "550e8400-e29b-41d4-a716-446655440092"],
  "all": false
}
```

**استجابة**:
```json
{
  "status": "success",
  "data": {
    "unread_count": 0
  }
}
```

## المراقبة

### الإبلاغ عن محتوى

```
POST /moderation/report
```

**رأس الطلب**:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

**طلب**:
```json
{
  "target_type": "video",
  "target_id": "550e8400-e29b-41d4-a716-446655440020",
  "reason": "inappropriate",
  "details": "محتوى غير مناسب"
}
```

**استجابة**:
```json
{
  "status": "success",
  "message": "تم استلام البلاغ بنجاح"
}
```

## رموز الخطأ

| الرمز | الوصف |
|-------|-------|
| 400 | طلب غير صالح |
| 401 | غير مصرح |
| 403 | محظور |
| 404 | غير موجود |
| 422 | خطأ في المعالجة |
| 429 | طلبات كثيرة جداً |
| 500 | خطأ في الخادم |

## أمثلة على استجابات الخطأ

### خطأ المصادقة (401)

```json
{
  "status": "error",
  "code": 401,
  "message": "غير مصرح"
}
```

### خطأ في المعالجة (422)

```json
{
  "status": "error",
  "code": 422,
  "message": "خطأ في المعالجة",
  "errors": {
    "username": ["اسم المستخدم مطلوب", "يجب أن يكون اسم المستخدم فريداً"],
    "email": ["البريد الإلكتروني غير صالح"]
  }
}
```

### خطأ في الخادم (500)

```json
{
  "status": "error",
  "code": 500,
  "message": "حدث خطأ في الخادم"
}
```