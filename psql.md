# Psql

`psql` is the PostgreSQL CLI client used to connect and interact with a PostgreSQL server.

It creates connections using a set of connection parameters:

- Host
- Port
- User (Role)
- Database
- Authentication method

The general syntax is:

```bash
psql [OPTIONS]
````

or using a connection string:

```bash
psql "postgresql://user:password@host:port/database"
```

Example:

```bash
psql "postgresql://app_user:password@localhost:5432/my_database"
```

---

# The Connection Model

A PostgreSQL server contains roles and databases.

Example:

```
PostgreSQL Server
│
├── Role: postgres
├── Role: admin_user
├── Role: app_user
│
├── Database: production_db
├── Database: development_db
├── Database: testing_db
└── Database: analytics_db
```

---

# Roles and Databases

Roles and databases are separate PostgreSQL objects.

## Role

A **role** represents a PostgreSQL user account.

Example:

```
Role:
app_user
```

A role is responsible for:

* Authentication
* Permissions
* Ownership
* Access control

---

## Database

A **database** stores application data.

Example:

```
Database:
production_db
```

A database contains:

* Tables
* Schemas
* Views
* Functions
* Data

---

## Relationship Between Roles and Databases

A role can:

* Own databases
* Have permissions on databases
* Access multiple databases

Example:

```
Role:
app_user

Permissions:

├── Database: production_db  (OWNER)
├── Database: development_db (READ + WRITE)
└── Database: analytics_db   (READ)
```

A database name does not need to match a role name.

Valid:

```
Role:
app_user

Databases:

├── shop_db
├── analytics_db
└── inventory_db
```

Not required:

```
Role:
app_user

Database:
app_user
```

---

# Connection Parameters

A PostgreSQL connection is usually defined by:

```
Host
 |
Port
 |
User
 |
Database
```

Example:

```bash
psql -h localhost -p 5432 -U app_user -d production_db
```

Means:

```
Host:
localhost

Port:
5432

User:
app_user

Database:
production_db
```

---

# Flags

## `-U` — User / Role

Specifies the PostgreSQL role used for authentication.

Example:

```bash
psql -U app_user
```

Means:

```
Connect as PostgreSQL role:
app_user
```

Important:

The PostgreSQL role is different from the Linux system user.

Example:

Linux user:

```
developer
```

PostgreSQL role:

```
app_user
```

They are separate accounts.

---

## `-d` — Database

Specifies the database to connect to.

Example:

```bash
psql -U app_user -d production_db
```

Means:

```
User:
app_user

Database:
production_db
```

If `-d` is not provided, `psql` assumes:

```
database name = username
```

Example:

```bash
psql -U app_user
```

PostgreSQL tries:

```
Database:
app_user
```

If the database does not exist:

```
FATAL:
database "app_user" does not exist
```

---

## `-h` — Host

Specifies the PostgreSQL server address.

Example:

```bash
psql -h localhost
```

Uses a TCP/IP connection.

Other examples:

```bash
psql -h 192.168.1.100
```

```bash
psql -h database.example.com
```

Without `-h`, PostgreSQL uses a local Unix socket:

```
/var/run/postgresql/.s.PGSQL.5432
```

---

## `-p` — Port

Specifies the PostgreSQL server port.

The default port is:

```
5432
```

Example:

```bash
psql -p 5433
```

Connects to:

```
localhost:5433
```

---

## `-W` — Force Password Prompt

Forces `psql` to ask for a password.

Example:

```bash
psql -U app_user -W
```

Output:

```
Password:
```

---

## `-w` — Disable Password Prompt

Prevents `psql` from asking for a password.

Useful for automated scripts.

Example:

```bash
psql -U app_user -w
```

---

## `-c` — Execute SQL Command

Runs an SQL command and exits.

Example:

```bash
psql -U app_user -d production_db -c "SELECT version();"
```

Equivalent to:

```sql
SELECT version();
```

inside the PostgreSQL shell.

---

## `-f` — Execute SQL File

Executes SQL commands from a file.

Example:

```bash
psql -U app_user -d production_db -f schema.sql
```

Useful for:

* Database initialization
* Migrations
* Restoring backups

---

## `-l` — List Databases

Displays all databases.

Example:

```bash
psql -l
```

Equivalent inside `psql`:

```sql
\l
```

---

# Authentication Methods

PostgreSQL supports multiple authentication methods.

Authentication rules are configured in:

```
pg_hba.conf
```

Common methods:

---

# Peer Authentication

Used mainly for local Unix socket connections.

Example:

```bash
psql -U app_user
```

Authentication flow:

```
Linux User
     |
     v
PostgreSQL Role
```

The Linux username must match the PostgreSQL role.

Example:

Linux:

```
developer
```

PostgreSQL:

```
developer
```

Works.

Example:

Linux:

```
developer
```

PostgreSQL:

```
app_user
```

Fails.

---

# Password Authentication

Usually used with TCP connections.

Example:

```bash
psql -h localhost -U app_user
```

Authentication flow:

```
localhost
    |
    v
TCP Connection
    |
    v
Password Verification
    |
    v
PostgreSQL Role
```

---

# Useful Psql Commands

After connecting, `psql` provides special commands starting with `\`.

These are called **meta-commands**.

---

## Show Help

```sql
\?
```

Shows all available `psql` commands.

---

## SQL Command Help

```sql
\h
```

Example:

```sql
\h CREATE TABLE
```

---

## List Databases

```sql
\l
```

---

## Connect to Another Database

```sql
\c database_name
```

Example:

```sql
\c production_db
```

---

## List Tables

```sql
\dt
```

---

## Describe a Table

```sql
\d table_name
```

Example:

```sql
\d users
```

---

## List Roles

```sql
\du
```

---

## Quit PostgreSQL

```sql
\q
```

---

# Example Connection

Connect to a database using a PostgreSQL role:

```bash
psql -h localhost -p 5432 -U app_user -d production_db
```

Connection process:

```
1. Find server
        |
        v
   localhost

2. Connect port
        |
        v
   5432

3. Authenticate user
        |
        v
   app_user

4. Select database
        |
        v
   production_db

5. Start session
```
