# BookMyShow - Database Design Project

## 1. Overview

This project provides a normalized and scalable database schema for a simplified BookMyShow-like application. The design focuses on efficiently managing movie listings, showtimes, and theatre information. The schema is designed to be robust, reducing data redundancy and ensuring data integrity through the use of primary and foreign keys.

This documentation explains the entity relationships, provides a detailed breakdown of each table's schema, and includes clear instructions for setting up and populating the database.

## 2. Features

The current schema supports the following core functionalities:
- Storing multiple theatres and their locations.
- Storing details for each screen within a theatre, including its technology.
- Storing core movie information (title, certification) separately from its release versions.
- Handling multiple versions of a single movie (e.g., Hindi 2D, English 3D, Telugu IMAX).
- Scheduling specific movie versions on specific screens at various times.

## 3. Entity-Relationship (ER) Diagram

The following text-based diagram illustrates the relationships between the tables. It uses crow's foot notation (`o<` represents "many", `||` represents "one").

```
  [Theatres] ||---o< [Screens]
      |
      |
[Movies] ||---o< [MovieVersions] o<---|| [Shows] ||---o< [Screens]

```

**Explanation of Relationships:**
- **One-to-Many:** One `Theatre` can have many `Screens`.
- **One-to-Many:** One `Movie` can have many `MovieVersions`.
- **Many-to-Many (resolved):** The `Shows` table acts as a junction table, resolving the many-to-many relationship between `MovieVersions` and `Screens`. One `MovieVersion` can be shown in many `Shows`, and one `Screen` can have many `Shows`.

## 4. Detailed Database Schema

The database is named `bookmyshow_db`. It consists of the following five tables:

### 4.1. `Theatres`
Stores information about the physical cinema locations.

| Column Name      | Data Type       | Constraints                   | Description                                  |
|------------------|-----------------|-------------------------------|----------------------------------------------|
| `theatre_id`     | `INT`           | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each theatre.          |
| `theatre_name`   | `VARCHAR(255)`  | `NOT NULL`                    | The official name of the theatre (e.g., "PVR: Nexus"). |
| `city`           | `VARCHAR(100)`  | `NOT NULL`                    | The city where the theatre is located.       |
| `address`        | `VARCHAR(255)`  |                               | The full street address of the theatre.      |

### 4.2. `Movies`
Stores the core, immutable information about a film.

| Column Name      | Data Type       | Constraints                   | Description                               |
|------------------|-----------------|-------------------------------|-------------------------------------------|
| `movie_id`       | `INT`           | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each movie.         |
| `title`          | `VARCHAR(255)`  | `NOT NULL`                    | The official title of the movie.          |
| `certification`  | `VARCHAR(10)`   |                               | The age rating (e.g., 'U', 'UA', 'A').    |
| `duration_minutes` | `INT`           |                               | The movie's runtime in minutes.           |

### 4.3. `MovieVersions`
Stores the various release formats (language and type) for a single movie.

| Column Name        | Data Type      | Constraints                         | Description                                  |
|--------------------|----------------|-------------------------------------|----------------------------------------------|
| `movie_version_id` | `INT`          | `PRIMARY KEY`, `AUTO_INCREMENT`     | Unique identifier for this specific version. |
| `movie_id`         | `INT`          | `FOREIGN KEY` -> `Movies(movie_id)` | Links to the core movie.                   |
| `language`         | `VARCHAR(50)`  | `NOT NULL`                          | The audio language of this version.        |
| `format`           | `VARCHAR(10)`  | `NOT NULL`                          | The viewing format (e.g., '2D', '3D', 'IMAX'). |

### 4.4. `Screens`
Stores details about individual auditoriums within a theatre.

| Column Name      | Data Type       | Constraints                       | Description                                |
|------------------|-----------------|-----------------------------------|--------------------------------------------|
| `screen_id`      | `INT`           | `PRIMARY KEY`, `AUTO_INCREMENT`   | Unique identifier for each screen.         |
| `theatre_id`     | `INT`           | `FOREIGN KEY` -> `Theatres(theatre_id)` | Links to the theatre this screen belongs to. |
| `screen_name`    | `VARCHAR(100)`  | `NOT NULL`                        | The name of the screen (e.g., "Audi 1").   |
| `technology`     | `VARCHAR(255)`  |                                   | Special features (e.g., "4K Dolby 7.1").   |
| `capacity`       | `INT`           |                                   | The total number of seats in the screen.   |

### 4.5. `Shows`
The central table that schedules a specific movie version on a specific screen at a given date and time.

| Column Name        | Data Type      | Constraints                             | Description                                 |
|--------------------|----------------|-----------------------------------------|---------------------------------------------|
| `show_id`          | `INT`          | `PRIMARY KEY`, `AUTO_INCREMENT`         | Unique identifier for each show.            |
| `movie_version_id` | `INT`          | `FOREIGN KEY` -> `MovieVersions(id)`  | Links to the movie version being shown.   |
| `screen_id`        | `INT`          | `FOREIGN KEY` -> `Screens(screen_id)`   | Links to the screen where the show is.    |
| `show_date`        | `DATE`         | `NOT NULL`                              | The date of the screening.                  |
| `start_time`       | `TIME`         | `NOT NULL`                              | The start time of the screening.            |
| `price_per_seat`   | `DECIMAL(8, 2)`| `NOT NULL`                              | The price for a single seat for this show.  |

## 5. Setup and Usage

Follow these steps to set up and use the database.

### Prerequisites

- A running MySQL Server instance.
- A MySQL client, such as the command-line client or MySQL Workbench.

### Installation

1.  **Clone the Repository (if applicable)**
    ```shell
    git clone <repository-url>
    cd BookMyShow-Database-Model
    ```

2.  **Create the Database and Schema**
    Run the `01_schema.sql` script. This will create the `bookmyshow_db` database and all the required tables. You will be prompted for your MySQL password.
    ```shell
    mysql -u your_username -p < db/01_schema.sql
    ```

3.  **Seed the Database with Sample Data**
    Run the `02_seeds.sql` script to populate the tables with the sample data provided in the case study.
    ```shell
    mysql -u your_username -p < db/02_seeds.sql
    ```
    The database is now ready to be queried.

4. **Perfrom an SQl Query to list all the shows on a given date at a given theater  along with their respective show timings**
    Run the `03_queries.sql` script for the above query result.
    ```shell
    mysql -u your_username -p < db/03_queries.sql
    ```
<!-- ## 6. Example Query

This query solves the problem statement from P2: "Write a query to list down all the shows on a given date at a given theatre along with their respective show timings."

```sql
-- List all shows at 'PVR: Nexus' on April 25, 2025
SELECT
    m.title,
    m.certification,
    mv.language,
    mv.format,
    s.show_date,
    s.start_time,
    sc.technology
FROM Shows s
JOIN MovieVersions mv ON s.movie_version_id = mv.movie_version_id
JOIN Movies m ON mv.movie_id = m.movie_id
JOIN Screens sc ON s.screen_id = sc.screen_id
JOIN Theatres t ON sc.theatre_id = t.theatre_id
WHERE
    t.theatre_name = 'PVR: Nexus' AND s.show_date = '2025-04-25'
ORDER BY
    m.title,
    s.start_time;
```
You can find this and other queries in the `db/03_queries.sql` file. -->

## 7. Project File Structure

```
.
├── db/
│   ├── 01_schema.sql         # Defines the table structures (CREATE TABLE)
│   ├── 02_seeds.sql          # Inserts the sample data (INSERT INTO)
│   └── 03_queries.sql        # Contains example SELECT queries
└── README.md                 # This documentation file
```