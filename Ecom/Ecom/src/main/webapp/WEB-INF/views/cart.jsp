<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2 style="font-family: Arial, sans-serif; margin-bottom: 20px;">Your Selected Items</h2>

<table border="1" width="100%" style="border-collapse: collapse; text-align: left; font-family: Arial, sans-serif;">
    <thead style="background: #f4f4f4;">
        <tr>
            <th style="padding: 12px;">Product Name</th>
            <th style="padding: 12px;">Price</th>
            <th style="padding: 12px; text-align: center;">Quantity</th>
            <th style="padding: 12px;">Subtotal</th>
            <th style="padding: 12px;">Action</th>
        </tr>
    </thead>
    <tbody id="cart-table-body">
        <c:forEach var="item" items="${cartItems}">
            <tr id="row-${item.product.id}" style="border-bottom: 1px solid #eee;">
                <td style="padding: 12px;">${item.product.name}</td>
                <td style="padding: 12px;">₹ ${item.product.price}</td>

                <td style="padding: 12px; text-align: center;">
                    <div style="display: flex; align-items: center; justify-content: center; gap: 10px;">
                        <button type="button" onclick="updateQuantity('${item.product.id}', -1)"
                                style="cursor:pointer; padding:2px 8px; border:1px solid #ccc; background:#fff;">-</button>

                        <span id="qty-${item.product.id}" style="font-weight:bold;">${item.quantity}</span>

                        <button type="button" onclick="updateQuantity('${item.product.id}', 1)"
                                style="cursor:pointer; padding:2px 8px; border:1px solid #ccc; background:#fff;">+</button>
                    </div>
                </td>

                <td id="subtotal-${item.product.id}" style="padding: 12px; font-weight: bold;">
                    ₹ ${item.product.price * item.quantity}
                </td>

                <td style="padding: 12px;">
                    <button type="button" onclick="removeItem('${item.product.id}')"
                            style="color: red; background:none; border:none; cursor:pointer; text-decoration: underline;">Remove</button>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<div style="text-align: right; margin-top: 20px; font-family: Arial, sans-serif;">
    <h3>Grand Total: <span id="grand-total" style="color: #27ae60;">₹ ${grandTotal}</span></h3>
</div>

<div style="margin-top: 30px; display: flex; gap: 15px; font-family: Arial, sans-serif;">
    <a href="/products" style="text-decoration:none; background:#f8f9fa; color:#333; padding: 10px 20px; border: 1px solid #ccc; border-radius: 4px;">
        &larr; Back to Shop
    </a>

    <form action="/cart/submit" method="post" onsubmit="return handleOrderSubmit()">
        <button type="submit" style="background: #27ae60; color: white; border: none; padding: 10px 20px; cursor: pointer; font-weight: bold; border-radius: 4px;">
            Submit Order
        </button>
    </form>
</div>

<script>
// Alert on Submit
function handleOrderSubmit() {
    alert("Your order has been submitted successfully!");
    return true;
}

// Fixed Quantity Update
function updateQuantity(productId, change) {
    // Create params and convert to string to ensure Java can read them
    const params = new URLSearchParams();
    params.append('productId', productId);
    params.append('action', change);

    fetch('/cart/update', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: params.toString() // CRITICAL: Must be .toString()
    })
    .then(res => {
        if (!res.ok) throw new Error("Status: " + res.status);
        return res.json();
    })
    .then(data => {
        if (data.newQuantity <= 0) {
            const row = document.getElementById('row-' + productId);
            if (row) row.remove();
        } else {
            // Update quantity number
            const qtyElement = document.getElementById('qty-' + productId);
            if (qtyElement) qtyElement.innerText = data.newQuantity;


            const subtotalElement = document.getElementById('subtotal-' + productId);
            if (subtotalElement) subtotalElement.innerText = "₹ " + data.newSubtotal;
        }

        // Update Grand Total
        const totalElement = document.getElementById('grand-total');
        if (totalElement) {
            totalElement.innerText = "₹ " + (data.newGrandTotal != null ? data.newGrandTotal : "0.0");
        }
    })
    .catch(err => {
        console.error("Update failed:", err);
    });
}


function removeItem(productId) {
    if(confirm("Remove this item?")) {
        fetch('/cart/remove/' + productId, { method: 'POST' })
        .then(res => res.json())
        .then(data => {
            const row = document.getElementById('row-' + productId);
            if (row) row.remove();

            const totalElement = document.getElementById('grand-total');
            if (totalElement) {
                totalElement.innerText = "₹ " + (data.newGrandTotal != null ? data.newGrandTotal : "0.0");
            }


            const counter = document.getElementById('cart-count');
            if(counter) counter.innerText = data.cartSize;
        })
        .catch(err => console.error("Remove failed:", err));
    }
}
</script>