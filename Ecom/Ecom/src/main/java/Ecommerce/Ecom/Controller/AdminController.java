package Ecommerce.Ecom.Controller;

import Ecommerce.Ecom.CartItem;
import Ecommerce.Ecom.Product;
import Ecommerce.Ecom.Repository.CartRepository;
import Ecommerce.Ecom.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile; // Required for files

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Optional;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CartRepository cartRepository;

    @GetMapping("/products")
    public String adminHome(Model model) {
        model.addAttribute("products", productRepository.findAll());
        model.addAttribute("product", new Product());
        return "admin";
    }


    @PostMapping("/products/save")
    public String saveProduct(@ModelAttribute Product product,
                              @RequestParam("imageFile") MultipartFile file) throws IOException {

        if (!file.isEmpty()) {

            String uploadDir = System.getProperty("user.dir") + "/src/main/resources/static/images/";


            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            String fileName = file.getOriginalFilename();
            Path path = Paths.get(uploadDir + fileName);
            Files.write(path, file.getBytes());


            product.setImageUrl("/images/" + fileName);

        } else if (product.getId() != null) {

            productRepository.findById(product.getId()).ifPresent(existing -> {
                product.setImageUrl(existing.getImageUrl());
            });
        }

        productRepository.save(product);
        return "redirect:/admin/products";
    }

    @GetMapping("/products/delete/{id}")
    public String deleteProduct(@PathVariable Long id) {
        Optional<CartItem> cartItem = cartRepository.findByProductId(id);
        cartItem.ifPresent(item -> cartRepository.delete(item));
        productRepository.deleteById(id);
        return "redirect:/admin/products";
    }
}