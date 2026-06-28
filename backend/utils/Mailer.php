<?php

namespace Utils;

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require_once ROOT_PATH . '/backend/vendor/phpmailer/Exception.php';
require_once ROOT_PATH . '/backend/vendor/phpmailer/PHPMailer.php';
require_once ROOT_PATH . '/backend/vendor/phpmailer/SMTP.php';

class Mailer
{
    /**
     * Envoie un e-mail avec le code de vérification via SMTP.
     * Le code est aussi sauvegardé dans backend/logs/mail.log comme filet de sécurité.
     */
    public static function sendVerificationCode(string $to, string $code, string $username): bool
    {
        // --- LOG DE SÉCURITÉ (utile même en production pour débugger) ---
        $logDir = ROOT_PATH . '/backend/logs';
        if (!is_dir($logDir)) {
            mkdir($logDir, 0777, true);
        }
        $logEntry = "[" . date('Y-m-d H:i:s') . "] TO: $to | CODE: $code\n";
        file_put_contents($logDir . '/mail.log', $logEntry, FILE_APPEND);
        // ---------------------------------------------------------------

        $host     = getenv('MAIL_HOST');
        $port     = (int) getenv('MAIL_PORT');
        $user     = getenv('MAIL_USER');
        $pass     = getenv('MAIL_PASS');
        $fromName = getenv('MAIL_FROM_NAME') ?: 'Beyond Fog';

        if (!$host || !$user || !$pass || $user === 'votre-email@gmail.com') {
            error_log("[Mailer] SMTP not configured. Code for $to : $code");
            return true;
        }

        $mail = new PHPMailer(true);

        try {
            // Serveur SMTP
            $mail->isSMTP();
            $mail->Host       = $host;
            $mail->SMTPAuth   = true;
            $mail->Username   = $user;
            $mail->Password   = $pass;
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
            $mail->Port       = $port;
            $mail->CharSet    = 'UTF-8';

            // Expéditeur & Destinataire
            $mail->setFrom($user, $fromName);
            $mail->addAddress($to, $username);

            // Contenu HTML
            $mail->isHTML(true);
            $mail->Subject = 'Beyond Fog - Your verification code';
            $mail->Body    = self::buildHtmlEmail($username, $code);
            $mail->AltBody = "Hello $username,\n\nYour Beyond Fog activation code is: $code\n\nThis code expires in 15 minutes.";

            $mail->send();
            return true;

        } catch (Exception $e) {
            error_log("[Mailer] Email sending error: " . $mail->ErrorInfo);
            return false;
        }
    }

    private static function buildHtmlEmail(string $username, string $code): string
    {
        return <<<HTML
        <!DOCTYPE html>
        <html lang="en">
        <head><meta charset="UTF-8"></head>
        <body style="margin:0;padding:0;background-color:#0a0f1e;font-family:'Inter',Arial,sans-serif;">
            <div style="max-width:520px;margin:40px auto;background:linear-gradient(135deg,rgba(15,23,42,0.95),rgba(30,41,59,0.95));border:1px solid rgba(99,102,241,0.3);border-radius:16px;overflow:hidden;">
                
                <!-- Header -->
                <div style="background:linear-gradient(135deg,#6366f1,#8b5cf6);padding:32px;text-align:center;">
                    <h1 style="margin:0;color:white;font-size:28px;font-weight:800;letter-spacing:-0.5px;">Beyond Fog</h1>
                    <p style="margin:8px 0 0;color:rgba(255,255,255,0.8);font-size:14px;">The arena for the best builds</p>
                </div>

                <!-- Body -->
                <div style="padding:36px 32px;">
                    <p style="color:#cbd5e1;font-size:16px;margin:0 0 8px;">Hello <strong style="color:white;">$username</strong>,</p>
                    <p style="color:#94a3b8;font-size:14px;line-height:1.6;margin:0 0 28px;">
                        Welcome to the fog. To activate your account, use the code below.
                    </p>

                    <!-- Code Box -->
                    <div style="background:rgba(99,102,241,0.12);border:1px solid rgba(99,102,241,0.4);border-radius:12px;padding:24px;text-align:center;margin-bottom:28px;">
                        <p style="color:#94a3b8;font-size:12px;text-transform:uppercase;letter-spacing:2px;margin:0 0 12px;">Your activation code</p>
                        <span style="font-size:42px;font-weight:800;color:white;letter-spacing:10px;">$code</span>
                    </div>

                    <p style="color:#64748b;font-size:12px;text-align:center;margin:0;">
                        This code expires in <strong style="color:#94a3b8;">15 minutes</strong>.<br>
                        If you didn't request this, you can safely ignore this email.
                    </p>
                </div>

                <!-- Footer -->
                <div style="padding:16px 32px;border-top:1px solid rgba(255,255,255,0.05);text-align:center;">
                    <p style="color:#475569;font-size:11px;margin:0;">© 2025 Beyond Fog · The Entity awaits.</p>
                </div>
            </div>
        </body>
        </html>
HTML;
    }

    public static function sendEmail(
        string $to,
        string $subject,
        string $htmlBody,
        ?string $plainTextBody = null
    ): bool
    {
        $host     = getenv('MAIL_HOST');
        $port     = (int) getenv('MAIL_PORT');
        $user     = getenv('MAIL_USER');
        $pass     = getenv('MAIL_PASS');
        $fromName = getenv('MAIL_FROM_NAME') ?: 'Beyond Fog';

        if (!$host || !$user || !$pass) {
            error_log("[Mailer] SMTP not configured");
            return false;
        }

        $mail = new PHPMailer(true);

        try {
            $mail->isSMTP();
            $mail->Host       = $host;
            $mail->SMTPAuth   = true;
            $mail->Username   = $user;
            $mail->Password   = $pass;
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
            $mail->Port       = $port;
            $mail->CharSet    = 'UTF-8';

            $mail->setFrom($user, $fromName);
            $mail->addAddress($to);

            $mail->isHTML(true);
            $mail->Subject = $subject;
            $mail->Body    = $htmlBody;
            $mail->AltBody = $plainTextBody ?? strip_tags($htmlBody);

            $mail->send();

            return true;

        } catch (Exception $e) {
            error_log("[Mailer] " . $mail->ErrorInfo);
            return false;
        }
    }
}
