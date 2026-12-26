# Simple Clinic Database – Relational Schema Practical Application

## 1. Project Overview

This project is a practical application of the **Relational Schema** section of **Database Course 15**.

The project was created to apply the lessons covered in this section of the course and transform theoretical concepts into a practical design using a single project:

**Simple Clinic Database**

The project includes two main designs:

- **ER Diagram**
- **Relational Schema**

**Draw.io** was used to create the diagrams, illustrate entities, attributes, and relationships, and then convert the design into tables with clearly identified **Primary Keys** and **Foreign Keys**.

---


<img width="841" height="698" alt="Screenshot 2026-12-26 220221" src="https://github.com/user-attachments/assets/b6c1fa89-d51f-4ad0-81ae-5ae7b46636fa" />





## 2. Course Section Covered

This project applies the following lessons from the **Relational Schema** section of the course:

### Lesson 1: What Is Relational Schema?

Applying the concept of **Relational Schema** by converting the clinic database design into a collection of related tables.

### Lesson 2: Convert Self-Referential Relationship to Relation Schema

Applying a **Self-Referential Relationship** between doctors using `SupervisorID`, allowing a doctor to supervise other doctors and to have a supervisor.

### Lesson 3: Convert Composite, Multivalued, and Derived Attributes to Relation Schema

The three attribute types were applied:

- **Composite Attribute:** Splitting the name into `FirstName`, `MiddleName`, and `LastName`.
- **Multivalued Attribute:** Creating a separate table named `Phone Numbers` to store multiple phone numbers for each person.
- **Derived Attribute:** Representing `Age` in the **ER Diagram** as a value derived from `DateOfBirth`, without adding it as a column in the **Relational Schema**.

### Lesson 4: Convert One-to-One Relationship to Relation Schema

Applying **One-to-One (1:1)** relationships in the project, including:

- `Person – Doctors`
- `Person – Patients`
- `Patients – Medical Records`

### Lesson 5: Convert One-to-Many / Many-to-One Relationship to Relation Schema

Applying **One-to-Many (1:M)** relationships, including:

- `Departments – Doctors`
- `Patients – Appointments`
- `Doctors – Appointments`

### Lesson 6: Convert Many-to-Many Relationship to Relation Schema

Applying a **Many-to-Many (M:N)** relationship between `Doctors` and `Patients`, using `Appointments` to represent the relationship in the relational design.

### Lesson 7: Generalization and Specialization

Applying the concept of **Generalization and Specialization** by creating `Person` as a **Supertype**, and `Doctors` and `Patients` as **Subtypes**.

### Lesson 8: Convert Associative Entity to Relation Schema

Applying the concept of an **Associative Entity** using `Appointments`, which connects `Doctors` and `Patients` and contains attributes related to the relationship, such as date, time, and diagnosis.

---

## 3. Project Requirements

The project requires designing a database for a medical clinic that allows the management of people, doctors, patients, departments, appointments, and medical records.

### 1. Person

Represents the main entity for people and contains the attributes shared by doctors and patients.

**Attributes:**

- `PersonID`
- `FirstName`
- `MiddleName`
- `LastName`
- `DateOfBirth`

**Requirements:**

- Store the attributes shared by `Doctors` and `Patients`.
- Use `Person` as the **Supertype**.
- Treat `Name` as a **Composite Attribute**.
- Treat `Age` as a **Derived Attribute** from `DateOfBirth`.

### 2. Doctors

Represents the doctors working at the clinic.

**Attributes:**

- `Doctor_ID`
- `Salary`
- `Specialization`
- `SupervisorID`
- `ID_Department`
- `PersonID`

**Requirements:**

- Each `Doctor` is associated with exactly one `Person`.
- A doctor may have a `Supervisor`.
- A doctor can supervise multiple doctors.
- Each doctor belongs to one department.

### 3. Patients

Represents the patients registered at the clinic.

**Attributes:**

- `ID_Patients`
- `Address`
- `ID_Records`
- `PersonID`

**Requirements:**

- Each `Patient` is associated with exactly one `Person`.
- A patient can be registered before their medical record is created.
- The relationship between `Patients` and `Medical Records` is **One-to-One (1:1)**.

### 4. Phone Numbers

A separate table used to store phone numbers.

**Attributes:**

- `Phone_ID`
- `Phone`
- `PersonID`

**Requirements:**

- Each `Person` can have multiple phone numbers.
- Each phone number is associated with exactly one person.

### 5. Departments

Represents the departments available at the clinic.

**Attributes:**

- `ID_Department`
- `DepartmentName`

**Requirements:**

- A department can include multiple doctors.
- Each doctor belongs to one department.

### 6. Appointments

Represents the appointments between patients and doctors.

**Attributes:**

- `ID_Appointments`
- `ID_Patients`
- `Doctor_ID`
- `Date`
- `Time`
- `Diagnosis`

**Requirements:**

- A patient can book multiple appointments.
- A doctor can receive multiple appointments.
- Each appointment is associated with exactly one patient and one doctor.
- `Appointments` is used to represent the **Many-to-Many (M:N)** relationship between `Doctors` and `Patients`.
- Each appointment contains its own attributes, such as date, time, and diagnosis.

### 7. Medical Records

Represents the medical records belonging to patients.

**Attributes:**

- `ID_Records`
- `MedicalInformation`

**Requirements:**

- Each medical record is associated with exactly one patient.
- A patient can be registered before their medical record is created.
- `ID_Records` is placed as a **Foreign Key** inside `Patients`, according to the adopted design choice.

---

## 4. Project Files

The project includes:

- **ER Diagram:** Illustrates the entities, attributes, relationships, and **Cardinality**.
- **Relational Schema:** Shows the conversion of the design into tables, identifying the **Primary Keys** and **Foreign Keys**.

---

## 5. Project Scope

This project focuses on applying the **Relational Schema** lessons and converting an **ER Diagram** into a **Relational Schema**.

The current stage of the project does not include the actual creation of the database using **SQL Server**.

Implementation details such as the following will be handled when moving to the database implementation stage using **SQL Server**:

- `NULL / NOT NULL`
- `UNIQUE`
- `Primary Key Constraints`
- `Foreign Key Constraints`

---

## 6. Final Objective

The objective of this project is to apply all the lessons covered in the **Relational Schema** section of the course to a single practical example and understand how different types of **Attributes**, **Relationships**, and **Entities** are converted into a **Relational Schema**.





######################################################################################################################################################################################################################




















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


<img width="841" height="698" alt="Screenshot 2026-12-26 220221" src="https://github.com/user-attachments/assets/17a5c9e7-60de-41b7-91f5-0afa69e5c391" />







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
