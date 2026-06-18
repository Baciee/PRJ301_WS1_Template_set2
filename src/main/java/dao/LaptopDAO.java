package dao;

import db.DBContext;
import model.Laptop;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LaptopDAO extends DBContext {
    
    // Lấy tất cả laptop, sắp xếp theo giá tăng dần
    public List<Laptop> findAll() {
        List<Laptop> list = new ArrayList<>();
        // Đã sửa 'Laptops' thành 'laptop'
        String sql = "SELECT * FROM laptop ORDER BY price ASC"; 
        try {
            ResultSet rs = executeSelectQuery(sql, null);
            while (rs.next()) {
                list.add(new Laptop(
                    rs.getInt("id"), 
                    rs.getString("brand"), 
                    rs.getString("model"), 
                    rs.getInt("release_year"), 
                    rs.getDouble("price"), 
                    rs.getInt("quantity")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    // Tìm 1 laptop theo ID để hiển thị lúc xóa
    public Laptop findById(int id) {
        String sql = "SELECT * FROM laptop WHERE id = ?";
        try {
            ResultSet rs = executeSelectQuery(sql, new Object[]{id});
            if (rs.next()) {
                return new Laptop(rs.getInt("id"), rs.getString("brand"), rs.getString("model"), 
                                  rs.getInt("release_year"), rs.getDouble("price"), rs.getInt("quantity"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Thêm mới
    public int insert(Laptop lap) {
        // Đã sửa 'Laptops' thành 'laptop'
        String sql = "INSERT INTO laptop (brand, model, release_year, price, quantity) VALUES (?, ?, ?, ?, ?)";
        try {
            return executeQuery(sql, new Object[]{lap.getBrand(), lap.getModel(), lap.getReleaseYear(), lap.getPrice(), lap.getQuantity()});
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Xóa
    public int delete(int id) {
        String sql = "DELETE FROM laptop WHERE id = ?";
        try {
            return executeQuery(sql, new Object[]{id});
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}