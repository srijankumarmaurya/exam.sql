<div align="center">

<!-- Animated Hero Banner (local SVG — works offline & on GitHub) -->
<img src="assets/banner.svg" alt="Event Management System Animated Banner" width="100%" />

<br />

# 🎟️ Event Management System

**A normalized MySQL 8.0+ relational database engineered for end-to-end event booking, payment tracking, and real-time SQL revenue analytics.**

<p>
  <img src="https://img.shields.io/badge/MySQL-8.0.16%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL 8.0.16+" />
  <img src="https://img.shields.io/badge/SQL-Analytics_%26_OLTP-8B5CF6?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL Analytics & OLTP" />
  <img src="https://img.shields.io/badge/Schema-6_Normalized_Tables-10B981?style=for-the-badge&logo=tablecheck&logoColor=white" alt="6 Normalized Tables" />
  <img src="https://img.shields.io/badge/Queries-12_Suites-F59E0B?style=for-the-badge&logo=gnubash&logoColor=white" alt="12 Query Suites" />
  <img src="https://img.shields.io/badge/License-MIT-EC4899?style=for-the-badge" alt="MIT License" />
</p>

<p>
  <a href="#-project-description"><b>Overview</b></a> &nbsp;•&nbsp;
  <a href="#-features"><b>Features</b></a> &nbsp;•&nbsp;
  <a href="#-technologies-used"><b>Tech Stack</b></a> &nbsp;•&nbsp;
  <a href="#-how-to-run--installation"><b>Installation</b></a> &nbsp;•&nbsp;
  <a href="#-project-structure"><b>Structure</b></a> &nbsp;•&nbsp;
  <a href="#-output"><b>Output</b></a> &nbsp;•&nbsp;
  <a href="#-developer"><b>Developer</b></a>
</p>

</div>

<img src="assets/divider.svg" alt="" width="100%" />

## 📖 Project Description

The **Event Management System** models the complete operational lifecycle of live events inside a single, clean, constraint-hardened MySQL database (`event_management`). From **venue discovery** and **organizer assignment** to **attendee booking**, **payment reconciliation**, and **executive revenue intelligence**, every relationship is enforced at the database layer so invalid states are impossible by design.

> **Why this project stands out:** Instead of stopping at basic `CREATE` and `SELECT` statements, it pairs a **3NF-inspired 6-table schema** with **12 progressive SQL query suites** — spanning full CRUD cycles, all join variants (including a MySQL `FULL OUTER JOIN` emulation), correlated subqueries, `CASE`-driven demand forecasting, and **MySQL 8.0 window functions** for cumulative sales and revenue ranking.

### ⚡ At-a-Glance Snapshot (Sample Dataset)

| 🏛️ Venues | 🎫 Events | 👥 Attendees | 💰 Confirmed Revenue | 🪑 Total Capacity | 💳 Paid / Pending / Failed |
|:---:|:---:|:---:|:---:|:---:|:---:|
| **10** cities | **10** upcoming | **10** registered | **₹6,650.00** | **8,250** seats | **6** / **3** / **1** |

### 🔄 Animated Relational Data Pipeline

<div align="center">
  <img src="assets/lifecycle.svg" alt="Animated pipeline flowing from Venues and Organizers to Events, Tickets, Attendees, Payments, and Analytics" width="100%" />
</div>

<img src="assets/divider.svg" alt="" width="100%" />

## ✨ Features

Every feature below maps directly to executable SQL implemented in [`event_management.sql`](event_management.sql).

| # | Feature Module | Capabilities & Business Logic | Key SQL Constructs | Status |
|:-:|---|---|---|:---:|
| `01` | **🏛️ Venue & Capacity Control** | Tracks venue names, cities, and enforces positive seating limits across 10 major cities | `PRIMARY KEY`, `NOT NULL`, `CHECK (capacity > 0)` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `02` | **🧑‍💼 Organizers & Attendees Directory** | Manages organizer and attendee contact records with null-safe formatting and cleanup | `UPPER()`, `TRIM()`, `COALESCE()` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `03` | **📅 Event Scheduling & Seat Bounds** | Links events to venues & organizers while preventing negative prices or oversold seats | `FOREIGN KEY`, `CHECK (available_seats BETWEEN 0 AND total_seats)` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `04` | **🎟️ Smart Ticket Booking** | Blocks duplicate bookings for the same attendee & event; defaults new tickets to `Pending` | `UNIQUE (event_id, attendee_id)`, `DEFAULT`, `CHECK` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `05` | **💳 Payment Reconciliation** | Tracks `Success`, `Pending`, and `Failed` transactions with automatic timestamps | `TIMESTAMP`, `DEFAULT CURRENT_TIMESTAMP`, `CASE` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `06` | **🔁 Full Safe CRUD Cycle** | Inserts parent-first (`venue_id = 11`), searches, updates prices/statuses, and deletes child-first | `INSERT`, `SELECT`, `UPDATE`, `DELETE` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `07` | **🔎 Filtering, Logic & Clauses** | City filters, top-5 revenue ranking, 7-day booking window, and boolean conditions | `WHERE`, `HAVING`, `LIMIT`, `AND`, `OR`, `NOT`, `LIKE`, `BETWEEN` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `08` | **📊 Aggregate KPI Engine** | Total revenue, average/min/max ticket pricing, and tie-aware most-attended events | `SUM()`, `COUNT()`, `AVG()`, `MAX()`, `MIN()`, `GROUP BY` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `09` | **🔗 Complete Join Matrix** | 6-table master view, unpaid ticket audit, empty events, and unmatched attendee detection | `INNER`, `LEFT`, `RIGHT`, `UNION` (emulated `FULL OUTER JOIN`) | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `10` | **🧠 Analytical Subqueries** | Identifies above-average revenue events, multi-event attendees, and top organizers (`> 3`) | Nested `SELECT`, `IN`, `HAVING`, `COUNT(DISTINCT ...)` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `11` | **🗓️ Date & Time Intelligence** | Monthly event distribution, live countdown (`days_remaining`), and formatted audit timestamps | `MONTH()`, `MONTHNAME()`, `DATEDIFF()`, `DATE_SUB()`, `DATE_FORMAT()` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |
| `12` | **🚀 Window Functions & Demand Tiers** | Revenue leaderboards, cumulative sales curves, running attendee counts, and demand badges | `RANK() OVER`, `SUM() OVER`, `COUNT() OVER (PARTITION BY)`, `CASE` | ![Ready](https://img.shields.io/badge/Implemented-10B981?style=flat-square) |

<img src="assets/divider.svg" alt="" width="100%" />

## 🧰 Technologies Used

| Category | Technology | Minimum Version | Role in Project |
|---|---|:---:|---|
| **Database Engine** | ![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white) **MySQL Server** | `8.0.16+` | Hosts database; enforces `CHECK` constraints and executes Window Functions |
| **Query Language** | ![SQL](https://img.shields.io/badge/SQL-8B5CF6?style=flat-square&logo=postgresql&logoColor=white) **ANSI / MySQL SQL** | `SQL:2011+` | DDL schema, DML CRUD operations, joins, subqueries, and analytical reporting |
| **Database Clients** | ![Workbench](https://img.shields.io/badge/MySQL_Workbench-00758F?style=flat-square&logo=mysql&logoColor=white) **Workbench / CLI** | Latest | Executes scripts interactively or outputs formatted tables in terminal |
| **Container Option** | ![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white) **Docker** *(optional)* | `20+` | Zero-install local MySQL 8.0 sandbox environment |
| **Visualization** | ![SVG](https://img.shields.io/badge/Animated_SVG-EC4899?style=flat-square&logo=svg&logoColor=white) **Custom Animated SVG** | SVG 1.1 / SMIL | Offline-safe motion graphics (banner, pipeline flow, analytics dashboard, footer) |
| **Documentation** | ![Markdown](https://img.shields.io/badge/Markdown_%2B_Mermaid-0F172A?style=flat-square&logo=markdown&logoColor=white) **Markdown & Mermaid** | GFM | Structured docs, collapsible outputs, and live Entity-Relationship diagram |

> [!TIP]
> **Why MySQL 8.0.16+ specifically?** Versions before `8.0.16` parse and silently ignore `CHECK` constraints, and versions before `8.0` do not support Window Functions (`RANK() OVER`, `SUM() OVER`).

<img src="assets/divider.svg" alt="" width="100%" />

## 🚀 How to Run & Installation

> [!WARNING]
> **Destructive Reset Notice:** Line 5 of `event_management.sql` runs `DROP DATABASE IF EXISTS event_management;` to guarantee a clean, repeatable setup. Back up any custom data before re-running.

### 1️⃣ Prerequisites

- Install **[MySQL Server 8.0.16+](https://dev.mysql.com/downloads/mysql/)** (or use Docker below).
- Optional: **[MySQL Workbench](https://dev.mysql.com/downloads/workbench/)** for visual table inspection.

### 2️⃣ Clone or Download the Repository

```bash
git clone https://github.com/<your-username>/event-management-system.git
cd event-management-system
```

### 3️⃣ Run the Database Script (Choose One Method)

<details open>
<summary><b>Option A — MySQL CLI (Recommended for full table output)</b></summary>

```bash
mysql -u root -p --table < event_management.sql
```

Save all query results cleanly to `output.txt`:

```bash
mysql -u root -p --table < event_management.sql > output.txt
```

</details>

<details>
<summary><b>Option B — MySQL Workbench (GUI)</b></summary>

1. Open **MySQL Workbench** and connect to your local MySQL 8.0+ instance.
2. Go to **File → Open SQL Script…** and select `event_management.sql`.
3. Click the **⚡ Execute (Lightning Bolt)** icon to run the entire script.
4. Click **Refresh** in the **Schemas** panel to explore `event_management`.

</details>

<details>
<summary><b>Option C — Docker (Zero Local Install)</b></summary>

```bash
# Start a temporary MySQL 8.0 container
docker run --name ems-mysql -e MYSQL_ROOT_PASSWORD=root -d -p 3306:3306 mysql:8.0

# Wait ~15 seconds for startup, then run the script
docker exec -i ems-mysql mysql -u root -proot --table < event_management.sql
```

</details>

### 4️⃣ Verify Your Installation

```sql
USE event_management;
SHOW TABLES;
SELECT COUNT(*) AS total_events FROM Events;
SELECT SUM(amount_paid) AS total_revenue FROM Payments WHERE payment_status = 'Success';
```

Expected: `6` tables listed, `total_events = 10`, and `total_revenue = 6650.00`.

<img src="assets/divider.svg" alt="" width="100%" />

## 📁 Project Structure

```text
event-management-system/
├── assets/
│   ├── banner.svg              # Animated hero banner (orbiting DB glyph, glow & scanner)
│   ├── divider.svg             # Animated neon light-beam section divider
│   ├── lifecycle.svg           # Animated relational pipeline with moving data packets
│   ├── dashboard.svg           # Animated KPI & revenue dashboard preview
│   └── footer.svg              # Animated undulating wave footer
├── event_management.sql        # Full DDL schema, 60 seed rows, CRUD & 12 query suites
├── output.txt                  # Optional captured CLI output file
└── README.md                   # Complete animated project documentation
```

### 🧩 Entity-Relationship Diagram

```mermaid
erDiagram
    Venues ||--o{ Events : "hosts"
    Organizers ||--o{ Events : "manages"
    Events ||--o{ Tickets : "issues"
    Attendees ||--o{ Tickets : "books"
    Tickets ||--o{ Payments : "settled by"

    Venues {
        int venue_id PK
        varchar venue_name "NOT NULL"
        varchar location "NOT NULL"
        int capacity "CHECK > 0"
    }
    Organizers {
        int organizer_id PK
        varchar organizer_name "NOT NULL"
        varchar contact_email
        varchar phone_number
    }
    Attendees {
        int attendee_id PK
        varchar name "NOT NULL"
        varchar email
        varchar phone_number
    }
    Events {
        int event_id PK
        varchar event_name "NOT NULL"
        date event_date "NOT NULL"
        int venue_id FK
        int organizer_id FK
        decimal ticket_price "CHECK >= 0"
        int total_seats "CHECK > 0"
        int available_seats "CHECK 0..total_seats"
    }
    Tickets {
        int ticket_id PK
        int event_id FK "UNIQUE pair"
        int attendee_id FK "UNIQUE pair"
        date booking_date "NOT NULL"
        varchar status "Confirmed | Cancelled | Pending"
    }
    Payments {
        int payment_id PK
        int ticket_id FK
        decimal amount_paid "CHECK >= 0"
        varchar payment_status "Success | Failed | Pending"
        timestamp payment_date "DEFAULT NOW"
    }
```

### 🔐 Integrity & Constraint Rules

| Table | Primary Key | Foreign Key(s) | Business Rules Enforced |
|---|---|---|---|
| `Venues` | `venue_id` | — | `capacity > 0`, name & location required |
| `Organizers` | `organizer_id` | — | `organizer_name NOT NULL` |
| `Attendees` | `attendee_id` | — | `name NOT NULL` |
| `Events` | `event_id` | `venue_id`, `organizer_id` | `ticket_price >= 0`, `total_seats > 0`, `available_seats BETWEEN 0 AND total_seats` |
| `Tickets` | `ticket_id` | `event_id`, `attendee_id` | `UNIQUE (event_id, attendee_id)` (1 ticket/attendee/event), status enum check |
| `Payments` | `payment_id` | `ticket_id` | `amount_paid >= 0`, status defaults to `'Pending'`, auto-timestamped |

<img src="assets/divider.svg" alt="" width="100%" />

## 📺 Output

### 📊 Animated Analytics Dashboard Preview

<div align="center">
  <img src="assets/dashboard.svg" alt="Animated SQL output dashboard showing KPIs, Top 5 Revenue-Generating Events, and Cumulative Sales Curve" width="100%" />
</div>

All outputs below are computed directly from the 60 seeded rows in [`event_management.sql`](event_management.sql).

<details open>
<summary><b>💰 1. Revenue & Ticket Price KPI Summary</b></summary>

```text
+---------------+-----------+-----------+-----------+
| total_revenue | avg_price | max_price | min_price |
+---------------+-----------+-----------+-----------+
|       6650.00 |   1045.00 |   2000.00 |    300.00 |
+---------------+-----------+-----------+-----------+
```

</details>

<details open>
<summary><b>🏆 2. Top 5 Revenue-Generating Events (<code>HAVING</code> + <code>ORDER BY</code> + <code>LIMIT</code>)</b></summary>

| Rank | event_name | total_revenue | Above Avg Sale (₹1,108.33)? |
|:---:|---|---:|:---:|
| 🥇 **1** | Tech Conference | ₹2,000.00 | ✅ Yes |
| 🥈 **2** | Music Concert | ₹1,500.00 | ✅ Yes |
| 🥉 **3** | Business Seminar | ₹1,000.00 | — |
| **4** | Wedding Expo | ₹800.00 | — |
| **5** | Sports Championship | ₹750.00 | — |

</details>

<details>
<summary><b>📈 3. Cumulative Ticket Sales Over Time (Window Function: <code>SUM() OVER</code>)</b></summary>

| payment_date | amount_paid | cumulative_sales |
|---|---:|---:|
| 2026-12-01 10:30:00 | 1500.00 | **1500.00** |
| 2026-12-02 11:00:00 | 2000.00 | **3500.00** |
| 2026-12-04 13:00:00 | 800.00 | **4300.00** |
| 2026-12-06 15:30:00 | 1000.00 | **5300.00** |
| 2026-12-08 17:10:00 | 750.00 | **6050.00** |
| 2026-12-09 18:00:00 | 600.00 | **6650.00** |

</details>

<details>
<summary><b>🔗 4. Full 6-Table Joined Master View</b></summary>

| ticket_id | name | event_name | venue_name | organizer_name | status | amount_paid |
|:---:|---|---|---|---|---|---:|
| 1 | Arjun Kumar | Music Concert | Grand Palace | Rahul Sharma | Confirmed | 1500.00 |
| 2 | Meera Patel | Tech Conference | Royal Convention Hall | Priya Patel | Confirmed | 2000.00 |
| 3 | Ravi Shah | Food Festival | City Auditorium | Amit Verma | Pending | 0.00 |
| 4 | Kavya Joshi | Wedding Expo | Green Garden Resort | Neha Shah | Confirmed | 800.00 |
| 5 | Dev Mehta | Dance Competition | Sunshine Banquet | Karan Mehta | Cancelled | 0.00 |
| 6 | Riya Desai | Business Seminar | Galaxy Event Center | Sneha Joshi | Confirmed | 1000.00 |
| 7 | Aakash Verma | Beach Festival | Ocean View Hall | Rohit Desai | Pending | 0.00 |
| 8 | Simran Singh | Sports Championship | Dreamland Arena | Pooja Singh | Confirmed | 750.00 |
| 9 | Nikhil Gupta | Cultural Festival | Lotus Convention Center | Vikas Gupta | Confirmed | 600.00 |
| 10 | Isha Rao | Fashion Show | Silver Star Hall | Anjali Rao | Pending | 0.00 |

</details>

<details>
<summary><b>⏳ 5. Booked Tickets Without Completed Payment (<code>LEFT JOIN</code> Audit)</b></summary>

| name | ticket_id | payment_status |
|---|---:|---|
| Ravi Shah | 3 | `NULL` |
| Aakash Verma | 7 | `NULL` |
| Isha Rao | 10 | `NULL` |

> `NULL` indicates no matching row with `payment_status = 'Success'` was found.

</details>

<details>
<summary><b>🪑 6. Events Without Active Attendees (<code>RIGHT JOIN</code>) & Demand Tiers (<code>CASE</code>)</b></summary>

**Events with zero non-cancelled attendees:**

| event_name | Reason |
|---|---|
| Dance Competition | Only booking (`ticket_id = 5`) is marked `Cancelled` |

**Demand Classification (sample):**

> All 10 seeded events currently retain **87.5% – 93.3%** of seats available, placing them in the `Low Demand` category (`> 50%` available).

</details>

<details>
<summary><b>🗓️ 7. Upcoming City Filter & Last-7-Days Bookings (evaluated on <code>2026-12-22</code>)</b></summary>

- **Upcoming event in Ahmedabad:** `Tech Conference` (`2027-02-10`)
- **December event with > 50% seats available:** `Music Concert` (`2026-12-25`, 900/1000 seats free)
- **Attendees booked in the last 7 days (`2026-12-15` to `2026-12-22`):** `Nikhil Gupta` (`2026-12-15`)
- **Total unique months with events:** `10` (1 event/month: Dec 2026, Feb–Oct 2027)

</details>

<img src="assets/divider.svg" alt="" width="100%" />

## 🙋 Developer

<div align="center">

<!-- Replace "Your Name" and the placeholder links below with your actual details -->
### 👨‍💻 **Your Name**

*Database Designer & SQL Developer*

<p>
  <a href="https://github.com/your-username">
    <img src="https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
  </a>
  <a href="https://linkedin.com/in/your-username">
    <img src="https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" />
  </a>
  <a href="mailto:your-email@example.com">
    <img src="https://img.shields.io/badge/Email-Contact_Me-EA4335?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" />
  </a>
</p>

<br />

<img src="assets/footer.svg" alt="Animated footer wave — Crafted with SQL precision" width="100%" />

</div>
