

<!DOCTYPE html>
<html>
<head>
<title>Payment Success</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Fade-in animation for whole card */
.fade-in {
    animation: fadeIn 1s ease-in-out forwards;
    opacity: 0;
}
@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.95); }
    to   { opacity: 1; transform: scale(1); }
}

/* Animated green tick */
.tick {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    border: 4px solid #28a745;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: auto;
    margin-bottom: 20px;
    animation: pop 0.5s ease-out forwards;
}
.tick i {
    font-size: 50px;
    color: #28a745;
    animation: tickFade 0.6s ease-in-out 0.3s forwards;
    opacity: 0;
}

@keyframes pop {
    0% { transform: scale(0.3); opacity: 0; }
    100% { transform: scale(1); opacity: 1; }
}

@keyframes tickFade {
    0% { opacity: 0; transform: scale(0.5); }
    100% { opacity: 1; transform: scale(1); }
}

</style>

<link rel="stylesheet" 
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

</head>

<body>

<!-- NAVBAR INCLUDED ABOVE -->

<!-- Perfect Center Layout -->
<div class="container d-flex justify-content-center align-items-center" style="min-height: 75vh;">

    <div class="text-center fade-in">

        <!-- Animated Tick -->
        <div class="tick">
            <i class="fas fa-check"></i>
        </div>

        <h2 class="text-success mb-3">Payment Successful!</h2>

        <p>Your order has been placed successfully.</p>
        <p>If you have any delivery issue, please contact:<br>
           <b>Tushar Patil (Java Developer)</b></p>

        <a href="orders.jsp" class="btn btn-primary mt-3">View Your Orders</a>

    </div>

</div>

</body>
</html>
