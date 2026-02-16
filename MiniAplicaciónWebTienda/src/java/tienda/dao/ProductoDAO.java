package tienda.dao;

import tienda.db.DataBase;
import tienda.model.Producto;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {

    private static String escapeSql(String s) {
        if (s == null) return "";
        return s.replace("'", "''").trim();
    }

    public boolean insertar(String nombre, BigDecimal precio, int stock) throws SQLException {
        if (nombre == null || nombre.trim().isEmpty()) return false;
        if (precio == null || precio.compareTo(BigDecimal.ZERO) <= 0) return false;
        if (stock < 0) return false;

        String n = escapeSql(nombre);
        String sql = "INSERT INTO productos(nombre, precio, stock) VALUES ('"
                + n + "', " + precio.toPlainString() + ", " + stock + ")";

        try (Connection con = DataBase.getConnection();
             Statement st = con.createStatement()) {
            return st.executeUpdate(sql) == 1;
        }
    }

    public List<Producto> listarTodos() throws SQLException {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, precio, stock FROM productos ORDER BY id DESC";

        try (Connection con = DataBase.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Producto p = new Producto(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getBigDecimal("precio"),
                        rs.getInt("stock")
                );
                lista.add(p);
            }
        }
        return lista;
    }
}
