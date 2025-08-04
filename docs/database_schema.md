# مخطط قاعدة البيانات

## نظرة عامة

هذه الوثيقة تصف مخطط قاعدة البيانات المستخدم في تطبيق Bix.

## قواعد البيانات المستخدمة

- **PostgreSQL**: للبيانات العلائقية
- **Cassandra/DynamoDB**: للبيانات غير العلائقية عالية الحجم
- **Redis**: للتخزين المؤقت والجلسات
- **Elasticsearch**: للبحث

## مخطط PostgreSQL

### جدول المستخدمين (users)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للمستخدم (المفتاح الأساسي) |
| username | VARCHAR(30) | اسم المستخدم (فريد) |
| email | VARCHAR(255) | البريد الإلكتروني (فريد) |
| phone | VARCHAR(20) | رقم الهاتف (فريد، اختياري) |
| password_hash | VARCHAR(255) | تجزئة كلمة المرور |
| display_name | VARCHAR(50) | الاسم المعروض |
| bio | VARCHAR(150) | النبذة الشخصية |
| avatar_url | VARCHAR(255) | رابط الصورة الشخصية |
| is_verified | BOOLEAN | حالة التحقق |
| is_private | BOOLEAN | حالة الخصوصية |
| followers_count | INTEGER | عدد المتابعين |
| following_count | INTEGER | عدد المتابَعين |
| videos_count | INTEGER | عدد الفيديوهات |
| likes_count | INTEGER | عدد الإعجابات |
| created_at | TIMESTAMP | تاريخ الإنشاء |
| updated_at | TIMESTAMP | تاريخ التحديث |

### جدول الفيديوهات (videos)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للفيديو (المفتاح الأساسي) |
| user_id | UUID | معرف المستخدم (مفتاح خارجي) |
| description | VARCHAR(500) | وصف الفيديو |
| video_url | VARCHAR(255) | رابط الفيديو |
| thumbnail_url | VARCHAR(255) | رابط الصورة المصغرة |
| duration | INTEGER | مدة الفيديو بالثواني |
| width | INTEGER | عرض الفيديو |
| height | INTEGER | ارتفاع الفيديو |
| likes_count | INTEGER | عدد الإعجابات |
| comments_count | INTEGER | عدد التعليقات |
| shares_count | INTEGER | عدد المشاركات |
| views_count | INTEGER | عدد المشاهدات |
| is_private | BOOLEAN | حالة الخصوصية |
| created_at | TIMESTAMP | تاريخ الإنشاء |
| updated_at | TIMESTAMP | تاريخ التحديث |

### جدول المتابعة (follows)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للمتابعة (المفتاح الأساسي) |
| follower_id | UUID | معرف المتابِع (مفتاح خارجي) |
| followee_id | UUID | معرف المتابَع (مفتاح خارجي) |
| created_at | TIMESTAMP | تاريخ الإنشاء |

### جدول الإعجابات (likes)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للإعجاب (المفتاح الأساسي) |
| user_id | UUID | معرف المستخدم (مفتاح خارجي) |
| video_id | UUID | معرف الفيديو (مفتاح خارجي) |
| created_at | TIMESTAMP | تاريخ الإنشاء |

### جدول التعليقات (comments)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للتعليق (المفتاح الأساسي) |
| user_id | UUID | معرف المستخدم (مفتاح خارجي) |
| video_id | UUID | معرف الفيديو (مفتاح خارجي) |
| parent_id | UUID | معرف التعليق الأب (مفتاح خارجي، اختياري) |
| content | VARCHAR(500) | محتوى التعليق |
| likes_count | INTEGER | عدد الإعجابات |
| created_at | TIMESTAMP | تاريخ الإنشاء |
| updated_at | TIMESTAMP | تاريخ التحديث |

### جدول الهاشتاغات (hashtags)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للهاشتاغ (المفتاح الأساسي) |
| name | VARCHAR(100) | اسم الهاشتاغ (فريد) |
| videos_count | INTEGER | عدد الفيديوهات |
| created_at | TIMESTAMP | تاريخ الإنشاء |

### جدول الفيديوهات والهاشتاغات (video_hashtags)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد (المفتاح الأساسي) |
| video_id | UUID | معرف الفيديو (مفتاح خارجي) |
| hashtag_id | UUID | معرف الهاشتاغ (مفتاح خارجي) |
| created_at | TIMESTAMP | تاريخ الإنشاء |

### جدول الأصوات (sounds)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للصوت (المفتاح الأساسي) |
| user_id | UUID | معرف المستخدم (مفتاح خارجي، اختياري) |
| name | VARCHAR(100) | اسم الصوت |
| sound_url | VARCHAR(255) | رابط الصوت |
| duration | INTEGER | مدة الصوت بالثواني |
| videos_count | INTEGER | عدد الفيديوهات |
| created_at | TIMESTAMP | تاريخ الإنشاء |

### جدول الإشعارات (notifications)

| العمود | النوع | الوصف |
|--------|------|--------|
| id | UUID | المعرف الفريد للإشعار (المفتاح الأساسي) |
| user_id | UUID | معرف المستخدم المستلم (مفتاح خارجي) |
| sender_id | UUID | معرف المستخدم المرسل (مفتاح خارجي) |
| type | VARCHAR(50) | نوع الإشعار (like, comment, follow, etc.) |
| content | VARCHAR(255) | محتوى الإشعار |
| reference_id | UUID | معرف المرجع (فيديو، تعليق، إلخ) |
| is_read | BOOLEAN | حالة القراءة |
| created_at | TIMESTAMP | تاريخ الإنشاء |

## مخطط Cassandra/DynamoDB

### جدول تغذية المستخدم (user_feeds)

| العمود | النوع | الوصف |
|--------|------|--------|
| user_id | UUID | معرف المستخدم (مفتاح التقسيم) |
| feed_type | VARCHAR | نوع التغذية (for_you, following) (مفتاح التجميع) |
| timestamp | TIMESTAMP | الطابع الزمني (مفتاح الترتيب) |
| video_id | UUID | معرف الفيديو |
| score | FLOAT | درجة الترتيب |

### جدول إحصائيات الفيديو (video_stats)

| العمود | النوع | الوصف |
|--------|------|--------|
| video_id | UUID | معرف الفيديو (مفتاح التقسيم) |
| date | DATE | التاريخ (مفتاح التجميع) |
| views | COUNTER | عدد المشاهدات |
| unique_viewers | COUNTER | عدد المشاهدين الفريدين |
| watch_time | COUNTER | وقت المشاهدة بالثواني |
| completion_rate | FLOAT | معدل إكمال الفيديو |
| likes | COUNTER | عدد الإعجابات |
| comments | COUNTER | عدد التعليقات |
| shares | COUNTER | عدد المشاركات |

### جدول تفاعلات المستخدم (user_interactions)

| العمود | النوع | الوصف |
|--------|------|--------|
| user_id | UUID | معرف المستخدم (مفتاح التقسيم) |
| video_id | UUID | معرف الفيديو (مفتاح التجميع) |
| interaction_type | VARCHAR | نوع التفاعل (view, like, comment, share) |
| timestamp | TIMESTAMP | الطابع الزمني |
| duration | INTEGER | المدة (للمشاهدات) |
| content | VARCHAR | المحتوى (للتعليقات) |

## مخطط Redis

### مفاتيح التخزين المؤقت

- **user:{user_id}**: بيانات المستخدم المخزنة مؤقتًا
- **video:{video_id}**: بيانات الفيديو المخزنة مؤقتًا
- **feed:{user_id}:{feed_type}**: تغذية المستخدم المخزنة مؤقتًا
- **trending:videos**: قائمة الفيديوهات الشائعة
- **trending:hashtags**: قائمة الهاشتاغات الشائعة
- **trending:sounds**: قائمة الأصوات الشائعة
- **session:{session_id}**: بيانات جلسة المستخدم

## مخطط Elasticsearch

### فهرس المستخدمين (users)

- **id**: معرف المستخدم
- **username**: اسم المستخدم
- **display_name**: الاسم المعروض
- **bio**: النبذة الشخصية
- **followers_count**: عدد المتابعين
- **videos_count**: عدد الفيديوهات

### فهرس الفيديوهات (videos)

- **id**: معرف الفيديو
- **user_id**: معرف المستخدم
- **description**: وصف الفيديو
- **hashtags**: الهاشتاغات
- **sound_id**: معرف الصوت
- **likes_count**: عدد الإعجابات
- **comments_count**: عدد التعليقات
- **shares_count**: عدد المشاركات
- **views_count**: عدد المشاهدات
- **created_at**: تاريخ الإنشاء

### فهرس الهاشتاغات (hashtags)

- **id**: معرف الهاشتاغ
- **name**: اسم الهاشتاغ
- **videos_count**: عدد الفيديوهات

### فهرس الأصوات (sounds)

- **id**: معرف الصوت
- **name**: اسم الصوت
- **user_id**: معرف المستخدم
- **videos_count**: عدد الفيديوهات
