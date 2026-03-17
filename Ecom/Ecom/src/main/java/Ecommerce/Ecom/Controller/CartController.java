package Ecommerce.Ecom.Controller;

import Ecommerce.Ecom.CartItem;
import Ecommerce.Ecom.Product;
import Ecommerce.Ecom.Repository.CartRepository;
import Ecommerce.Ecom.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private CartRepository cartRepository;

    @Autowired
    private ProductRepository productRepository;


    @PostMapping("/add/{productId}")
    @ResponseBody
    public Map<String, Object> addToCart(@PathVariable Long productId) {
        cartRepository.findByProductId(productId).ifPresentOrElse(
                item -> {
                    item.setQuantity(item.getQuantity() + 1);
                    cartRepository.save(item);
                },
                () -> {
                    productRepository.findById(productId).ifPresent(product -> {
                        cartRepository.save(new CartItem(product, 1));
                    });
                }
        );

        Map<String, Object> response = new HashMap<>();

        long totalItems = cartRepository.findAll().stream()
                .mapToLong(CartItem::getQuantity)
                .sum();

        response.put("newCartSize", totalItems);
        return response;
    }


    @GetMapping
    public String viewCart(Model model) {
        List<CartItem> items = cartRepository.findAll();
        model.addAttribute("cartItems", items);

        double total = items.stream()
                .mapToDouble(item -> item.getProduct().getPrice() * item.getQuantity())
                .sum();
        model.addAttribute("grandTotal", total);

        return "cart";
    }


    @PostMapping("/update")
    @ResponseBody
    public Map<String, Object> updateQty(@RequestParam Long productId, @RequestParam int action) {
        Map<String, Object> response = new HashMap<>();

        cartRepository.findByProductId(productId).ifPresent(item -> {
            int newQty = item.getQuantity() + action;
            if (newQty <= 0) {
                cartRepository.delete(item);
                response.put("newQuantity", 0);
            } else {
                item.setQuantity(newQty);
                cartRepository.save(item);
                response.put("newQuantity", newQty);
                response.put("newSubtotal", item.getProduct().getPrice() * newQty);
            }
        });

        double total = cartRepository.findAll().stream()
                .mapToDouble(i -> i.getProduct().getPrice() * i.getQuantity())
                .sum();

        response.put("newGrandTotal", total);
        return response;
    }


    @PostMapping("/remove/{id}")
    @ResponseBody
    public Map<String, Object> removeFromCart(@PathVariable Long id) {

        cartRepository.findByProductId(id).ifPresent(item -> cartRepository.delete(item));

        double total = cartRepository.findAll().stream()
                .mapToDouble(i -> i.getProduct().getPrice() * i.getQuantity())
                .sum();

        Map<String, Object> response = new HashMap<>();
        response.put("newGrandTotal", total);

        long totalItems = cartRepository.findAll().stream()
                .mapToLong(CartItem::getQuantity)
                .sum();
        response.put("cartSize", totalItems);
        return response;
    }


    @PostMapping("/submit")
    public String submitOrder(RedirectAttributes redirectAttributes) {
        cartRepository.deleteAll();
        redirectAttributes.addFlashAttribute("message", "Your order has been submitted successfully!");
        return "redirect:/products";
    }
}