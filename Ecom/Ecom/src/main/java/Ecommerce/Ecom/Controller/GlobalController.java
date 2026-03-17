package Ecommerce.Ecom.Controller;


import Ecommerce.Ecom.CartItem;
import Ecommerce.Ecom.Repository.CartRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

import java.util.List;

@ControllerAdvice
public class GlobalController {

    @Autowired
    private CartRepository cartRepository;


    @ModelAttribute("cartCount")
    public int getCartCount() {

        List<CartItem> cartItems = cartRepository.findAll();


        return cartItems.stream()
                .mapToInt(CartItem::getQuantity)
                .sum();
    }
}