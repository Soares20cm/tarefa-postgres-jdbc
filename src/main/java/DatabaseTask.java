import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DatabaseTask {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/seu_banco";
        String user = "postgres";
        String password = "sua_senha";

        try (Connection conn = DriverManager.getConnection(url, user, password);
             Statement stmt = conn.createStatement()) {

            System.out.println("Conectado com sucesso!");

            stmt.executeUpdate(
                    "CREATE TABLE IF NOT EXISTS produto (" +
                            "id SERIAL PRIMARY KEY, " +
                            "nome VARCHAR(100) NOT NULL, " +
                            "preco DECIMAL(10,2) NOT NULL" +
                            ")"
            );
            System.out.println("Tabela 'produto' criada.");

            stmt.executeUpdate("ALTER TABLE produto ADD COLUMN IF NOT EXISTS quantidade INTEGER");
            System.out.println("Coluna 'quantidade' adicionada.");

            stmt.executeUpdate(
                    "INSERT INTO produto (nome, preco, quantidade) " +
                            "VALUES ('Notebook', 3500.00, 10)"
            );
            System.out.println("Produto inserido.");

            printProdutos(stmt, "Depois do INSERT");

            stmt.executeUpdate(
                    "UPDATE produto SET preco = 3200.00 " +
                            "WHERE nome = 'Notebook'"
            );
            System.out.println("Preco atualizado.");

            printProdutos(stmt, "Depois do UPDATE");

            stmt.executeUpdate(
                    "DELETE FROM produto WHERE nome = 'Notebook'"
            );
            System.out.println("Linha deletada.");

            printProdutos(stmt, "Depois do DELETE");

            stmt.executeUpdate("DROP TABLE produto");
            System.out.println("Tabela removida.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static void printProdutos(Statement stmt, String etapa) throws Exception {
        try (ResultSet rs = stmt.executeQuery("SELECT id, nome, preco, quantidade FROM produto ORDER BY id")) {
            System.out.println("--- " + etapa + " ---");

            while (rs.next()) {
                System.out.println(
                        "id=" + rs.getInt("id") +
                                ", nome=" + rs.getString("nome") +
                                ", preco=" + rs.getBigDecimal("preco") +
                                ", quantidade=" + rs.getInt("quantidade")
                );
            }
        }
    }
}
