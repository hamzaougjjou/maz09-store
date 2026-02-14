<?php

namespace App\Http\Controllers\API\ADMIN;

use App\Http\Controllers\Controller;
use App\Models\Newsletter;
use Illuminate\Http\JsonResponse;

class NewsletterController extends Controller
{
    /**
     * Get the newsletter subscriber data.
     *
     * @return JsonResponse
     */
    public function index(): JsonResponse
    {
        // Fetch data from the newsletter_subscriptions table
        $subscriberData = Newsletter::get();

        $subscriberData->transform(function ($subscriber) {
            $subscriber->email = $this->maskEmail($subscriber->email);
            return $subscriber;
        });

        $totalSubscribers = $subscriberData->count();
        $activeSubscribers = $subscriberData->where('status', 'subscribed')->count();
        $unsubscribedCount = $totalSubscribers - $activeSubscribers;

        return response()->json([
            "success" => true,
            "message" => "data retrieved successfully",
            'data' => $subscriberData,
            'stats' => [
                'total_subscribers' => $totalSubscribers,
                'active_subscribers' => $activeSubscribers,
                'unsubscribed_count' => $unsubscribedCount,
            ],
        ]);
    }

    /**
     * Mask part of an email address.
     *
     * @param string $email
     * @return string
     */
    private function maskEmail(string $email): string
    {
        // Split the email into the local part and domain
        [$localPart, $domain] = explode('@', $email);

        // Mask the local part, keeping the first and last character visible
        $maskedLocal = substr($localPart, 0, 1) . str_repeat('*', strlen($localPart) - 2) . substr($localPart, -1);

        return $maskedLocal . '@' . $domain;
    }


}
