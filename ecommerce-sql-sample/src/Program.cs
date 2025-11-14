using System;

namespace EcommerceSqlSample
{
    class Program
    {
        static void Main(string[] args)
        {
            // Initialize the database connection
            using (var connection = new SqlConnection())
            {
                connection.Open();

                // Here you can execute queries or interact with the database
                Console.WriteLine("Database connection established.");

                // Example: Call a method to execute a query
                // ExecuteSampleQueries(connection);
            }

            Console.WriteLine("Press any key to exit...");
            Console.ReadKey();
        }

        // Example method to execute queries
        // private static void ExecuteSampleQueries(SqlConnection connection)
        // {
        //     // Implement query execution logic here
        // }
    }
}