package Ecommerce.Ecom.Controller;

import Ecommerce.Ecom.Product;
import Ecommerce.Ecom.CartItem;
import Ecommerce.Ecom.Repository.CartRepository;
import Ecommerce.Ecom.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class ProductController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CartRepository cartRepository;

    @GetMapping("/products")
    public String home(Model model) {

        List<Product> products = productRepository.findAll();
        model.addAttribute("products", products);


        long totalItems = cartRepository.findAll().stream()
                .mapToLong(CartItem::getQuantity)
                .sum();


        model.addAttribute("cartCount", totalItems);

        return "products";
    }
}