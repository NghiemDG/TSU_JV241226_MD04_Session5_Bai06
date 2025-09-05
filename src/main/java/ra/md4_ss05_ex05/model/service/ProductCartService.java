package ra.md4_ss05_ex05.model.service;

import org.springframework.stereotype.Service;
import ra.md4_ss05_ex05.model.entity.ProductCart;

import java.util.List;

@Service
public interface ProductCartService {
    List<ProductCart> getAllProductCart();
    void addProductCart(int productId, int quantity );
    int productCartCount();
    float totalProductCart();
    void postUpdateProductCart(int productId, int quantity);
    void deleteProductCart(int productId);
}
