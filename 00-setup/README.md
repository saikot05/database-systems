# 00: Setup (MySQL / MariaDB)

এই repo এর সব practice MySQL বা MariaDB এ করা যাবে। MariaDB হলো MySQL এর fork, তাই syntax প্রায় একই। **যেকোনো একটা install করো।** দুটো একসাথে চালালে port (3306) conflict হতে পারে।

## Step 1: Install

### Windows
1. Download করো:
   - MariaDB: https://mariadb.org/download/
   - অথবা MySQL: https://dev.mysql.com/downloads/installer/
2. Installer চালিয়ে Next → Next করো।
3. Install এর সময় `root` user এর **password** দেবে, সেটা মনে রাখো।
4. Install শেষে `mysql` command টা terminal এ কাজ না করলে নিচের "Windows PATH" অংশ দেখো।

### Windows (XAMPP দিয়ে, সবচেয়ে সহজ)

XAMPP এর ভেতরে **MariaDB** আছে, তাই এটা দিয়েও এই repo এর সব practice করা যায়। আলাদা MySQL install লাগে না।

1. XAMPP download করো: https://www.apachefriends.org/
2. **XAMPP Control Panel** খুলে **MySQL** এর পাশে **Start** দাও (এটাই আসলে MariaDB)। Apache লাগবে না।
3. Sample database load করার দুটো উপায়:
   - **phpMyAdmin দিয়ে:** browser এ `http://localhost/phpmyadmin` খোলো, উপরে **Import** tab এ গিয়ে `00-setup/sample_db.sql` select করে **Go** দাও।
   - **Terminal দিয়ে:** Control Panel এর **Shell** button এ click করে লেখো:
     ```bash
     mysql -u root < "C:/path/to/00-setup/sample_db.sql"
     ```
4. XAMPP এ `root` user এর **default password নেই**, তাই `-p` লাগবে না। Login করতে শুধু `mysql -u root` দাও।

**XAMPP এর সাধারণ সমস্যা:**

| সমস্যা | সমাধান |
|---|---|
| `mysql` command কাজ করে না | `C:\xampp\mysql\bin` কে PATH এ যোগ করো (নিচের "Windows PATH" দেখো), অথবা Control Panel এর Shell ব্যবহার করো |
| MySQL Start হয় না, port error | আগে থেকে অন্য MySQL/MariaDB চালু আছে (port 3306)। সেটা বন্ধ করো |
| phpMyAdmin এ file অনেক বড় বলছে | `sample_db.sql` ছোট, সাধারণত সমস্যা হয় না। হলে Shell দিয়ে load করো |
### Mac
- MariaDB/MySQL এর official installer, অথবা Homebrew: `brew install mariadb` / `brew install mysql`

### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install mariadb-server     # অথবা mysql-server
sudo mysql_secure_installation
```

## Step 2: GUI tool (optional কিন্তু helpful)

- MySQL Workbench (MySQL এর জন্য)
- DBeaver (MySQL আর MariaDB দুটোতেই কাজ করে)
- HeidiSQL (Windows, MariaDB এর সাথে আসে)

## Step 3: Login করো

```bash
mysql -u root -p
```

Password দিলে `mysql>` বা `MariaDB [(none)]>` prompt দেখবে। বের হতে `exit` লেখো।

### Windows PATH (যদি `mysql` command না চলে)

`'mysql' is not recognized` বা `command not found` এলে:

1. Start menu তে **Edit the system environment variables** খোঁজো, তারপর **Environment Variables**
2. **Path** select করে **Edit**, তারপর **New**
3. Installation এর `bin` folder দাও, যেমন:
   - MySQL: `C:\Program Files\MySQL\MySQL Server 8.0\bin`
   - MariaDB: `C:\Program Files\MariaDB 11.x\bin` (তোমার version অনুযায়ী)
   - XAMPP: `C:\xampp\mysql\bin`
4. VS Code পুরো বন্ধ করে আবার খোলো, নতুন terminal এ `mysql --version` দিয়ে check করো

PATH ঠিক করতে না চাইলে **MySQL Command Line Client** (Start menu তে পাবে) বা **HeidiSQL/Workbench** ব্যবহার করতে পারো।

## Step 4: Sample database load করো

এই repo এর সব example একটা **University database** এর উপর। এটা load করো (terminal এ `00-setup` folder এর ভেতর থেকে):

```bash
mysql -u root -p < sample_db.sql
```

অথবা `mysql>` prompt এর ভেতর থেকে (path তে forward slash `/` দিয়ো):

```sql
SOURCE C:/path/to/00-setup/sample_db.sql;
```

GUI (Workbench/DBeaver/HeidiSQL) ব্যবহার করলে `sample_db.sql` file টা খুলে সব select করে Run করো।

## Step 5: ঠিকমতো load হয়েছে কিনা check করো

```sql
USE university;
SHOW TABLES;
SELECT * FROM students;
```

`students` table এ ১২ জন student দেখলে setup শেষ। 🎉

## Sample Database Overview

| Table | কী রাখে |
|---|---|
| `departments` | Department এর তথ্য |
| `students` | Student এর তথ্য (name, email, CGPA, dept) |
| `instructors` | Teacher এর তথ্য |
| `courses` | Course আর তার instructor |
| `enrollments` | কোন student কোন course নিয়েছে, grade কী |

**Relationships:** একটা department এ অনেক student, instructor আর course থাকে। একজন student অনেক course নিতে পারে (Many to Many, `enrollments` table এর মাধ্যমে)।

## Common Problems

| সমস্যা | সমাধান |
|---|---|
| `'mysql' is not recognized` | উপরের "Windows PATH" অংশ দেখো |
| `Access denied for user 'root'` | Password ভুল। Install এর সময় দেওয়া password দাও |
| `Can't connect to local MySQL server` | Server চালু নেই। Windows এ `Services` খুলে MySQL/MariaDB service Start করো |
| Port 3306 in use | MySQL আর MariaDB দুটোই চালু। একটা বন্ধ করো |

## Video Guide

- Bro Code, MySQL Full Course (install সহ): https://classcentral.com/classroom/youtube-mysql-full-course-2023-120772
- freeCodeCamp MySQL install: https://www.youtube.com/watch?v=ER8oKX5myE0&t=467s

## পরের Step

➡️ [01-concepts](../01-concepts)