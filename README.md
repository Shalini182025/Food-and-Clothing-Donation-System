# Food Wastage Management System

Food Wastage Management is a Java web application for connecting donors, hotels, orphanages, and delivery volunteers. It supports food and clothing donations, orphanage requests, payment tracking, delivery allocation, request status tracking, reviews, and basic sentiment analysis.

## Features

- Donor, hotel, orphanage, delivery volunteer, and administrator portals
- Food and clothing donation registration
- Requests for food, clothing, and money
- Volunteer/delivery assignment and status updates
- Location and route information
- Donor and orphanage account/balance management
- Payment processing and QR code display
- Hotel and user review collection
- Sentiment review analysis using SentiWordNet
- Automated expiry/scheduler jobs

## Technology Stack

- Java 8
- JSP and Java Servlets
- Apache Ant
- Apache Tomcat
- MySQL
- Bootstrap 5 and Font Awesome
- JDBC

## Project Structure

- `src/java/` - Servlet and application Java source files
- `src/conf/META-INF/context.xml` - Application context configuration
- `web/` - JSP pages, static resources, and the web entry point
- `lib/` - Third-party JAR dependencies
- `database/schema.sql` - schema-only database setup; contains no user records
- `SentiWordNet_3.0.0_20130122.txt` - Sentiment word dictionary
- `build.xml` - Apache Ant build script
- `nbproject/` - NetBeans project configuration

## Prerequisites

Install the following tools:

- JDK 8
- Apache Tomcat 8 or a compatible Java EE web container
- MySQL 5.5 or newer
- NetBeans IDE (recommended) or Apache Ant

## Database Setup

1. Start MySQL and create the application schema:

   ```text
   mysql -u root -p < database/schema.sql
   ```

   The schema contains table definitions only. The original database dump is intentionally excluded because it contains personal and account data. Register accounts through the application after setup.

2. Set these environment variables in the same environment that launches Tomcat:

   ```powershell
   $env:DB_URL = "jdbc:mysql://localhost:3306/food_wastage"
   $env:DB_USER = "your-database-user"
   $env:DB_PASSWORD = "your-database-password"
   $env:ADMIN_USER = "your-admin-username"
   $env:ADMIN_PASSWORD = "your-admin-password"
   $env:GOOGLE_MAPS_API_KEY = "your-restricted-maps-key"
   ```

   `DB_PASSWORD` is required. The Maps key is needed only for pages that use Google Maps; restrict it to the required APIs and application origins.

## Running the Project in NetBeans

1. Open NetBeans.
2. Choose **File > Open Project**.
3. Select this project directory.
4. Configure an Apache Tomcat server under **Tools > Servers**.
5. Verify the JDK is set to Java 8.
6. Right-click the project and choose **Run**.

The application entry page is `web/index.jsp`.

## Running with Apache Ant

From the project directory:

```powershell
ant clean
ant dist
```

Deploy the generated WAR file from the `dist/` directory to the Tomcat `webapps/` directory or through the Tomcat Manager.

To build and run in an IDE-managed Tomcat deployment, use:

```powershell
ant run
```

The WAR is named `food_wastage.war` by the project configuration.

## Local Verification

The Java sources build with `ant clean dist`. Deploy `dist/food_wastage.war` to Tomcat and open `/food_wastage/index.jsp`. Database-backed features require the environment variables above and a configured MySQL schema.

## Main Application Areas

- **Donor:** register, log in, upload food/clothing donations, donate money, and view responses
- **Hotel:** register, log in, upload surplus food, and view requests
- **Orphanage:** register, log in, request items or money, and track requests
- **Delivery volunteer:** register, log in, receive allocations, and update delivery status
- **Administrator:** manage users and delivery operations

## Configuration Notes

- Some review classes use a local SentiWordNet file path; update it if the project is moved.
- Uploaded files and images may require writable application directories or Tomcat deployment permissions.
- The project includes several MySQL connector JARs in `lib/`; the NetBeans configuration primarily references `mysql-connector-java-5.1.49.jar`.
- External Bootstrap and Font Awesome resources are loaded by CDN in JSP pages, so those pages need internet access for their full visual styling.

## Security Notice

This project is suitable for learning and local demonstration. Before production use, the code should also be updated to:

- Use password hashing
- Validate and sanitize all input
- Prevent SQL injection with parameterized queries
- Configure authentication and authorization consistently
- Store uploaded files safely outside executable directories

## Latest Verification Status

- `ant clean dist`: successful after moving database access to environment-based configuration
- Database-backed features require valid local environment variables
- The original SQL dump with seeded records is excluded from Git
