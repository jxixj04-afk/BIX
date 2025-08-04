# مخطط قاعدة بيانات Bix

## نظرة عامة

يستخدم تطبيق Bix مزيجاً من قواعد البيانات لتلبية احتياجات مختلفة:

1. **PostgreSQL**: للبيانات العلائقية (المستخدمين، العلاقات، البيانات الوصفية للفيديوهات)
2. **Cassandra/DynamoDB**: للبيانات غير العلائقية عالية الحجم (تفاعلات، أحداث، تغذية)
3. **Redis**: للتخزين المؤقت والجلسات والعدادات
4. **Elasticsearch**: للبحث (مستخدمين، هاشتاغات، محتوى)

## مخطط قاعدة البيانات العلائقية (PostgreSQL)

```mermaid
erDiagram
    USERS {
        uuid id PK
        string username
        string email
        string phone
        string password_hash
        string bio
        string avatar_url
        int followers_count
        int following_count
        int likes_count
        int videos_count
        jsonb privacy_settings
        timestamp created_at
        timestamp updated_at
    }
    
    VIDEOS {
        uuid id PK
        uuid user_id FK
        string description
        string[] hashtags
        uuid sound_id FK
        float duration
        int width
        int height
        string cover_url
        string video_url
        string storage_path
        enum status
        int views_count
        int likes_count
        int comments_count
        int shares_count
        boolean allow_comments
        boolean allow_duet
        timestamp created_at
        timestamp updated_at
    }
    
    FOLLOWS {
        uuid id PK
        uuid follower_id FK
        uuid followee_id FK
        timestamp created_at
    }
    
    SOUNDS {
        uuid id PK
        string name
        string artist
        float duration
        string audio_url
        string cover_url
        int uses_count
        timestamp created_at
        timestamp updated_at
    }
    
    HASHTAGS {
        uuid id PK
        string name
        int videos_count
        int views_count
        timestamp created_at
        timestamp updated_at
    }
    
    VIDEO_HASHTAGS {
        uuid id PK
        uuid video_id FK
        uuid hashtag_id FK
        timestamp created_at
    }
    
    USERS ||--o{ VIDEOS : "creates"
    USERS ||--o{ FOLLOWS : "follows as follower"
    USERS ||--o{ FOLLOWS : "followed by as followee"
    VIDEOS ||--o{ VIDEO_HASHTAGS : "has"
    HASHTAGS ||--o{ VIDEO_HASHTAGS : "used in"
    SOUNDS ||--o{ VIDEOS : "used in"
```

## تفاصيل الجداول

### جدول USERS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للمستخدم |
| username | VARCHAR(30) | اسم المستخدم (فريد) |
| email | VARCHAR(255) | البريد الإلكتروني (فريد) |
| phone | VARCHAR(20) | رقم الهاتف (اختياري) |
| password_hash | VARCHAR(255) | تجزئة كلمة المرور |
| bio | VARCHAR(150) | نبذة عن المستخدم |
| avatar_url | VARCHAR(255) | رابط الصورة الشخصية |
| followers_count | INTEGER | عدد المتابعين |
| following_count | INTEGER | عدد المتابَعين |
| likes_count | INTEGER | عدد اللايكات المستلمة |
| videos_count | INTEGER | عدد الفيديوهات المنشورة |
| privacy_settings | JSONB | إعدادات الخصوصية |
| created_at | TIMESTAMP | وقت إنشاء الحساب |
| updated_at | TIMESTAMP | وقت آخر تحديث |

### جدول VIDEOS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للفيديو |
| user_id | UUID | معرف المستخدم المنشئ |
| description | VARCHAR(2000) | وصف الفيديو |
| hashtags | VARCHAR[] | مصفوفة من الهاشتاغات |
| sound_id | UUID | معرف الصوت المستخدم |
| duration | FLOAT | مدة الفيديو بالثواني |
| width | INTEGER | عرض الفيديو بالبكسل |
| height | INTEGER | ارتفاع الفيديو بالبكسل |
| cover_url | VARCHAR(255) | رابط الصورة المصغرة |
| video_url | VARCHAR(255) | رابط الفيديو |
| storage_path | VARCHAR(255) | مسار التخزين الداخلي |
| status | ENUM | حالة الفيديو (processing, active, deleted) |
| views_count | INTEGER | عدد المشاهدات |
| likes_count | INTEGER | عدد اللايكات |
| comments_count | INTEGER | عدد التعليقات |
| shares_count | INTEGER | عدد المشاركات |
| allow_comments | BOOLEAN | السماح بالتعليقات |
| allow_duet | BOOLEAN | السماح بالـ duet |
| created_at | TIMESTAMP | وقت النشر |
| updated_at | TIMESTAMP | وقت آخر تحديث |

### جدول FOLLOWS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للعلاقة |
| follower_id | UUID | معرف المستخدم المتابِع |
| followee_id | UUID | معرف المستخدم المتابَع |
| created_at | TIMESTAMP | وقت إنشاء العلاقة |

### جدول SOUNDS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للصوت |
| name | VARCHAR(100) | اسم الصوت |
| artist | VARCHAR(100) | اسم الفنان |
| duration | FLOAT | مدة الصوت بالثواني |
| audio_url | VARCHAR(255) | رابط ملف الصوت |
| cover_url | VARCHAR(255) | رابط صورة الغلاف |
| uses_count | INTEGER | عدد مرات الاستخدام |
| created_at | TIMESTAMP | وقت الإضافة |
| updated_at | TIMESTAMP | وقت آخر تحديث |

### جدول HASHTAGS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للهاشتاغ |
| name | VARCHAR(100) | اسم الهاشتاغ (بدون #) |
| videos_count | INTEGER | عدد الفيديوهات |
| views_count | INTEGER | عدد المشاهدات |
| created_at | TIMESTAMP | وقت الإنشاء |
| updated_at | TIMESTAMP | وقت آخر تحديث |

### جدول VIDEO_HASHTAGS

| اسم العمود | النوع | الوصف |
|------------|------|-------|
| id | UUID | المعرف الفريد للعلاقة |
| video_id | UUID | معرف الفيديو |
| hashtag_id | UUID | معرف الهاشتاغ |
| created_at | TIMESTAMP | وقت الإنشاء |

## مخطط قاعدة البيانات غير العلائقية (Cassandra/DynamoDB)

### جدول INTERACTIONS

```
Table: interactions
Partition Key: video_id
Clustering Key: created_at (descending)
Columns:
  - id: uuid
  - user_id: uuid
  - video_id: uuid
  - type: enum (like, comment, share, view)
  - content: text (للتعليقات)
  - parent_id: uuid (للردود على التعليقات)
  - created_at: timestamp
  - updated_at: timestamp
```

### جدول USER_FEED

```
Table: user_feed
Partition Key: user_id
Clustering Key: created_at (descending)
Columns:
  - user_id: uuid
  - video_id: uuid
  - score: float
  - source: enum (following, recommendation, trending)
  - created_at: timestamp
```

### جدول USER_ACTIVITY

```
Table: user_activity
Partition Key: user_id
Clustering Key: created_at (descending)
Columns:
  - user_id: uuid
  - activity_type: enum (video_view, like, comment, share, follow)
  - target_id: uuid
  - duration: float (لمشاهدات الفيديو)
  - created_at: timestamp
```

## مخطط Redis

### مفاتيح التخزين المؤقت

| المفتاح | النوع | الوصف | TTL |
|---------|------|-------|-----|
| `user:{id}:profile` | Hash | معلومات ملف المستخدم | 1 ساعة |
| `user:{id}:feed` | List | قائمة فيديوهات التغذية | 15 دقيقة |
| `video:{id}:info` | Hash | معلومات الفيديو | 1 ساعة |
| `video:{id}:likes` | Set | مجموعة المستخدمين الذين أعجبوا بالفيديو | 1 ساعة |
| `video:{id}:views` | HyperLogLog | تقدير عدد المشاهدات الفريدة | 24 ساعة |
| `trending:videos` | Sorted Set | قائمة الفيديوهات الرائجة مع النقاط | 1 ساعة |
| `hashtag:{name}:videos` | Sorted Set | فيديوهات الهاشتاغ مرتبة حسب الشعبية | 1 ساعة |

### عدادات وإحصائيات

| المفتاح | النوع | الوصف |
|---------|------|-------|
| `counter:video:{id}:views` | String | عداد مشاهدات الفيديو |
| `counter:video:{id}:likes` | String | عداد لايكات الفيديو |
| `counter:video:{id}:comments` | String | عداد تعليقات الفيديو |
| `counter:user:{id}:followers` | String | عداد متابعي المستخدم |
| `stats:daily:active_users` | HyperLogLog | تقدير المستخدمين النشطين يومياً |
| `stats:daily:video_uploads` | String | عدد الفيديوهات المرفوعة يومياً |

### جلسات وتوكنات

| المفتاح | النوع | الوصف | TTL |
|---------|------|-------|-----|
| `session:{token}` | Hash | معلومات جلسة المستخدم | 30 يوم |
| `user:{id}:tokens` | Set | مجموعة توكنات المستخدم النشطة | - |
| `rate_limit:{ip}:{endpoint}` | String | عداد لتقييد معدل الطلبات | 1 دقيقة |

## مخطط Elasticsearch

### فهرس USERS_INDEX

```json
{
  "mappings": {
    "properties": {
      "id": { "type": "keyword" },
      "username": { "type": "text", "fields": { "keyword": { "type": "keyword" } } },
      "bio": { "type": "text" },
      "followers_count": { "type": "integer" },
      "videos_count": { "type": "integer" },
      "created_at": { "type": "date" }
    }
  }
}
```

### فهرس VIDEOS_INDEX

```json
{
  "mappings": {
    "properties": {
      "id": { "type": "keyword" },
      "user_id": { "type": "keyword" },
      "description": { "type": "text" },
      "hashtags": { "type": "keyword" },
      "sound_id": { "type": "keyword" },
      "duration": { "type": "float" },
      "views_count": { "type": "integer" },
      "likes_count": { "type": "integer" },
      "comments_count": { "type": "integer" },
      "created_at": { "type": "date" }
    }
  }
}
```

### فهرس HASHTAGS_INDEX

```json
{
  "mappings": {
    "properties": {
      "id": { "type": "keyword" },
      "name": { "type": "text", "fields": { "keyword": { "type": "keyword" } } },
      "videos_count": { "type": "integer" },
      "views_count": { "type": "integer" },
      "created_at": { "type": "date" }
    }
  }
}
```

## استراتيجيات التحسين

### فهارس قاعدة البيانات العلائقية

| الجدول | العمود | نوع الفهرس | الغرض |
|--------|--------|------------|-------|
| USERS | username | UNIQUE | بحث سريع عن المستخدمين بالاسم |
| USERS | email | UNIQUE | بحث سريع عن المستخدمين بالبريد |
| VIDEOS | user_id | BTREE | بحث سريع عن فيديوهات المستخدم |
| VIDEOS | created_at | BTREE | ترتيب الفيديوهات حسب الوقت |
| FOLLOWS | follower_id | BTREE | بحث سريع عن متابَعي المستخدم |
| FOLLOWS | followee_id | BTREE | بحث سريع عن متابعي المستخدم |
| FOLLOWS | (follower_id, followee_id) | UNIQUE | منع تكرار العلاقة |
| HASHTAGS | name | UNIQUE | بحث سريع عن الهاشتاغات بالاسم |
| VIDEO_HASHTAGS | (video_id, hashtag_id) | UNIQUE | منع تكرار العلاقة |

### تقسيم البيانات (Sharding)

- **تقسيم حسب المستخدم**: تقسيم بيانات المستخدمين والفيديوهات حسب معرف المستخدم
- **تقسيم حسب المنطقة**: تقسيم البيانات حسب المنطقة الجغرافية للمستخدمين
- **تقسيم زمني**: تقسيم التفاعلات والأحداث حسب الفترة الزمنية

### استراتيجيات التخزين المؤقت

- **تخزين مؤقت للنتائج**: تخزين نتائج الاستعلامات المتكررة
- **تخزين مؤقت للمستخدمين**: تخزين معلومات المستخدمين المتكررة الوصول
- **تخزين مؤقت للتغذية**: تخزين نتائج التغذية لفترة قصيرة
- **تخزين مؤقت للعدادات**: تجميع تحديثات العدادات وتطبيقها دورياً

## استراتيجية النسخ الاحتياطي

- **نسخ احتياطي كامل**: مرة أسبوعياً
- **نسخ احتياطي تزايدي**: مرة يومياً
- **نسخ احتياطي للسجلات**: مستمر (WAL)
- **استعادة نقطة زمنية**: القدرة على استعادة البيانات إلى نقطة زمنية محددة

## استراتيجية الترحيل (Migration)

- استخدام أدوات ترحيل مثل Flyway أو Liquibase
- ترحيل تدريجي للبيانات
- اختبار الترحيل في بيئة اختبار قبل التطبيق
- خطة للرجوع في حالة فشل الترحيل