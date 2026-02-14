<?php
namespace App\Mail;

use App\Models\Contact;
use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\Cache;

class ContactMessage extends Mailable
{
    use Queueable, SerializesModels;

    public Contact $message;

    /**
     * Create a new message instance.
     *
     * @param \App\Models\Contact $message
     */
    public function __construct(Contact $message)
    {
        $this->message = $message;

    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        $storeName = Cache::get("store")->name;
        return $this->from(env("MAIL_FROM_ADDRESS"), "رسالة من" . $storeName)
            ->subject(
                $this->message->name .
                " رسالة جديده من متجرك الالكتروني من طرف " 
            )
            ->view("emails.contact")
            ->with([
                'name' => $this->message->name,
                'email' => $this->message->email,
                'phone' => $this->message->phone,
                'messageContent' => $this->message->message,
            ]);
    }
}
