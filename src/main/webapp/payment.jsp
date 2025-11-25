<%@ page import="com.tushar.model.Order" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Order o = (Order) session.getAttribute("pending-order");
if (o == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Secure Payment</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #ffe6e6, #e6f7ff);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0;
    font-family: Arial, sans-serif;
}
.payment-card {
    max-width: 450px;
    padding: 25px;
    background: #00acc1;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
    color: #fff;
}
.amount-box {
    background-color: #d4edda;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
    font-weight: bold;
    font-size: 18px;
    color: #155724;
    margin-bottom: 15px;
}
.hidden { display: none; }
.btn-pay {
    background-color: #1a73e8;
    color: white;
    font-weight: bold;
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: none;
}
.btn-pay:hover {
    background-color: #155fc1;
}.payment-card {
    animation: fadeIn 0.6s ease-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
.btn-pay {
    position: relative;
    overflow: hidden;
}

.btn-pay:hover {
    animation: pulse 0.6s ease-out;
}

@keyframes pulse {
    0% { box-shadow: 0 0 0 0 rgba(26,115,232,0.6); }
    100% { box-shadow: 0 0 10px 8px rgba(26,115,232,0); }
}
.hidden {
    display: none;
    opacity: 0;
    transform: translateY(-10px);
    transition: all 0.3s ease;
}

.show {
    display: block;
    opacity: 1;
    transform: translateY(0);
}




</style>

</head>
<body><div class="payment-card">
    <h4 class="text-center mb-3">💳 Secure Payment</h4>

    <div class="amount-box">
        Amount to Pay: ₹<%= o.getTotalAmount() %>
    </div>

    <!-- FIXED: Only ONE FORM -->
    <form action="process-payment" method="post" id="paymentForm">

        <!-- Hidden Values -->
        <input type="hidden" name="productId" value="<%= o.getProductId() %>">
        <input type="hidden" name="quantity" value="<%= o.getQuantity() %>">
        <input type="hidden" name="amount" value="<%= o.getTotalAmount() %>">

        <!-- Payment Method -->
        <label class="form-label">Select Payment Method</label>
        <div class="mb-3">
            <input type="radio" name="paymentMethod" value="cod" onclick="toggleFields()" required> Cash on Delivery <br>
            <input type="radio" name="paymentMethod" value="card" onclick="toggleFields()"> Card <br>
            <input type="radio" name="paymentMethod" value="upi" onclick="toggleFields()"> UPI
        </div>

        <!-- Address Fields -->
        <div id="addressFields" class="hidden">
            <input type="text" name="address" class="form-control mb-2" placeholder="Full Address">
            <input type="text" name="pincode" class="form-control mb-2" placeholder="Pincode">
            <input type="text" name="city" class="form-control mb-2" placeholder="City">
            <input type="text" name="district" class="form-control mb-3" placeholder="District">
        </div>

        <!-- Card Fields -->
        <div id="cardFields" class="hidden">
            <input type="text" name="cardNumber" class="form-control mb-2" placeholder="Card Number">
            <div class="row mb-2">
                <div class="col">
                    <input type="text" name="expiry" class="form-control" placeholder="MM/YY">
                </div>
                <div class="col">
                    <input type="password" name="cvv" class="form-control" placeholder="CVV">
                </div>
            </div>
        </div>

        <!-- UPI -->
        <div id="upiFields" class="hidden">
            <input type="text" name="upiId" class="form-control mb-3" placeholder="example@upi">
        </div>

        <button type="submit" class="btn-pay">Proceed</button>
    </form>

    <p class="text-center mt-3 text-light">🔒 100% Secure & Encrypted Payment</p>
</div>

<script>
function toggleFields() {
    const method = document.querySelector('input[name="paymentMethod"]:checked').value;
    
    document.getElementById("addressFields").classList.remove("hidden");
    document.querySelectorAll("#addressFields input").forEach(i => i.required = true);

    document.getElementById("cardFields").classList.add("hidden");
    document.getElementById("upiFields").classList.add("hidden");

    if (method === "card") {
        document.getElementById("cardFields").classList.remove("hidden");
        document.querySelectorAll("#cardFields input").forEach(i => i.required = true);
    }

    if (method === "upi") {
        document.getElementById("upiFields").classList.remove("hidden");
        document.querySelector("#upiFields input").required = true;
    }
}
</script>
<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>

<!-- Popper -->
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.0/js/bootstrap.min.js"></script>


</body>
</html>
