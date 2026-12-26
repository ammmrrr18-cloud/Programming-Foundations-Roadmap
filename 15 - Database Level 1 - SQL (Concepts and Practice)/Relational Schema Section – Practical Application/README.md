# Simple Clinic Database – Relational Schema Practical Application

## 1. Project Overview

هذا المشروع عبارة عن تطبيق عملي على جزء **Relational Schema** من كورس **Database Course 15**.

تم تنفيذ المشروع بهدف تطبيق الدروس التي تمت دراستها في هذا الجزء من الكورس، وتحويل المفاهيم النظرية إلى تصميم عملي باستخدام مشروع واحد وهو:

**Simple Clinic Database**

يتضمن المشروع تصميمين أساسيين:

- **ER Diagram**
- **Relational Schema**

تم استخدام **Draw.io** لرسم التصميمات وتوضيح الكيانات والخصائص والعلاقات، ثم تحويلها إلى جداول مع تحديد الـ **Primary Keys** والـ **Foreign Keys**.

---

## 2. Course Section Covered

هذا المشروع يطبق الدروس التالية من قسم **Relational Schema** في الكورس:

### Lesson 1: What Is Relational Schema?

تطبيق مفهوم **Relational Schema** من خلال تحويل تصميم قاعدة بيانات العيادة إلى مجموعة من الجداول المترابطة.

### Lesson 2: Convert Self-Referential Relationship to Relation Schema

تطبيق العلاقة الذاتية بين الأطباء من خلال `SupervisorID`، بحيث يمكن للطبيب أن يشرف على أطباء آخرين، ويمكن أن يكون له مشرف.

### Lesson 3: Convert Composite, Multivalued, and Derived Attributes to Relation Schema

تم تطبيق الأنواع الثلاثة:

- **Composite Attribute:** تقسيم الاسم إلى `FirstName` و`MiddleName` و`LastName`.
- **Multivalued Attribute:** إنشاء جدول مستقل باسم `Phone Numbers` لتخزين أرقام الهواتف المتعددة لكل شخص.
- **Derived Attribute:** تمثيل `Age` في **ER Diagram** باعتباره قيمة مشتقة من `DateOfBirth`، دون إضافته كعمود في **Relational Schema**.

### Lesson 4: Convert One-to-One Relationship to Relation Schema

تطبيق علاقات **One-to-One (1:1)** في المشروع، ومنها:

- `Person – Doctors`
- `Person – Patients`
- `Patients – Medical Records`

### Lesson 5: Convert One-to-Many / Many-to-One Relationship to Relation Schema

تطبيق علاقات **One-to-Many (1:M)**، ومنها:

- `Departments – Doctors`
- `Patients – Appointments`
- `Doctors – Appointments`

### Lesson 6: Convert Many-to-Many Relationship to Relation Schema

تطبيق علاقة **Many-to-Many (M:N)** بين `Doctors` و`Patients`، باستخدام `Appointments` لتمثيل العلاقة في التصميم العلاقي.

### Lesson 7: Generalization and Specialization

تطبيق مفهوم **Generalization and Specialization** من خلال إنشاء `Person` باعتباره **Supertype**، و`Doctors` و`Patients` باعتبارهما **Subtypes**.

### Lesson 8: Convert Associative Entity to Relation Schema

تطبيق مفهوم **Associative Entity** باستخدام `Appointments`، التي تربط بين `Doctors` و`Patients`، وتحتوي على بيانات خاصة بالعلاقة مثل التاريخ والوقت والتشخيص.

---

## 3. Project Requirements

المطلوب تصميم قاعدة بيانات لعيادة طبية تسمح بإدارة بيانات الأشخاص والأطباء والمرضى والأقسام والمواعيد والسجلات الطبية.

### 1. Person

يمثل الكيان الأساسي للأشخاص، ويحتوي على البيانات المشتركة بين الأطباء والمرضى.

**Attributes:**

- `PersonID`
- `FirstName`
- `MiddleName`
- `LastName`
- `DateOfBirth`

**Requirements:**

- تخزين البيانات المشتركة بين `Doctors` و`Patients`.
- استخدام `Person` باعتباره **Supertype**.
- اعتبار `Name` صفة مركبة **Composite Attribute**.
- اعتبار `Age` صفة مشتقة **Derived Attribute** من `DateOfBirth`.

### 2. Doctors

يمثل الأطباء العاملين في العيادة.

**Attributes:**

- `Doctor_ID`
- `Salary`
- `Specialization`
- `SupervisorID`
- `ID_Department`
- `PersonID`

**Requirements:**

- كل `Doctor` مرتبط بـ `Person` واحد.
- يمكن أن يكون للطبيب `Supervisor`.
- يمكن للطبيب الإشراف على عدة أطباء.
- كل طبيب يتبع قسمًا واحدًا.

### 3. Patients

يمثل المرضى المسجلين في العيادة.

**Attributes:**

- `ID_Patients`
- `Address`
- `ID_Records`
- `PersonID`

**Requirements:**

- كل `Patient` مرتبط بـ `Person` واحد.
- يمكن تسجيل المريض قبل إنشاء سجله الطبي.
- العلاقة بين `Patients` و`Medical Records` هي **One-to-One (1:1)**.

### 4. Phone Numbers

جدول مستقل لتخزين أرقام الهواتف.

**Attributes:**

- `Phone_ID`
- `Phone`
- `PersonID`

**Requirements:**

- يمكن لكل `Person` امتلاك عدة أرقام هاتف.
- كل رقم هاتف مرتبط بشخص واحد.

### 5. Departments

يمثل الأقسام الموجودة في العيادة.

**Attributes:**

- `ID_Department`
- `DepartmentName`

**Requirements:**

- يمكن للقسم أن يضم عدة أطباء.
- كل طبيب يتبع قسمًا واحدًا.

### 6. Appointments

يمثل المواعيد بين المرضى والأطباء.

**Attributes:**

- `ID_Appointments`
- `ID_Patients`
- `Doctor_ID`
- `Date`
- `Time`
- `Diagnosis`

**Requirements:**

- يمكن للمريض حجز عدة مواعيد.
- يمكن للطبيب استقبال عدة مواعيد.
- كل موعد مرتبط بمريض واحد وطبيب واحد.
- يستخدم `Appointments` لتمثيل العلاقة **Many-to-Many (M:N)** بين `Doctors` و`Patients`.
- يحتوي الموعد على بيانات خاصة به مثل التاريخ والوقت والتشخيص.

### 7. Medical Records

يمثل السجلات الطبية الخاصة بالمرضى.

**Attributes:**

- `ID_Records`
- `MedicalInformation`

**Requirements:**

- كل سجل طبي مرتبط بمريض واحد.
- يمكن تسجيل المريض قبل إنشاء سجله الطبي.
- تم وضع `ID_Records` كـ **Foreign Key** داخل `Patients` وفق الاختيار التصميمي المعتمد.

---

## 4. Project Files

يحتوي المشروع على:

- **ER Diagram:** يوضح الكيانات والخصائص والعلاقات والـ **Cardinality**.
- **Relational Schema:** يوضح تحويل التصميم إلى جداول مع تحديد المفاتيح الأساسية والأجنبية.

---

## 5. Project Scope

هذا المشروع مخصص لتطبيق دروس **Relational Schema** وتحويل **ER Diagram** إلى **Relational Schema**.

لا يتضمن المشروع في مرحلته الحالية إنشاء قاعدة البيانات فعليًا باستخدام **SQL Server**.

سيتم التعامل مع تفاصيل التنفيذ مثل:

- `NULL / NOT NULL`
- `UNIQUE`
- `Primary Key Constraints`
- `Foreign Key Constraints`

عند الانتقال إلى مرحلة تنفيذ قاعدة البيانات باستخدام **SQL Server**.

---

## 6. Final Objective

الهدف من المشروع هو تطبيق جميع الدروس الموجودة في جزء **Relational Schema** من الكورس على مثال عملي واحد، وفهم كيفية تحويل مختلف أنواع الـ **Attributes** والـ **Relationships** والـ **Entities** إلى **Relational Schema**.
