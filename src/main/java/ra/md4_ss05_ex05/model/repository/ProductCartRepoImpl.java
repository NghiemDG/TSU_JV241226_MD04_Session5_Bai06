package ra.md4_ss05_ex05.model.repository;

import org.springframework.stereotype.Repository;
import ra.md4_ss05_ex05.model.entity.ProductCart;
import ra.md4_ss05_ex05.model.utils.ConnectionDB;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

@Repository
public class ProductCartRepoImpl implements IProductCartRepo {
    @Override
    public List<ProductCart> findAll() {
        Connection conn = null;
        CallableStatement cstmt = null;
        ResultSet rs = null;
        List<ProductCart> list = new ArrayList<ProductCart>();
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call getCartProducts()}");
            rs = cstmt.executeQuery();
            while (rs.next()) {
                ProductCart pc = new ProductCart();
                pc.setId(rs.getInt("id"));
                pc.setProductId(rs.getInt("productId"));
                pc.setQuantity(rs.getInt("quantity"));
                list.add(pc);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
        return list;
    }

    public boolean isProductCartExist(int productId) {
        Connection conn = null;
        CallableStatement cstmt = null;
        ResultSet rs = null;
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call isProductExist(?)}");
            cstmt.setInt(1, productId);
            rs = cstmt.executeQuery();
            if (rs.next()) {
                return true;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
        return false;
    }

    public void updateProductCart(int productId, int quantity) {
        Connection conn = null;
        CallableStatement cstmt = null;
        try {
            conn = ConnectionDB.getConnection();
            if (isProductCartExist(productId)) {
                cstmt = conn.prepareCall("{call updateQuantity(?, ?)}");

            } else {
                cstmt = conn.prepareCall("{call addToCart(?, ?)}");
            }
            cstmt.setInt(1, productId);
            cstmt.setInt(2, quantity);
            cstmt.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
    }

    public void postUpdateProductCart(int productId, int quantity) {
        Connection conn = null;
        CallableStatement cstmt = null;
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call postUpdateProductCart(?, ?)}");
            cstmt.setInt(1, productId);
            cstmt.setInt(2, quantity);
            cstmt.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
    }

    @Override
    public int countProductCart() {
        Connection conn = null;
        CallableStatement cstmt = null;
        ResultSet rs = null;
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call countCartProducts()}");
            rs = cstmt.executeQuery();
            if (rs.next()) {
                int count = rs.getInt(1);
                return count;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
        return 0;
    }

    @Override
    public float totalProductCart() {
        Connection conn = null;
        CallableStatement cstmt = null;
        ResultSet rs = null;
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call countCartProducts()}");
            rs = cstmt.executeQuery();
            if (rs.next()) {
                float total = rs.getFloat(2);
                return total;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
        return 0;
    }

    @Override
    public boolean deleteProductCart(int productId) {
        Connection conn = null;
        CallableStatement cstmt = null;
        try {
            conn = ConnectionDB.getConnection();
            cstmt = conn.prepareCall("{call deleteProduct(?)}");
            cstmt.setInt(1, productId);
            int rows = cstmt.executeUpdate();
            return rows > 0;
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
    }
}
