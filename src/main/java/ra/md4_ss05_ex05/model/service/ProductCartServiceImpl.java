package ra.md4_ss05_ex05.model.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import ra.md4_ss05_ex05.model.entity.ProductCart;
import ra.md4_ss05_ex05.model.repository.ProductCartRepoImpl;

import java.util.List;
@Service
public class ProductCartServiceImpl implements ProductCartService {
    @Autowired
    ProductCartRepoImpl productCartRepo;
    @Override
    public List<ProductCart> getAllProductCart() {
        return productCartRepo.findAll();
    }

    @Override
    public void addProductCart(int productId, int quantity) {
        productCartRepo.updateProductCart(productId,quantity);
    }

    @Override
    public int productCartCount() {
        return productCartRepo.countProductCart();
    }

    @Override
    public float totalProductCart() {
        return productCartRepo.totalProductCart();
    }

    @Override
    public void postUpdateProductCart(int productId, int quantity) {
        productCartRepo.postUpdateProductCart(productId,quantity);
    }

    @Override
    public void deleteProductCart(int productId) {
        productCartRepo.deleteProductCart(productId);
    }
}
