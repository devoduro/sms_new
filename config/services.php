<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'postmark' => [
        'token' => env('POSTMARK_TOKEN'),
    ],

    'resend' => [
        'key' => env('RESEND_KEY'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],

    'mnotify' => [
        'api_key'   => env('MNOTIFY_API_KEY'),
        'sender_id' => env('MNOTIFY_SENDER_ID'),
        'base_url'  => env('MNOTIFY_BASE_URL', 'https://api.mnotify.com/api'),
    ],

    // Mobile Money collections for credit bundle orders.
    'speso' => [
        'base_url' => env('SPESO_BASE_URL', 'https://business.speso.co/api/v1'),
        'api_key' => env('SPESO_API_KEY'),
        'webhook_secret' => env('SPESO_WEBHOOK_SECRET'),
        'callback_url' => env('SPESO_CALLBACK_URL'),
    ],

    'slack' => [
        'notifications' => [
            'bot_user_oauth_token' => env('SLACK_BOT_USER_OAUTH_TOKEN'),
            'channel' => env('SLACK_BOT_USER_DEFAULT_CHANNEL'),
        ],
    ],

];
