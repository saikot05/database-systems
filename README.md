# Database Systems: Zero to Hero 🗄️

> একদম basic থেকে advanced পর্যন্ত Database Systems শেখার একটি complete repository। Theory, SQL practice আর exercises, সব এক জায়গায়।
>
> A complete learning repository for Database Systems, from absolute basics to advanced topics. Theory, SQL practice, and exercises in one place.

**Language:** বাংলা + English 
**Database used:** MySQL / MariaDB (syntax প্রায় same)
**Syllabus:** University Database Systems course (ER, Normalization, Relational Model, SQL, Concurrency Control, Recovery, Advanced DBMS) এর সাথে মেলানো।

---

## কীভাবে শিখবে? (How to use this repo)

প্রতিটি topic folder এ একই pattern:

| File | কী আছে |
|---|---|
| `theory.md` | Books + online + YouTube থেকে মেলানো master theory, শেষে video link |
| `practice.sql` | Run করার মতো SQL code, comment সহ |
| `exercises.md` | নিজে করার প্রশ্ন, শেষে solution |

**Study order:** `00` থেকে শুরু করে `12` পর্যন্ত ক্রমানুসারে যাও। আগে `theory.md` পড়ো আর video দেখো, তারপর `practice.sql` নিজের machine এ run করো, শেষে `exercises.md` solve করো।

---

## Roadmap (Progress Tracker)

| # | Topic | Status |
|---|---|---|
| 00 | [Setup (MySQL/MariaDB + sample database)](00-setup) | ⬜ In progress |
| 01 | [Concepts of Database Systems](01-concepts) | ⬜ Planned |
| 02 | [Relational Model and Keys](02-relational-model) | ⬜ Planned |
| 03 | [SQL Basics (DDL, DML, SELECT)](03-sql-basics) | ⬜ Planned |
| 04 | [ER Modeling and EER](04-er-modeling) | ⬜ Planned |
| 05 | [Functional Dependency and Normalization](05-normalization) | ⬜ Planned |
| 06 | [Relational Algebra and Calculus](06-relational-algebra) | ⬜ Planned |
| 07 | [Advanced SQL (Joins, Subqueries, Views, Indexes)](07-advanced-sql) | ⬜ Planned |
| 08 | [Stored Procedures and Triggers](08-procedures-triggers) | ⬜ Planned |
| 09 | [Transactions and ACID](09-transactions) | ⬜ Planned |
| 10 | [Concurrency Control](10-concurrency-control) | ⬜ Planned |
| 11 | [Recovery System](11-recovery) | ⬜ Planned |
| 12 | [Advanced DBMS (NoSQL, Distributed, DW, Security, Tuning)](12-advanced-dbms) | ⬜ Planned |
| - | [Projects](projects) | ⬜ Planned |
| - | [Resources](resources) | ⬜ Planned |

---

## Quick Start

```bash
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>

# MySQL/MariaDB install করার পর:
mysql -u root -p < 00-setup/sample_db.sql
```

বিস্তারিত: [00-setup/README.md](00-setup/README.md)

---

## Main Books

- *Database System Concepts*, Silberschatz, Korth, Sudarshan
- *Fundamentals of Database Systems*, Elmasri, Navathe
- *Database Management Systems*, Ramakrishnan, Gehrke

## Contributing

ভুল পেলে বা নতুন example যোগ করতে চাইলে Issue বা Pull Request ।