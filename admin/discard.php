<?php
include '../includes/config.php';

if(isset($_GET['id'])){
    $id = $_GET['id'];

    // Status update
    $conn->query("UPDATE bookings SET status='Not Approved' WHERE booking_id='$id'");

    // Fetch booking details with client info
    $sql = "SELECT b.*, c.fname, c.phone, c.location, c.gender, c.dl_no 
            FROM bookings b 
            LEFT JOIN client c ON b.bookedby = c.email 
            WHERE b.booking_id='$id'";
    $result = $conn->query($sql);
    $row = $result->fetch_assoc();
}

// Pre-build WhatsApp message
$message = "Welcome ".$row['fname']." to SpeedWheelz 🚗✨,%0A".
           "We are sorry, your booking (ID ".$row['booking_id'].") has *NOT BEEN APPROVED*.%0A".
           "Vehicle: ".$row['car_brand']." ".$row['car_model']."%0A".
           "Paid Amount: ₹".$row['pricepaid']."%0A".
           "Your payment will be refunded shortly.%0A".
           "Thank you for showing interest in SpeedWheelz 🙏";
?>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Not Approved</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body { font-family: Arial, sans-serif; background: #f5f5f5; margin:0; padding:20px;}
        .card {
            max-width: 600px;
            margin: auto;
            background: #fff;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
        }
        .card h2 { text-align:center; color: #dc2626; margin-bottom: 20px; }
        .details { list-style:none; padding:0; margin:0; }
        .details li { padding:10px; border-bottom:1px solid #eee; }
        .details li b { width: 150px; display:inline-block; color:#333; }
        .btns { margin-top: 20px; text-align:center; }
        .btn {
            display:inline-block;
            padding: 12px 20px;
            border-radius: 10px;
            text-decoration:none;
            font-weight: bold;
            margin:5px;
            transition:0.3s;
        }
        .btn-wa { background:#25D366; color:#fff; }
        .btn-wa:hover { background:#1ebe5d; }
        .btn-back { background:#333; color:#fff; }
        .btn-back:hover { background:#000; }
        @media(max-width:600px){
            .details li b { display:block; margin-bottom:5px; }
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>❌ Booking Not Approved</h2>
        <ul class="details">
            <li><b>Booking ID:</b> <?php echo $row['booking_id']; ?></li>
            <li><b>Client Name:</b> <?php echo $row['fname']; ?></li>
            <li><b>Email:</b> <?php echo $row['bookedby']; ?></li>
            <li><b>Phone:</b> <?php echo $row['phone']; ?></li>
            <li><b>Vehicle:</b> <?php echo $row['car_brand'].' '.$row['car_model']; ?> (<?php echo $row['car_type']; ?>)</li>
            <li><b>Total Paid:</b> ₹<?php echo $row['pricepaid']; ?></li>
            <li><b>Status:</b> <?php echo $row['status']; ?></li>
        </ul>

        <div class="btns">
            <!-- WhatsApp Button -->
            <a href="https://wa.me/91<?php echo preg_replace('/\D/', '', $row['phone']); ?>?text=<?php echo $message; ?>"
               target="_blank" class="btn btn-wa">📲 Send WhatsApp</a>

            <!-- Back button -->
            <a href="client_requests.php" class="btn btn-back">⬅ Back</a>
        </div>
    </div>
</body>
</html>
