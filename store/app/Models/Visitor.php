<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Visitor extends Model
{
    use HasFactory;
    protected $fillable = [
        'ip_address',
        'user_agent',
        'visited_url',
        "client_id", //unque id for each user generated randomlly in front end
        'country',
        'city',
    ];
}