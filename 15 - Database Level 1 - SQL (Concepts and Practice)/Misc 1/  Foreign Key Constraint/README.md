# Foreign Key – Practical Application in SQL Server

## 1. Project Overview

This project is a practical application of the **Foreign Key** concept in SQL Server, after studying and understanding its role in creating relationships between tables and maintaining data integrity (Referential Integrity).

The application was implemented using SQL Server, creating four related tables connected through Foreign Keys, while applying different types of Constraints, including a Composite Foreign Key.

The goal of this project is to move from understanding theoretical concepts to applying them practically and writing SQL code independently.

---

## 2. Study References

Two study references were used to understand the Foreign Key concept before starting the practical application.

### First Reference: How Foreign Key Maintains Referential Integrity

**[View the PDF – How Foreign Key Maintains Referential Integrity](https://github.com/ammmrrr18-cloud/Programming-Foundations-Roadmap/blob/main/15%20-%20Database%20Level%201%20-%20SQL%20(Concepts%20and%20Practice)/Misc%201/%20%20Foreign%20Key%20Constraint/how%20foreign%20key%20works.pdf)**

This file focuses on understanding the function of the Foreign Key and its role in maintaining the integrity of relationships between tables.

The topics covered include:

- The concept of Referential Integrity.
- The role of Foreign Keys in maintaining relationships between tables.
- Preventing the insertion of values that do not exist in the referenced table.
- Preventing the deletion of records that are referenced by other records.
- Understanding `ON DELETE NO ACTION`.
- Understanding `ON DELETE CASCADE`.
- The impact of Foreign Keys on deleting data and related tables.

### Second Reference: Foreign Key Constraint – Overview & Practical Implementation in SQL Server

**[View the PDF – Foreign Key Constraint](https://github.com/ammmrrr18-cloud/Programming-Foundations-Roadmap/blob/main/15%20-%20Database%20Level%201%20-%20SQL%20(Concepts%20and%20Practice)/Misc%201/%20%20Foreign%20Key%20Constraint/Foreign-Key-Full.pdf)**

This file focuses on how to work with Foreign Keys practically in SQL Server.

The topics covered include:

- Creating Foreign Keys using `CREATE TABLE`.
- Defining Foreign Keys next to the Data Type (Column-level).
- Defining Foreign Keys at the table level (Table-level).
- Naming Constraints using `CONSTRAINT`.
- Creating Composite Foreign Keys.
- Adding Foreign Keys using `ALTER TABLE`.
- Dropping Foreign Keys using `DROP CONSTRAINT`.
- Understanding which columns a Foreign Key can reference, such as Primary Keys, UNIQUE Constraints, and eligible UNIQUE Indexes.

---

## 3. Practical Implementation

After studying the two references, I created a training project called:

**Student Course Management**

The project consists of four tables:

1. Students
2. Courses
3. Enrollments
4. Certificates

### First: Students Table

This table is responsible for storing student information.

| Attribute | Data Type | Constraint |
|---|---|---|
| StudentID | INT | PRIMARY KEY |
| StudentName | VARCHAR(100) | NOT NULL |
| Email | VARCHAR(100) | UNIQUE |

**Constraints Used:**

- `PRIMARY KEY`: To uniquely identify each student.
- `NOT NULL`: To ensure that a student name is provided.
- `UNIQUE`: To prevent duplicate email addresses.

### Second: Courses Table

This table is responsible for storing course information.

| Attribute | Data Type | Constraint |
|---|---|---|
| CourseID | INT | PRIMARY KEY |
| CourseName | VARCHAR(100) | NOT NULL |
| Description | VARCHAR(200) | NULL |

**Constraints Used:**

- `PRIMARY KEY`: To uniquely identify each course.
- `NOT NULL`: To ensure that a course name is provided.
- `NULL`: To allow the course description to be optional.

### Third: Enrollments Table

This table is responsible for recording student enrollments in courses and connecting Students with Courses.

| Attribute | Data Type | Constraint |
|---|---|---|
| EnrollmentID | INT | PRIMARY KEY |
| StudentID | INT | FOREIGN KEY |
| CourseID | INT | FOREIGN KEY |
| EnrollmentDate | DATE | NOT NULL |

**Constraints Used:**

1. `PRIMARY KEY` on EnrollmentID to uniquely identify each enrollment.
2. `FOREIGN KEY` on StudentID to establish a relationship with Students.
3. `FOREIGN KEY` on CourseID to establish a relationship with Courses.
4. Naming Foreign Key Constraints using `CONSTRAINT`.
5. `UNIQUE` on the combination of `(StudentID, CourseID)`.

**Why is UNIQUE Important Here?**

A UNIQUE Constraint was added to StudentID and CourseID together to make the combination eligible for referencing through a Composite Foreign Key from the Certificates table.

It also prevents the same student from enrolling in the same course more than once.

### Fourth: Certificates Table

This table is responsible for storing certificate information and linking certificates to student course enrollments.

| Attribute | Data Type | Constraint |
|---|---|---|
| CertificateID | INT | PRIMARY KEY |
| StudentID | INT | Part of a Composite FOREIGN KEY |
| CourseID | INT | Part of a Composite FOREIGN KEY |
| IssueDate | DATE | NOT NULL |

**Constraints Used:**

- `PRIMARY KEY`: On CertificateID.
- `NOT NULL`: On IssueDate.
- `Composite Foreign Key`: On StudentID and CourseID together.

The Composite Foreign Key connects the two columns in Certificates to the corresponding two columns in Enrollments:

```sql
CONSTRAINT FK_Certificates_Enrollments
FOREIGN KEY (StudentID, CourseID)
REFERENCES Enrollments(StudentID, CourseID)
```

This ensures that the combination of the student and course exists in the Enrollments table.


<img width="1372" height="991" alt="Screenshot 2027-01-01 175900" src="https://github.com/user-attachments/assets/1fb7e455-c7ac-4006-9512-3b6c83b6d1cd" />




## 4. Table Relationships

The following relationships were created:

### 1. Students → Enrollments

Connected through:

`StudentID`

- Students is the referenced table.
- Enrollments contains the Foreign Key.

### 2. Courses → Enrollments

Connected through:

`CourseID`

- Courses is the referenced table.
- Enrollments contains the Foreign Key.

### 3. Enrollments → Certificates

Connected through:

`StudentID` and `CourseID` together.

A Composite Foreign Key was used to ensure that the student-course combination in the certificate has a matching enrollment record in Enrollments.

---

## 5. Methods of Defining Constraints

During the practical implementation, two different methods of defining Constraints inside `CREATE TABLE` were used and compared.

### Method 1: Column-level

Defining the Constraint directly next to the column and its Data Type.

Example:

```sql
StudentID INT PRIMARY KEY
```

Foreign Key example:

```sql
StudentID INT FOREIGN KEY
REFERENCES Students(StudentID)
```

### Method 2: Table-level

Defining the columns first, then writing the Constraints after the column definitions.

Example:

```sql
StudentID INT,

PRIMARY KEY (StudentID)
```

Foreign Key example with a named Constraint:

```sql
CONSTRAINT FK_StudentID
FOREIGN KEY (StudentID)
REFERENCES Students(StudentID)
```

**Note:**

Both methods can perform the same function for Constraints that support both methods. However, Table-level definition allows Constraints to be defined and named separately from the column definitions.

A Composite Foreign Key is defined at the table level because it depends on more than one column together.

---

## 6. Concepts and Skills Applied

Through this project, I applied the following concepts:

- Creating tables using `CREATE TABLE`.
- Defining Data Types for columns.
- Using `PRIMARY KEY`.
- Using `FOREIGN KEY`.
- Using `UNIQUE`.
- Using `NOT NULL` and `NULL`.
- Naming Constraints using `CONSTRAINT`.
- Creating relationships between multiple tables.
- Creating a Composite Foreign Key.
- Adding a Constraint to an existing table using `ALTER TABLE`.
- Understanding the difference between Column-level and Table-level Constraints.

---

## 7. Project Objective

The main objective of this project is to ensure a practical understanding of Foreign Keys rather than relying only on their theoretical definitions.

The tables and relationships were created manually using SQL Server, applying the concepts studied in the two previous references.

One of the most important concepts applied in this project is understanding that a Foreign Key does not only reference a Primary Key. It can also reference columns qualified by a UNIQUE Constraint or an eligible UNIQUE Index. This is necessary when using a Composite Foreign Key.

---

## Conclusion

This project represents a practical application of Foreign Key Constraints in SQL Server, starting with creating tables and basic Constraints, and progressing to establishing multiple relationships and using a Composite Foreign Key.

This practical implementation helped connect theoretical knowledge with actual execution and understand how to maintain Referential Integrity between different tables.





####################################################################################################################################################################



# Foreign Key – Practical Application in SQL Server

## 1. نبذة عن المشروع (Project Overview)

المشروع ده عبارة عن تطبيق عملي على مفهوم **Foreign Key** في SQL Server، بعد دراسة وفهم دوره في إنشاء العلاقات بين الجداول والحفاظ على سلامة البيانات (Referential Integrity).

تم تنفيذ التطبيق باستخدام SQL Server، وإنشاء أربعة جداول مرتبطة ببعضها من خلال Foreign Keys، مع تطبيق أنواع مختلفة من Constraints، بما فيها Composite Foreign Key.

الهدف من المشروع هو الانتقال من فهم المفاهيم النظرية إلى تطبيقها عمليًا وكتابة أكواد SQL بنفسي.

---

## 2. المراجع الدراسية (Study References)

تم الاعتماد على ملفين دراسيين لفهم موضوع Foreign Key قبل البدء في التطبيق العملي.

### الملف الأول: How Foreign Key Maintains Referential Integrity

**[عرض الملف PDF – How Foreign Key Maintains Referential Integrity](https://github.com/ammmrrr18-cloud/Programming-Foundations-Roadmap/blob/main/15%20-%20Database%20Level%201%20-%20SQL%20(Concepts%20and%20Practice)/Misc%201/%20%20Foreign%20Key%20Constraint/how%20foreign%20key%20works.pdf)**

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

**[عرض الملف PDF – Foreign Key Constraint](https://github.com/ammmrrr18-cloud/Programming-Foundations-Roadmap/blob/main/15%20-%20Database%20Level%201%20-%20SQL%20(Concepts%20and%20Practice)/Misc%201/%20%20Foreign%20Key%20Constraint/Foreign-Key-Full.pdf)**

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



<img width="1372" height="991" alt="Screenshot 2027-01-01 175900" src="https://github.com/user-attachments/assets/1fb7e455-c7ac-4006-9512-3b6c83b6d1cd" />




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
