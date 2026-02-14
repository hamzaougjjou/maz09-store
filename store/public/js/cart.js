let timeOut; // Declare the timeout variable globally
let header_cart_total = document.getElementById("header-cart-total");
let header_cart_count = document.getElementById("header-cart-count");
let app_bar_cart_count = document.getElementById("app-bar-cart-count");


getCart();

document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('.add-to-cart').forEach(function (button) {
        button.addEventListener('click', function (e) {
            e.preventDefault();
            let product = this.dataset.product;
            addToCart(JSON.parse(product));
        });
    });
});

function ho_truncate_text(text, maxLength) {
    // Check if the text length exceeds the maximum length
    if (text.length > maxLength) {
        // Truncate the text and add "..." at the end
        return text.substring(0, maxLength - 3) + "...";
    }
    // If the text is within the limit, return it as-is
    return text;
}

// Add product to cart
function addToCart(product) {
    let cart = getCart();
    // Check if product is already in the cart
    const existingProductIndex = cart.findIndex(item => item.id === product.id);
    if (existingProductIndex > -1) {
        showAddedMessage("المنتج موجود مسبقا في السلة", "#D72638");
    } else {
        cart.push({ ...product, quantity: 1 });
        showAddedMessage("تمت إضافة المنتج بنجاح", "#52FFB8");
    }
    saveCart(cart);
}

// Retrieve cart from localStorage
function getCart() {
    const cart = JSON.parse(localStorage.getItem('cart')) || [];
    const totalPrice = cart.reduce((sum, item) => sum + (item.discount_price ? item.discount_price : item.price) * item.quantity, 0);
    header_cart_count.innerText = cart.length >= 10 ? cart.length : "0" + cart.length;
    app_bar_cart_count.innerText = cart.length >= 10 ? cart.length : "0" + cart.length;
    header_cart_total.innerText = totalPrice;
    return cart;
}

// Save cart to localStorage
function saveCart(cart) {
    localStorage.setItem('cart', JSON.stringify(cart));
    getCart();
}

// Render the cart items
var renderCart = (shipping_price = 0) => {
    let cart_container = document.getElementById("cart-container");
    let cart_total = document.getElementById("cart-total");
    let cart_total_container = document.getElementById("cart-total-container");
    let cart_sub_total = document.getElementById("cart-sub-total");
    let template = ``;

    const cart = getCart();

    if (cart.length === 0) {
        template = `<h2 class="text-center text-red-200 py-16 text-3xl font-semibold">لم يتم العثور على أي منتجات</h2>`;
        cart_container.innerHTML = template;
        cart_total_container.style.visibility = "hidden";
        return;
    }

    cart.forEach(product => {
        template += `
            <tr class="border-b">
                <td class="py-4">
                    <div class="flex items-center">
                        <span title="${product.name}" class="font-semibold ml-4">
                            ${ho_truncate_text(product.name, 15)}
                        </span>
                    </div>
                </td>

                <td class="py-4">
                    <img class="bg-gray-200 h-12 w-12 rounded-md" src="${product.thumbnail}" alt="${product.name}" />
                </td>

                <td class="py-4">${product.discount_price || product.price} د.م.</td>

                <td class="py-4">
                    <div class="flex items-center gap-2">

                        <!-- Increase -->
                        <button onclick="updateQuantity(${product.id}, 1)"
                            class="text-gray-600 hover:text-green-600 transition">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                                 viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M12 6v6m0 0v6m0-6h6m-6 0H6"/>
                            </svg>
                        </button>

                        <span class="text-gray-700 mx-2">${product.quantity}</span>

                        <!-- Decrease -->
                        <button onclick="updateQuantity(${product.id}, -1)"
                            class="text-gray-600 hover:text-red-600 transition">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                                 viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M20 12H4"/>
                            </svg>
                        </button>

                    </div>
                </td>

                <td class="py-4">
                    ${(product.discount_price || product.price) * product.quantity} د.م.
                </td>

                <td class="py-4">
                    <button
                        onclick="removeFromCart(${product.id})"
                        class="flex items-center p-2 bg-red-500 text-white rounded-lg 
                               hover:bg-red-600 transition-colors duration-300">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                             viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                  d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                        </svg>
                    </button>
                </td>
            </tr>
        `;
    });

    cart_container.innerHTML = template;

    const totalPrice = cart.reduce(
        (sum, item) => sum + (item.discount_price ? item.discount_price : item.price) * item.quantity,
        0
    );

    cart_sub_total.innerText = totalPrice;
    cart_total.innerText = shipping_price + totalPrice;

    if (totalPrice === 0) cart_total_container.style.visibility = "hidden";
};


// Update the quantity of items in the cart
function updateQuantity(productId, change = 1) {
    let cart = getCart();
    const index = cart.findIndex(item => item.id === productId);

    if (index === -1) return;

    cart[index].quantity += change;

    // If quantity becomes 0 → delete the item
    if (cart[index].quantity <= 0) {
        return;
        cart.splice(index, 1);
    }

    saveCart(cart);
    renderCart();
}


// Remove an item from the cart
function removeFromCart(productId) {
    let cart = getCart();
    const newCart = cart.filter(item => item.id !== productId);
    saveCart(newCart);
    renderCart();
}



function showAddedMessage(message, color = "#10B981") {
    const popupContainer = document.getElementById("cart-pop-up");
    popupContainer.innerHTML = ""; // مسح أي إشعار سابق

    const popup = document.createElement("div");
    popup.className = `
        flex items-center gap-3 p-4 rounded-xl shadow-lg text-white
        animate-slide-up backdrop-blur-md
    `;
    popup.style.background = color;
    popup.style.minWidth = "220px";
    popup.style.maxWidth = "320px";
    popup.style.transition = "all 0.3s ease-in-out";

    popup.innerHTML = `
        <div class="flex items-center justify-center w-8 h-8 bg-white/20 rounded-full">
            <svg xmlns="http://www.w3.org/2000/svg" 
                class="h-6 w-6 text-white" fill="none" 
                viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                    d="M5 13l4 4L19 7"/>
            </svg>
        </div>
        <div class="flex-1">
            <h3 class="font-semibold text-sm">${message}</h3>
        </div>
    `;

    popupContainer.appendChild(popup);

    // حركة الدخول
    setTimeout(() => popup.classList.add("opacity-100", "translate-y-0"));

    // حذف الإشعار بعد 5 ثوانٍ
    clearTimeout(timeOut);
    timeOut = setTimeout(() => {
        popup.style.opacity = "0";
        popup.style.transform = "translateY(20px)";
        setTimeout(() => popup.remove(), 300);
    }, 5000);
}

// Function to save the cart
function saveCartInDb(cartData) {
    // Prepare the request data
    const requestData = {
        cart: cartData,    // The cart data (items) to be saved
        cart_id: localStorage.getItem("cart_id"),   // The authenticated user's ID (null if not authenticated)
        is_auth: isAuthenticated, // Set to true if the user is authenticated, false otherwise
    };
    // Send a POST request to save the cart in the database
    fetch('/api/carts', {
        method: 'POST', // POST method to create a new cart
        headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${localStorage.getItem('auth_token')} ` // Include the auth token in the request header
        },
        body: JSON.stringify(requestData) // Convert the request data to JSON
    })
        .then(response => response.json()) // Parse the JSON response
        .then(data => {
            if (data.id) {
                console.log('Cart saved successfully!', data);
                alert('Cart saved successfully!');
            } else {
                console.error('Error saving cart:', data.message);
                alert('Failed to save cart.');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            alert('An error occurred while saving the cart.');
        });

}



document.addEventListener("DOMContentLoaded", async function () {
    // let cart = JSON.parse(localStorage.getItem("cart")) || [];

    // if (cart.length === 0) return; // إذا كانت السلة فارغة، لا داعي للفحص

    // let productIds = cart.map(item => item.id); // استخراج معرفات المنتجات فقط

    // try {
    //     let response = await fetch("/api/check-cart-items", {
    //         method: "POST",
    //         headers: {
    //             "Content-Type": "application/json",
    //         },
    //         body: JSON.stringify({ product_ids: productIds }),
    //     });

    //     let availableProductIds = await response.json();

    //     // تصفية المنتجات غير المتاحة
    //     let updatedCart = cart.filter(item => availableProductIds.includes(item.id));

    //     if (updatedCart.length !== cart.length) {
    //         localStorage.setItem("cart", JSON.stringify(updatedCart));
    //         getCart();
    //     }
    // } catch (error) {
    // }

});
