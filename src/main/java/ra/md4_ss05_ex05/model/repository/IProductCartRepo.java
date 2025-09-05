package ra.md4_ss05_ex05.model.repository;

import org.springframework.stereotype.Repository;
import ra.md4_ss05_ex05.model.entity.ProductCart;

import java.util.List;
@Repository
public interface IProductCartRepo {
    List<ProductCart> findAll();
    void updateProductCart(int productId, int quantity);
    boolean isProductCartExist(int productId);
    int countProductCart();
    float totalProductCart();
    boolean deleteProductCart(int productId);
}
