package ra.md4_ss05_ex05.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import ra.md4_ss05_ex05.model.service.ProductCartServiceImpl;
import ra.md4_ss05_ex05.model.service.ProductServiceImpl;

@Controller
@RequestMapping("/home")
public class HomeController {
    @Autowired
    ProductServiceImpl productService;
    @Autowired
    ProductCartServiceImpl productCartService;

    @GetMapping
    public String home(Model model) {
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("cartCounter", productCartService.productCartCount());
        model.addAttribute("carts", productCartService.getAllProductCart());
        return "home";
    }

    @GetMapping("/addToCart/{id}")
    public String addToCart(@PathVariable int id, Model model) {
        productCartService.addProductCart(id, 1);
        return "redirect:/home";
    }
}
