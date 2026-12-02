import java.sql.*;

public class Jdbc {
    static void main() throws SQLException {

        String url = "jdbc:mysql://localhost:3307/vetclinic";
        String user = "root";
        String password = System.getenv("DB_PASSWORD");

        String sql = "SELECT * FROM pet";

        try (
                Connection connection = DriverManager.getConnection(url, user, password);
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet result = statement.executeQuery()
        ) {
            while (result.next()) {
                System.out.println(result.getString("pet_name"));
            }
        }
    }
}