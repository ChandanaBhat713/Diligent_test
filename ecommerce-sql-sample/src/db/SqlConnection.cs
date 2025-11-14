using System;
using System.Data.SqlClient;

namespace EcommerceSqlSample.Db
{
    public class SqlConnectionManager
    {
        private readonly string _connectionString;

        public SqlConnectionManager(string connectionString)
        {
            _connectionString = connectionString;
        }

        public SqlConnection OpenConnection()
        {
            var connection = new SqlConnection(_connectionString);
            connection.Open();
            return connection;
        }

        public void CloseConnection(SqlConnection connection)
        {
            if (connection != null && connection.State == System.Data.ConnectionState.Open)
            {
                connection.Close();
            }
        }
    }
}