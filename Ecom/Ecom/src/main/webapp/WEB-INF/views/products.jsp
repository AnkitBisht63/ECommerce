<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div style="position: fixed; top: 20px; right: 20px; z-index: 1000; font-family: 'Segoe UI', Arial, sans-serif;">
    <a href="/cart" style="text-decoration: none;">
        <div style="background: #fff; border: 1px solid #333; padding: 8px 15px; border-radius: 4px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); color: #333; font-weight: bold; transition: 0.2s;">
            Cart
            <span id="cart-count" style="margin-left: 5px; color: #e74c3c;">
                ${not empty cartCount ? cartCount : 0}
            </span>
        </div>
    </a>
</div>

<div style="display: flex; flex-wrap: wrap; justify-content: center; font-family: 'Segoe UI', Arial, sans-serif; padding-top: 60px;">
    <c:forEach var="product" items="${products}">
        <div style="border:1px solid #ddd; padding:15px; width:220px; margin:10px; text-align: center; border-radius: 8px; background: #fff;">

            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://placehold.co/200x150?text=No+Image'}"
                 alt="${product.name}" width="150" height="150" style="border-radius: 4px; object-fit: contain; margin-bottom: 10px;"/>

            <h3 style="margin: 10px 0 5px 0; font-size: 1.1em; color: #333;">${product.name}</h3>
            <p style="font-size: 0.85em; color: #666; height: 35px; overflow: hidden;">${product.description}</p>

            <h4 style="margin: 10px 0; color: #2c3e50;">&#8377; ${product.price}</h4>

            <button type="button"
                    class="add-to-cart-btn"
                    data-id="${product.id}"
                    style="background: #28a745; color: white; padding: 10px; border: none; border-radius: 4px; cursor: pointer; width: 100%; font-weight: bold;">
                Add to Cart
            </button>
        </div>
    </c:forEach>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const buttons = document.querySelectorAll('.add-to-cart-btn');
    const countElement = document.getElementById('cart-count');

    buttons.forEach(button => {
        button.addEventListener('click', function() {
            const productId = this.getAttribute('data-id');
            const originalText = this.innerText;
            const btn = this;


            fetch('/cart/add/' + productId, {
                method: 'POST'
            })
            .then(response => {
                if (!response.ok) throw new Error("Server responded with error");
                return response.json();
            })
            .then(data => {

                if (data && typeof data.newCartSize !== 'undefined') {
                    countElement.innerText = data.newCartSize;
                } else {
                    console.error("Key 'newCartSize' missing. Server sent:", data);
                }


                btn.innerText = "Added!";
                btn.style.background = "#1e7e34";

                setTimeout(() => {
                    btn.innerText = originalText;
                    btn.style.background = "#28a745";
                }, 1000);
            })
            .catch(error => {
                console.error('AJAX Error:', error);
                alert("Could not add item. Check console for details.");
            });
        });
    });
});
</script>