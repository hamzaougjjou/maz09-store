<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Enums\CodeLocation;

class Setting extends Model
{
    use HasFactory;

    protected $fillable = ['code', 'location'];

    protected $casts = [
        'location' => CodeLocation::class,
    ];

}
