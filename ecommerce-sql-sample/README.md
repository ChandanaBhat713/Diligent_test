# E-commerce SQL Sample Project

This project is a sample e-commerce application that demonstrates how to set up a SQL Server database for managing products, categories, customers, and orders. It includes the necessary SQL scripts for creating tables, indexes, and seeding data, as well as a set of queries for retrieving information from the database.

## Project Structure

```
ecommerce-sql-sample
├── db
│   ├── schema
│   │   ├── 01_create_tables.sql      # SQL statements to create necessary tables
│   │   ├── 02_create_indexes.sql      # SQL statements to create indexes for performance
│   │   └── 03_seed_data.sql           # SQL statements to insert sample data
│   ├── deploy
│   │   ├── deploy_sqlserver.sql       # SQL commands to deploy the database schema
│   │   └── docker-compose.yml          # Docker Compose configuration for SQL Server
│   └── queries
│       └── ecommerce_queries.sql       # SQL queries for data retrieval and analysis
├── src
│   ├── models
│   │   ├── Product.cs                  # Class representing a product
│   │   ├── Category.cs                 # Class representing a product category
│   │   ├── Customer.cs                 # Class representing a customer
│   │   ├── Order.cs                    # Class representing an order
│   │   └── OrderItem.cs                # Class representing an item in an order
│   ├── db
│   │   └── SqlConnection.cs            # Class for managing SQL Server connection
│   └── Program.cs                      # Entry point of the application
├── .gitignore                          # Files and directories to ignore in version control
└── README.md                           # Documentation for the project
```

## Setup Instructions

1. **Clone the Repository**
   Clone this repository to your local machine using:
   ```
   git clone <repository-url>
   ```

2. **Set Up SQL Server**
   You can set up a SQL Server instance using Docker. Navigate to the `db/deploy` directory and run:
   ```
   docker-compose up -d
   ```

3. **Deploy the Database**
   Execute the SQL scripts in the following order to create the database schema and seed data:
   - `01_create_tables.sql`
   - `02_create_indexes.sql`
   - `03_seed_data.sql`
   You can run these scripts using a SQL Server management tool or through the command line.

4. **Run the Application**
   Navigate to the `src` directory and run the application. Ensure that the connection string in `SqlConnection.cs` is correctly configured to connect to your SQL Server instance.

## Usage Guidelines

- Use the `ecommerce_queries.sql` file to explore various queries that can be executed against the database.
- Modify the seed data in `03_seed_data.sql` to test different scenarios.
- Extend the models in the `src/models` directory as needed to accommodate additional features.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.