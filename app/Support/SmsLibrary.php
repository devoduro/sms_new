<?php

namespace App\Support;

/**
 * Ready-made messages anyone can use. {first_name} etc. are filled in per recipient; the [BLANKS] are for the
 * sender to complete ([BUSINESS] becomes the chosen sender ID on the Send page). Every text fits in one SMS.
 */
class SmsLibrary
{
    /** What may appear in [square brackets]; a message still containing one of these is not sent. */
    public const BLANKS = ['BUSINESS', 'DATE', 'TIME', 'PLACE', 'AMOUNT', 'PHONE', 'OFFER', 'ITEM'];

    private const LIBRARY = [
        'business' => ['Business', [
            'welcome' => ['Welcome a new customer', 'Hi {first_name}, welcome to [BUSINESS]! We are glad to have you. Call us on [PHONE] any time you need help.'],
            'thanks' => ['Thank you for your purchase', 'Hi {first_name}, thank you for buying from [BUSINESS]. We appreciate you and hope to serve you again soon.'],
            'promo' => ['Special offer', 'Hi {first_name}, special offer at [BUSINESS]: [OFFER]. Valid until [DATE]. Call [PHONE] to order.'],
            'new-stock' => ['New stock', 'Hi {first_name}, new stock is here! [ITEM] is now available at [BUSINESS]. Call [PHONE] or visit us today.'],
            'payment-reminder' => ['Payment reminder', 'Dear {name}, a reminder that your payment of GHS [AMOUNT] to [BUSINESS] is due on [DATE]. Please ignore this if you have paid.'],
            'payment-received' => ['Payment received', 'Dear {name}, we have received your payment of GHS [AMOUNT]. Thank you. [BUSINESS]'],
            'order-ready' => ['Order ready for pickup', 'Hi {first_name}, your order is ready for pickup at [PLACE]. Questions? Call [PHONE]. [BUSINESS]'],
            'delivery' => ['Out for delivery', 'Hi {first_name}, your order is on its way and should reach you by [TIME]. Please keep your phone on. [BUSINESS]'],
            'appointment' => ['Appointment reminder', 'Hi {first_name}, a reminder of your appointment on [DATE] at [TIME]. Call [PHONE] to reschedule. [BUSINESS]'],
            'meeting' => ['Meeting notice', 'Dear {name}, you are invited to a meeting on [DATE] at [TIME], at [PLACE]. Please be on time. [BUSINESS]'],
            'feedback' => ['Ask for feedback', 'Hi {first_name}, how was our service? Call or text [PHONE] and tell us how we can do better. Thank you. [BUSINESS]'],
            'holiday-hours' => ['Holiday closing', 'Dear customer, [BUSINESS] will be closed for the holidays and will reopen on [DATE]. For urgent help call [PHONE].'],
            'win-back' => ['We miss you', 'Hi {first_name}, we have not seen you in a while! Come back to [BUSINESS] and enjoy [OFFER]. Call [PHONE].'],
        ]],
        'seasonal' => ['Seasonal greetings', [
            'christmas' => ['Christmas', 'Merry Christmas, {first_name}! Thank you for your support this year. We wish you and your family peace, joy and good health. [BUSINESS]'],
            'new-year' => ['New Year', 'Happy New Year, {first_name}! May this year bring you good health, success and many blessings. Thank you for being with us. [BUSINESS]'],
            'end-of-year' => ['End of year thank you', 'Dear {first_name}, as the year ends we say thank you for trusting us. We look forward to serving you in the new year. [BUSINESS]'],
            'valentine' => ['Valentine\'s Day', 'Happy Valentine\'s Day, {first_name}! Wishing you a day filled with love and kindness. From all of us at [BUSINESS].'],
            'independence' => ['Independence Day', 'Happy Independence Day, {first_name}! Let us celebrate Ghana with pride and unity. God bless our homeland Ghana. [BUSINESS]'],
            'ramadan' => ['Ramadan', 'Ramadan Mubarak, {first_name}! May this holy month bring you peace, mercy and blessings. [BUSINESS]'],
            'eid-fitr' => ['Eid al-Fitr', 'Eid Mubarak, {first_name}! May your prayers and fasting be accepted, and may your home be filled with joy. [BUSINESS]'],
            'eid-adha' => ['Eid al-Adha', 'Eid Mubarak, {first_name}! May your sacrifice be accepted and your family be blessed with peace and plenty. [BUSINESS]'],
            'easter' => ['Easter', 'Happy Easter, {first_name}! May the joy and hope of the risen Christ fill your heart and home. [BUSINESS]'],
            'workers' => ['Workers\' Day', 'Happy Workers\' Day, {first_name}! We celebrate your hard work and dedication. Enjoy a well-deserved rest. [BUSINESS]'],
            'mothers' => ['Mother\'s Day', 'Happy Mother\'s Day! Thank you to every mother for your love, strength and care. We celebrate you today. [BUSINESS]'],
            'fathers' => ['Father\'s Day', 'Happy Father\'s Day! Thank you to every father for your love, guidance and hard work. We celebrate you today. [BUSINESS]'],
            'farmers' => ['Farmers\' Day', 'Happy Farmers\' Day! We salute the farmers and fishers who feed our nation. Thank you for your hard work. [BUSINESS]'],
            'birthday' => ['Birthday', 'Happy Birthday, {first_name}! We wish you long life, good health and happiness. Enjoy your special day. [BUSINESS]'],
            'new-month' => ['New month', 'Happy new month, {first_name}! May it bring you good news, good health and success in all you do. [BUSINESS]'],
        ]],
        // Only the portal owner sees these. {credits} works when sending to portal customers.
        'owner' => ['For your SMS customers', [
            'low-credits' => ['Credits reminder', 'Hi {first_name}, you have {credits} SMS credits left. Log in and buy more with Mobile Money so your messages never stop. [BUSINESS]'],
            'come-back' => ['Start sending again', 'Hi {first_name}, you still have {credits} SMS credits waiting for you. Log in today and reach your people. [BUSINESS]'],
            'credit-promo' => ['Credit promotion', 'Hi {first_name}, SMS credit offer: [OFFER]. Valid until [DATE]. Log in to buy with Mobile Money. [BUSINESS]'],
            'maintenance' => ['Planned maintenance', 'Dear customer, our SMS portal will be unavailable on [DATE] from [TIME] for maintenance. We are sorry for the inconvenience. [BUSINESS]'],
            'login-help' => ['How to log in', 'Hi {first_name}, log in to your SMS account with your phone number. If you do not know your password, tap "Forgot password". [BUSINESS]'],
        ]],
    ];

    /** @return array<string, array{label: string, items: array<string, array{title: string, body: string}>}> */
    public static function categories(bool $forOwner = false): array
    {
        $out = [];
        foreach (self::LIBRARY as $key => [$label, $items]) {
            if ($key === 'owner' && !$forOwner) {
                continue;
            }
            $out[$key] = ['label' => $label, 'items' => array_map(fn ($i) => ['title' => $i[0], 'body' => $i[1]], $items)];
        }

        return $out;
    }

    public static function body(string $key, bool $forOwner = false): ?string
    {
        foreach (self::categories($forOwner) as $category) {
            if (isset($category['items'][$key])) {
                return $category['items'][$key]['body'];
            }
        }

        return null;
    }

    /** An error to show if a library [BLANK] was left in the message, so nobody receives a literal "[DATE]". */
    public static function unfilled(string $message): ?string
    {
        preg_match_all('/\[(' . implode('|', self::BLANKS) . ')\]/', $message, $m);

        return $m[0] ? 'Fill in ' . implode(', ', array_unique($m[0])) . ' before sending.' : null;
    }
}
