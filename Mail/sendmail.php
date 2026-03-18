<?php
require 'PHPMailer/src/PHPMailer.php';
require 'PHPMailer/src/SMTP.php';
require 'PHPMailer/src/Exception.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

function sendEmail($toEmail, $toName, $subject, $body) {
    $mail = new PHPMailer(true);

    try {
        $mail->SMTPDebug = SMTP::DEBUG_OFF; 
        $mail->isSMTP();
        $mail->Host       = 'smtp.gmail.com'; 
        $mail->SMTPAuth   = true;
        $mail->Username   = 'thanhnv2923@gmail.com'; 
        $mail->Password   = 'ntfyctlhboaakbva'; 
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS; 
        $mail->Port       = 587; 

    
        $mail->setFrom('thanhnv2923@gmail.com', 'Thành'); 
        $mail->addAddress($toEmail, $toName); 
        $mail->addReplyTo('your_email@example.com', 'Your Name'); 

        $mail->isHTML(true); 
        $mail->Subject = $subject; 
        $mail->Body    = $body; 

        $mail->send();
        echo 'Email đã được gửi thành công';
    } catch (Exception $e) {
        echo "Lỗi: {$mail->ErrorInfo}";
    }
}


$toEmail = 'thanhne20092003@gmail.com';
$toName = 'Recipient Name';
$subject = 'Chủ đề email';
$body = '<h1>Đây là nội dung email</h1><p>Xin chào!</p>';
sendEmail($toEmail, $toName, $subject, $body);
?>