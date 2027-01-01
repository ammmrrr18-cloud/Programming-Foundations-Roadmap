
# Foreign Key – Practical Application in SQL Server

## 1. نبذة عن المشروع (Project Overview)

المشروع ده عبارة عن تطبيق عملي على مفهوم **Foreign Key** في SQL Server، بعد دراسة وفهم دوره في إنشاء العلاقات بين الجداول والحفاظ على سلامة البيانات (Referential Integrity).

تم تنفيذ التطبيق باستخدام SQL Server، وإنشاء أربعة جداول مرتبطة ببعضها من خلال Foreign Keys، مع تطبيق أنواع مختلفة من Constraints، بما فيها Composite Foreign Key.

الهدف من المشروع هو الانتقال من فهم المفاهيم النظرية إلى تطبيقها عمليًا وكتابة أكواد SQL بنفسي.

---

## 2. المراجع الدراسية (Study References)

تم الاعتماد على ملفين دراسيين لفهم موضوع Foreign Key قبل البدء في التطبيق العملي.

### الملف الأول: How Foreign Key Maintains Referential Integrity

15 - Database Level 1 - SQL (Concepts and Practice)/Misc 1/  Foreign Key Constraint/how foreign key works.pdf

يركز الملف على فهم وظيفة الـForeign Key ودوره في الحفاظ على سلامة العلاقات بين الجداول.

ومن الموضوعات التي تمت دراستها:

- مفهوم Referential Integrity.
- دور Foreign Key في الحفاظ على العلاقات بين الجداول.
- منع إدخال قيم غير موجودة في الجدول المرجعي.
- منع حذف سجل مرتبط بسجلات أخرى.
- فهم `ON DELETE NO ACTION`.
- فهم `ON DELETE CASCADE`.
- تأثير Foreign Key على عمليات حذف البيانات والجداول المرتبطة.

### الملف الثاني: Foreign Key Constraint – Overview & Practical Implementation in SQL Server



15 - Database Level 1 - SQL (Concepts and Practice)/Misc 1/  Foreign Key Constraint/Foreign-Key-Full.pdf

يركز الملف على كيفية التعامل مع Foreign Key عمليًا داخل SQL Server.

ومن الموضوعات التي تمت دراستها:

- إنشاء Foreign Key باستخدام `CREATE TABLE`.
- تعريف Foreign Key بجانب Data Type (Column-level).
- تعريف Foreign Key على مستوى الجدول (Table-level).
- تسمية القيود باستخدام `CONSTRAINT`.
- إنشاء Composite Foreign Key.
- إضافة Foreign Key باستخدام `ALTER TABLE`.
- حذف Foreign Key باستخدام `DROP CONSTRAINT`.
- فهم الأعمدة التي يمكن للـForeign Key الإشارة إليها، مثل Primary Key وUNIQUE Constraint وUNIQUE Index المؤهل.

---

## 3. التطبيق العملي (Practical Implementation)

بعد دراسة المرجعين السابقين، تم إنشاء مشروع تدريبي باسم:

**Student Course Management**

المشروع يتكون من أربعة جداول:

1. Students
2. Courses
3. Enrollments
4. Certificates

### أولًا: Students Table

الجدول مسؤول عن تخزين بيانات الطلاب.

| Attribute | Data Type | Constraint |
|---|---|---|
| StudentID | INT | PRIMARY KEY |
| StudentName | VARCHAR(100) | NOT NULL |
| Email | VARCHAR(100) | UNIQUE |

**القيود المستخدمة:**

- `PRIMARY KEY`: لتمييز كل طالب.
- `NOT NULL`: لضمان إدخال اسم الطالب.
- `UNIQUE`: لمنع تكرار البريد الإلكتروني.

### ثانيًا: Courses Table

الجدول مسؤول عن تخزين بيانات الكورسات.

| Attribute | Data Type | Constraint |
|---|---|---|
| CourseID | INT | PRIMARY KEY |
| CourseName | VARCHAR(100) | NOT NULL |
| Description | VARCHAR(200) | NULL |

**القيود المستخدمة:**

- `PRIMARY KEY`: لتمييز كل كورس.
- `NOT NULL`: لضمان إدخال اسم الكورس.
- `NULL`: للسماح بعدم إدخال وصف للكورس.

### ثالثًا: Enrollments Table

الجدول مسؤول عن تسجيل الطلاب في الكورسات، ويربط بين Students وCourses.

| Attribute | Data Type | Constraint |
|---|---|---|
| EnrollmentID | INT | PRIMARY KEY |
| StudentID | INT | FOREIGN KEY |
| CourseID | INT | FOREIGN KEY |
| EnrollmentDate | DATE | NOT NULL |

**القيود المستخدمة:**

1. `PRIMARY KEY` على EnrollmentID لتمييز كل عملية تسجيل.
2. `FOREIGN KEY` على StudentID للربط مع Students.
3. `FOREIGN KEY` على CourseID للربط مع Courses.
4. تسمية Foreign Key Constraints باستخدام `CONSTRAINT`.
5. `UNIQUE` على التركيبة `(StudentID, CourseID)`.

**أهمية UNIQUE هنا:**

تمت إضافة UNIQUE Constraint إلى StudentID وCourseID معًا، حتى تصبح التركيبة مؤهلة للإشارة إليها باستخدام Composite Foreign Key من جدول Certificates.

كما يمنع هذا القيد تكرار تسجيل الطالب نفسه في الكورس نفسه.

### رابعًا: Certificates Table

الجدول مسؤول عن تخزين بيانات الشهادات وربطها بتسجيل الطالب في الكورس.

| Attribute | Data Type | Constraint |
|---|---|---|
| CertificateID | INT | PRIMARY KEY |
| StudentID | INT | Composite FOREIGN KEY |
| CourseID | INT | Composite FOREIGN KEY |
| IssueDate | DATE | NOT NULL |

**القيود المستخدمة:**

- `PRIMARY KEY`: على CertificateID.
- `NOT NULL`: على IssueDate.
- `Composite Foreign Key`: على StudentID وCourseID معًا.

الـComposite Foreign Key بيربط العمودين في Certificates بالعمودين المقابلين في Enrollments:

```sql
CONSTRAINT FK_Certificates_Enrollments
FOREIGN KEY (StudentID, CourseID)
REFERENCES Enrollments(StudentID, CourseID)
```

وبالتالي يتم التحقق من وجود تركيبة الطالب والكورس معًا في جدول Enrollments.

---

## 4. العلاقات بين الجداول (Table Relationships)

تم إنشاء العلاقات التالية:

### 1. Students → Enrollments

الربط باستخدام:

`StudentID`

- Students هو الجدول المرجعي.
- Enrollments يحتوي على Foreign Key.

### 2. Courses → Enrollments

الربط باستخدام:

`CourseID`

- Courses هو الجدول المرجعي.
- Enrollments يحتوي على Foreign Key.

### 3. Enrollments → Certificates

الربط باستخدام:

`StudentID` و`CourseID` معًا.

تم استخدام Composite Foreign Key لضمان أن تركيبة الطالب والكورس الموجودة في الشهادة لها تسجيل مطابق في Enrollments.

---

## 5. طرق تعريف Constraints

أثناء التطبيق تم استخدام ومقارنة طريقتين لتعريف Constraints داخل CREATE TABLE.

### Method 1: Column-level

تعريف الـConstraint بجانب العمود وData Type مباشرة.

مثال:

```sql
StudentID INT PRIMARY KEY
```

ومثال للـForeign Key:

```sql
StudentID INT FOREIGN KEY
REFERENCES Students(StudentID)
```

### Method 2: Table-level

تعريف الأعمدة أولًا، ثم كتابة الـConstraints بعد تعريف الأعمدة.

مثال:

```sql
StudentID INT,

PRIMARY KEY (StudentID)
```

ومثال للـForeign Key مع تسمية القيد:

```sql
CONSTRAINT FK_StudentID
FOREIGN KEY (StudentID)
REFERENCES Students(StudentID)
```

**ملاحظة:**

الطريقتان يمكن أن تؤديا الوظيفة نفسها في القيود التي تدعم الطريقتين، لكن Table-level تتيح تعريف القيود وتسميتها بصورة منفصلة عن تعريف الأعمدة.

أما Composite Foreign Key فيتم تعريفه على مستوى الجدول لأنه يعتمد على أكثر من عمود معًا.

---

## 6. المفاهيم والمهارات التي تم تطبيقها

من خلال المشروع تم تطبيق المفاهيم التالية:

- إنشاء الجداول باستخدام `CREATE TABLE`.
- تحديد Data Types للأعمدة.
- استخدام `PRIMARY KEY`.
- استخدام `FOREIGN KEY`.
- استخدام `UNIQUE`.
- استخدام `NOT NULL` و`NULL`.
- تسمية Constraints باستخدام `CONSTRAINT`.
- إنشاء علاقات بين عدة جداول.
- إنشاء Composite Foreign Key.
- إضافة Constraint إلى جدول موجود باستخدام `ALTER TABLE`.
- فهم الفرق بين Column-level وTable-level Constraints.

---

## 7. الهدف من المشروع (Project Objective)

الهدف الأساسي من التطبيق هو التأكد من فهم Foreign Key بصورة عملية، وليس الاكتفاء بمعرفة تعريفه النظري.

تم إنشاء الجداول والعلاقات يدويًا باستخدام SQL Server، وتطبيق المفاهيم التي تمت دراستها في المرجعين السابقين.

ومن أهم النقاط التي تم تطبيقها عمليًا فهم أن الـForeign Key لا يشير فقط إلى Primary Key، بل يمكنه أيضًا الإشارة إلى أعمدة مؤهلة باستخدام UNIQUE Constraint أو UNIQUE Index، وأن ذلك ضروري عند استخدام Composite Foreign Key.

---

## Conclusion

يمثل هذا المشروع تطبيقًا عمليًا على Foreign Key Constraint في SQL Server، بدايةً من إنشاء الجداول والقيود الأساسية، وصولًا إلى إنشاء علاقات متعددة واستخدام Composite Foreign Key.

وقد ساعد التطبيق على ربط المعلومات النظرية بالتنفيذ الفعلي، وفهم كيفية الحفاظ على Referential Integrity بين الجداول المختلفة.
```

**قبل الرفع على GitHub:** استبدل مكان رقم كل ملف برقم الملف الحقيقي عندك، وأضف صورة العلاقات في قسم التطبيق العملي لتوثيق النتيجة التي وصلت إليها.
