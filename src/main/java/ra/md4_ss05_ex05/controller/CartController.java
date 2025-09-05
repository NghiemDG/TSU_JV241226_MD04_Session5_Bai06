package ra.md4_ss05_ex05.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import ra.md4_ss05_ex05.model.service.ProductCartServiceImpl;
import ra.md4_ss05_ex05.model.service.ProductServiceImpl;

@Controller
@RequestMapping("/carts")
public class CartController {
    @Autowired
    ProductCartServiceImpl productCartService;
    @Autowired
    ProductServiceImpl productService;

    @GetMapping
    public String cart(Model model) {
        model.addAttribute("carts", productCartService.getAllProductCart());
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("total", productCartService.totalProductCart());
        model.addAttribute("cartCounter", productCartService.productCartCount());
        return "carts";
    }

    @PostMapping("/update/{id}")
    public String updateProduct(@PathVariable int id,@RequestParam("quantity") int quantity, Model model) {
        productCartService.postUpdateProductCart(id, quantity);
        return "redirect:/carts";
    }
    @GetMapping("/delete/{id}")
    public String deleteProduct(@PathVariable int id) {
        productCartService.deleteProductCart(id);
        return "redirect:/carts";
    }
}
